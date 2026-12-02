(in-package :boot)

;; Required system sockets
(eval-when (:compile-toplevel :load-toplevel :execute)
  #+sbcl (require :sb-bsd-sockets))

(defpackage :fricas-mcp
  (:use :cl :boot)
  (:export #:start-mcp-server #:stop-mcp-server #:check-mcp-args #:start-socket-mcp-server #:start-socket-mcp-client
           #:json-parse #:json-encode))

(in-package :fricas-mcp)

(defvar *mcp-thread* nil)
(defvar *mcp-running* nil)
(defvar *mcp-json-stream* nil)
(defvar *mcp-output-stream* nil)
(defvar *mcp-socket* nil)
(defvar *mcp-use-content-length* nil
  "When T, use LSP-style Content-Length headers (socket/LSP mode).
   When NIL, use newline-delimited JSON (MCP stdio mode).")

(defvar *mcp-plots* nil
  "List of plots sent to the client. Each item is (timestamp kind data).")

(defvar *fricas-eval-lock*
  #+openmcl (ccl:make-lock "FriCAS Evaluation Lock")
  #+sbcl (sb-thread:make-mutex :name "FriCAS Evaluation Lock")
  #-(or openmcl sbcl) nil)

(defvar *fricas-db-lock*
  #+openmcl (ccl:make-lock "FriCAS Database Lock")
  #+sbcl (sb-thread:make-mutex :name "FriCAS Database Lock")
  #-(or openmcl sbcl) nil)

(defun patch-fricas-database-read ()
  "Patch FriCAS database read function to be thread-safe."
  (let ((get-data-sym (find-symbol "get_data_from_file" "BOOT"))
        (db-lock *fricas-db-lock*))
    (when (and get-data-sym (fboundp get-data-sym) (not (get get-data-sym :patched-by-mcp)))
      (let ((old-get-data (symbol-function get-data-sym)))
        (setf (symbol-function get-data-sym)
              (lambda (con key data stream)
                #+openmcl
                (ccl:with-lock-grabbed (db-lock)
                  (funcall old-get-data con key data stream))
                #+sbcl
                (sb-thread:with-mutex (db-lock)
                  (funcall old-get-data con key data stream))
                #-(or openmcl sbcl)
                (funcall old-get-data con key data stream)))
        (setf (get get-data-sym :patched-by-mcp) t)))))

(defvar *mcp-output-lock*
  #+openmcl (ccl:make-lock "MCP Output Lock")
  #+sbcl (sb-thread:make-mutex :name "MCP Output Lock")
  #-(or openmcl sbcl) nil)

(defvar *mcp-input-lock*
  #+openmcl (ccl:make-lock "MCP Input Lock")
  #+sbcl (sb-thread:make-mutex :name "MCP Input Lock")
  #-(or openmcl sbcl) nil)

(defvar *fricas-databases-shared* nil)

;;; =========================================================================
;;; Lightweight Native JSON Parser and Serializer (RFC 8259 compliant)
;;; =========================================================================

(defun json-skip-whitespace (stream)
  (loop for ch = (peek-char nil stream nil nil)
        while (and ch (member ch '(#\Space #\Tab #\Newline #\Return)))
        do (read-char stream)))

(defun json-expect-literal (stream word value)
  (dotimes (i (length word) value)
    (let ((ch (read-char stream nil nil)))
      (unless (and ch (char= ch (char word i)))
        (error "Expected literal ~A in JSON, got ~C" word ch)))))

(defun json-read-string (stream)
  (read-char stream) ; consume opening quote
  (with-output-to-string (out)
    (loop for ch = (read-char stream t)
          do (cond
               ((char= ch #\") (return))
               ((char= ch #\\)
                (let ((esc (read-char stream t)))
                  (case esc
                    (#\" (write-char #\" out))
                    (#\\ (write-char #\\ out))
                    (#\/ (write-char #\/ out))
                    (#\b (write-char #\Backspace out))
                    (#\f (write-char (code-char 12) out))
                    (#\n (write-char #\Newline out))
                    (#\r (write-char #\Return out))
                    (#\t (write-char #\Tab out))
                    (#\u
                     (let ((hex (make-string 4)))
                       (dotimes (i 4)
                         (setf (char hex i) (read-char stream t)))
                       (let ((code (parse-integer hex :radix 16)))
                         (write-char (code-char code) out))))
                    (t (write-char esc out)))))
               (t (write-char ch out))))))

(defun json-read-number (stream)
  (let ((buf (make-array 16 :element-type 'character :adjustable t :fill-pointer 0))
        (has-exp nil)
        (has-dot nil))
    (loop for ch = (peek-char nil stream nil nil)
          while (and ch (or (digit-char-p ch)
                            (char= ch #\-)
                            (char= ch #\+)
                            (char= ch #\.)
                            (char= ch #\e)
                            (char= ch #\E)))
          do (when (char= ch #\.) (setf has-dot t))
             (when (or (char= ch #\e) (char= ch #\E)) (setf has-exp t))
             (vector-push-extend (read-char stream) buf))
    (if (or has-dot has-exp)
        (let ((*read-eval* nil))
          (read-from-string buf))
        (parse-integer buf))))

(defun json-read-object (stream)
  (read-char stream) ; consume '{'
  (json-skip-whitespace stream)
  (let ((table (make-hash-table :test 'equal)))
    (when (char= (peek-char nil stream t) #\})
      (read-char stream)
      (return-from json-read-object table))
    (loop
      (json-skip-whitespace stream)
      (unless (char= (peek-char nil stream t) #\")
        (error "Expected string key in JSON object"))
      (let ((key (json-read-string stream)))
        (json-skip-whitespace stream)
        (unless (char= (read-char stream t) #\:)
          (error "Expected ':' in JSON object"))
        (let ((val (json-read-value stream)))
          (setf (gethash key table) val)))
      (json-skip-whitespace stream)
      (let ((next-ch (read-char stream t)))
        (cond
          ((char= next-ch #\,) nil)
          ((char= next-ch #\}) (return table))
          (t (error "Expected ',' or '}' in JSON object, got ~C" next-ch)))))))

(defun json-read-array (stream)
  (read-char stream) ; consume '['
  (json-skip-whitespace stream)
  (when (char= (peek-char nil stream t) #\])
    (read-char stream)
    (return-from json-read-array nil))
  (let ((items nil))
    (loop
      (push (json-read-value stream) items)
      (json-skip-whitespace stream)
      (let ((next-ch (read-char stream t)))
        (cond
          ((char= next-ch #\,) nil)
          ((char= next-ch #\]) (return (nreverse items)))
          (t (error "Expected ',' or ']' in JSON array, got ~C" next-ch)))))))

(defun json-read-value (stream)
  (json-skip-whitespace stream)
  (let ((ch (peek-char nil stream nil nil)))
    (cond
      ((null ch) (error "Unexpected EOF in JSON"))
      ((char= ch #\{) (json-read-object stream))
      ((char= ch #\[) (json-read-array stream))
      ((char= ch #\") (json-read-string stream))
      ((or (digit-char-p ch) (char= ch #\-)) (json-read-number stream))
      ((char= ch #\t) (json-expect-literal stream "true" t))
      ((char= ch #\f) (json-expect-literal stream "false" nil))
      ((char= ch #\n) (json-expect-literal stream "null" nil))
      (t (error "Unexpected character in JSON: ~C" ch)))))

(defun json-parse (input)
  "Parse a JSON string or character stream into Lisp data structures.
   Objects are parsed as hash-tables (:test 'equal) with string keys."
  (if (streamp input)
      (json-read-value input)
      (with-input-from-string (s input)
        (json-read-value s))))

(defun json-write-string (str stream)
  (write-char #\" stream)
  (loop for ch across str
        do (case ch
             (#\" (write-string "\\\"" stream))
             (#\\ (write-string "\\\\" stream))
             (#\Backspace (write-string "\\b" stream))
             (#\Page (write-string "\\f" stream))
             (#\Newline (write-string "\\n" stream))
             (#\Return (write-string "\\r" stream))
             (#\Tab (write-string "\\t" stream))
             (t
              (let ((code (char-code ch)))
                (if (< code 32)
                    (format stream "\\u~4,'0X" code)
                    (write-char ch stream))))))
  (write-char #\" stream))

(defun json-write-value (obj stream)
  (cond
    ((null obj) (write-string "null" stream))
    ((eq obj t) (write-string "true" stream))
    ((eq obj :false) (write-string "false" stream))
    ((eq obj :null) (write-string "null" stream))
    ((eq obj :true) (write-string "true" stream))
    ((stringp obj) (json-write-string obj stream))
    ((integerp obj) (format stream "~D" obj))
    ((floatp obj) (format stream "~F" obj))
    ((rationalp obj) (format stream "~F" (float obj 1.0d0)))
    ((hash-table-p obj)
     (write-char #\{ stream)
     (let ((first t))
       (maphash (lambda (k v)
                  (if first
                      (setf first nil)
                      (write-char #\, stream))
                  (json-write-string (string k) stream)
                  (write-char #\: stream)
                  (json-write-value v stream))
                obj))
     (write-char #\} stream))
    ((consp obj)
     (write-char #\[ stream)
     (let ((first t))
       (dolist (item obj)
         (if first
             (setf first nil)
             (write-char #\, stream))
         (json-write-value item stream)))
     (write-char #\] stream))
    ((vectorp obj)
     (write-char #\[ stream)
     (loop for i from 0 below (length obj)
           do (when (> i 0) (write-char #\, stream))
              (json-write-value (aref obj i) stream))
     (write-char #\] stream))
    (t (json-write-string (format nil "~A" obj) stream))))

(defun json-encode (obj &optional stream)
  "Encode OBJ as a JSON string. If STREAM is non-nil, writes to STREAM."
  (if stream
      (json-write-value obj stream)
      (with-output-to-string (s)
        (json-write-value obj s))))

(defun send-json (data &optional stream)
  "Encode data as JSON and send.
    When *mcp-use-content-length* is T, uses LSP-style Content-Length headers.
    When NIL, uses newline-delimited JSON (MCP stdio transport).
    Supports both binary (unsigned-byte 8) and text output streams.
    NOTE: CCL (Clozure CL) bivalent socket streams report 'character' as their
    element-type. For those streams we use character-mode Content-Length framing
    with the length reported as char count (equals byte count for ASCII-only JSON)."
  (let* ((out (or stream *mcp-output-stream* *mcp-json-stream* *standard-output*))
         (json-str (json-encode data))
         (octets
           #+sbcl (sb-ext:string-to-octets json-str :external-format :utf-8)
           #+openmcl (ccl:encode-string-to-octets json-str :external-format :utf-8)
           #-(or sbcl openmcl) (map '(vector (unsigned-byte 8)) #'char-code json-str))
         (octet-len (length octets))
         (char-len (length json-str))
         (is-binary (and (streamp out)
                         (subtypep (stream-element-type out) '(unsigned-byte 8))))
         ;; Content-Length: byte count for SBCL binary streams,
         ;; char count for CCL bivalent/text streams (chars == bytes for ASCII JSON).
         (len (if is-binary octet-len char-len)))
    (flet ((do-send ()
             (handler-case
                 (if *mcp-use-content-length*
                     ;; LSP-style Content-Length framing (socket mode)
                     (if is-binary
                         (let ((header-octets
                                 #+sbcl (sb-ext:string-to-octets
                                         (format nil "Content-Length: ~A~C~C~C~C" len #\Return #\Newline #\Return #\Newline)
                                         :external-format :ascii)
                                 #+openmcl (ccl:encode-string-to-octets
                                            (format nil "Content-Length: ~A~C~C~C~C" len #\Return #\Newline #\Return #\Newline)
                                            :external-format :ascii)
                                 #-(or sbcl openmcl)
                                 (map '(vector (unsigned-byte 8)) #'char-code
                                      (format nil "Content-Length: ~A~C~C~C~C" len #\Return #\Newline #\Return #\Newline))))
                           (write-sequence header-octets out)
                           (write-sequence octets out)
                           (force-output out))
                         (progn
                           (format out "Content-Length: ~A~C~C~C~C" len #\Return #\Newline #\Return #\Newline)
                           (write-string json-str out)
                           (force-output out)))
                     ;; Newline-delimited JSON (MCP stdio transport)
                     (if is-binary
                         (let ((nl-octets
                                 #+sbcl (sb-ext:string-to-octets
                                         (format nil "~A~%" json-str)
                                         :external-format :utf-8)
                                 #+openmcl (ccl:encode-string-to-octets
                                            (format nil "~A~%" json-str)
                                            :external-format :utf-8)
                                 #-(or sbcl openmcl)
                                 (map '(vector (unsigned-byte 8)) #'char-code
                                      (format nil "~A~%" json-str))))
                           (write-sequence nl-octets out)
                           (force-output out))
                         (progn
                           (write-string json-str out)
                           (terpri out)
                           (force-output out))))
               (error (c)
                 (format *error-output* "Failed to send JSON: ~A~%" c)))))
      #+openmcl
      (if (and *mcp-output-lock* (not (eq out *standard-output*)))
          (ccl:with-lock-grabbed (*mcp-output-lock*)
            (do-send))
          (do-send))
      #+sbcl
      (if (and *mcp-output-lock* (not (eq out *standard-output*)))
          (sb-thread:with-mutex (*mcp-output-lock*)
            (do-send))
          (do-send))
      #-(or openmcl sbcl)
      (do-send))))

(defun send-notification (method params)
  (let ((msg (make-hash-table :test 'equal)))
    (setf (gethash "jsonrpc" msg) "2.0")
    (setf (gethash "method" msg) method)
    (setf (gethash "params" msg) params)
    (send-json msg)))

(defun send-error (id code message &optional data)
  (let ((resp (make-hash-table :test 'equal)))
    (setf (gethash "jsonrpc" resp) "2.0")
    (setf (gethash "id" resp) id)
    (let ((err (make-hash-table :test 'equal)))
      (setf (gethash "code" err) code)
      (setf (gethash "message" err) message)
      (when data (setf (gethash "data" err) data))
      (setf (gethash "error" resp) err))
    (send-json resp)))

(defun send-result (id result)
  (let ((resp (make-hash-table :test 'equal)))
    (setf (gethash "jsonrpc" resp) "2.0")
    (setf (gethash "id" resp) id)
    (setf (gethash "result" resp) result)
    (send-json resp)))

(defun |sendDisplay| (kind data)
  "Send a 'display' notification to the MCP client (VS Code).
   Recognized kinds include 'image/svg+xml', 'image/png', etc."
  (push (list (get-universal-time) kind data) *mcp-plots*)
  (let ((params (make-hash-table :test 'equal)))
    (setf (gethash "kind" params) kind)
    (setf (gethash "data" params) data)
    (send-notification "display" params)))

(defun handle-initialize (id params)
  (declare (ignore params))
  (let ((result (make-hash-table :test 'equal)))
    (setf (gethash "protocolVersion" result) "2024-11-05")
    (let ((caps (make-hash-table :test 'equal)))
      (setf (gethash "tools" caps) (make-hash-table))
      (setf (gethash "resources" caps) (make-hash-table))
      (setf (gethash "capabilities" result) caps))
    (let ((info (make-hash-table :test 'equal)))
      (setf (gethash "name" info)
            (if (member :fricas_has_julia *features*)
                "jlFriCAS MCP Server"
                "FriCAS MCP Server"))
      (setf (gethash "version" info) "0.1.0")
      (setf (gethash "serverInfo" result) info))
    (send-result id result)))

(defun handle-list-resources (id)
  (let ((result (make-hash-table :test 'equal))
        (resources nil)
        (index (length *mcp-plots*)))
    (dolist (plot *mcp-plots*)
      (let ((res (make-hash-table :test 'equal)))
        (setf (gethash "uri" res) (format nil "plot://~A" index))
        (multiple-value-bind (sec min hour) (decode-universal-time (car plot))
          (setf (gethash "name" res) (format nil "Plot ~A (~2,'0D:~2,'0D:~2,'0D)" index hour min sec)))
        (setf (gethash "mimeType" res) (cadr plot))
        (push res resources)
        (decf index)))
    (setf (gethash "resources" result) (or resources #()))
    (send-result id result)))

(defun handle-read-resource (id params)
  (let ((uri (gethash "uri" params))
        (result (make-hash-table :test 'equal)))
    (if (not (and uri (string= (subseq uri 0 7) "plot://")))
        (send-error id -32602 "Invalid or missing URI")
        (let* ((index-str (subseq uri 7))
               (index (ignore-errors (parse-integer index-str)))
               (plot-count (length *mcp-plots*)))
          (if (or (not index) (< index 1) (> index plot-count))
              (send-error id -32000 "Plot not found")
              (let* ((plot (nth (- plot-count index) *mcp-plots*))
                     (kind (cadr plot))
                     (data (caddr plot))
                     (content (make-hash-table :test 'equal)))
                (setf (gethash "uri" content) uri)
                (setf (gethash "mimeType" content) kind)
                (if (string= kind "image/svg+xml")
                    (setf (gethash "text" content) data)
                    (setf (gethash "blob" content) data))
                (setf (gethash "contents" result) (list content))
                (send-result id result)))))))

(defun handle-list-tools (id)
  (let ((result (make-hash-table :test 'equal))
        (tool (make-hash-table :test 'equal))
        (schema (make-hash-table :test 'equal))
        (props (make-hash-table :test 'equal))
        (expr-prop (make-hash-table :test 'equal))
        (format-prop (make-hash-table :test 'equal)))
    (setf (gethash "name" tool) "evaluate")
    (setf (gethash "description" tool) "Evaluate a mathematical expression.")
    (setf (gethash "type" expr-prop) "string")
    (setf (gethash "description" expr-prop) "The mathematical expression to evaluate")
    (setf (gethash "expression" props) expr-prop)
    (setf (gethash "type" format-prop) "string")
    (setf (gethash "description" format-prop) "Output format: 'text' (default) or 'markdown'")
    (setf (gethash "enum" format-prop) '("text" "markdown"))
    (setf (gethash "format" props) format-prop)
    (setf (gethash "type" schema) "object")
    (setf (gethash "properties" schema) props)
    (setf (gethash "required" schema) '("expression"))
    (setf (gethash "inputSchema" tool) schema)

    (let ((doc-tool (make-hash-table :test 'equal))
          (doc-schema (make-hash-table :test 'equal))
          (doc-props (make-hash-table :test 'equal))
          (name-prop (make-hash-table :test 'equal))
          (type-prop (make-hash-table :test 'equal)))
      (setf (gethash "name" doc-tool) "get-documentation")
      (setf (gethash "description" doc-tool) "Get documentation for a FriCAS constructor (Domain, Category, Package) or operation.")
      (setf (gethash "type" name-prop) "string")
      (setf (gethash "description" name-prop) "The name of the constructor or operation")
      (setf (gethash "name" doc-props) name-prop)
      (setf (gethash "type" type-prop) "string")
      (setf (gethash "description" type-prop) "Optional entity type ('constructor' or 'operation'). Auto-detected if omitted.")
      (setf (gethash "enum" type-prop) '("constructor" "operation"))
      (setf (gethash "type" doc-props) type-prop)
      (setf (gethash "type" doc-schema) "object")
      (setf (gethash "properties" doc-schema) doc-props)
      (setf (gethash "required" doc-schema) '("name"))
      (setf (gethash "inputSchema" doc-tool) doc-schema)

      (let ((search-doc-tool (make-hash-table :test 'equal))
            (search-doc-schema (make-hash-table :test 'equal))
            (search-doc-props (make-hash-table :test 'equal))
            (query-prop (make-hash-table :test 'equal))
            (format-prop (make-hash-table :test 'equal))
            (max-prop (make-hash-table :test 'equal)))
        (setf (gethash "name" search-doc-tool) "search-documentation")
        (setf (gethash "description" search-doc-tool) "Search FriCAS constructor and operation documentation by keyword or pattern.")
        (setf (gethash "type" query-prop) "string")
        (setf (gethash "description" query-prop) "The search keyword, phrase, or pattern (e.g. 'determinant', 'groebner', '*matrix* and *determinant*')")
        (setf (gethash "query" search-doc-props) query-prop)
        (setf (gethash "type" format-prop) "string")
        (setf (gethash "description" format-prop) "Output format: 'text' (default) or 'markdown'")
        (setf (gethash "enum" format-prop) '("text" "markdown"))
        (setf (gethash "format" search-doc-props) format-prop)
        (setf (gethash "type" max-prop) "integer")
        (setf (gethash "description" max-prop) "Maximum number of operation results to display (default 25, 0 for all)")
        (setf (gethash "max_results" search-doc-props) max-prop)
        (setf (gethash "type" search-doc-schema) "object")
        (setf (gethash "properties" search-doc-schema) search-doc-props)
        (setf (gethash "required" search-doc-schema) '("query"))
        (setf (gethash "inputSchema" search-doc-tool) search-doc-schema)

        (let ((list-tool (make-hash-table :test 'equal))
              (list-schema (make-hash-table :test 'equal))
              (list-props (make-hash-table :test 'equal))
              (pattern-prop (make-hash-table :test 'equal)))
          (setf (gethash "name" list-tool) "list-constructors")
          (setf (gethash "description" list-tool) "List FriCAS constructors (categories, domains, packages) matching a pattern.")
          (setf (gethash "type" pattern-prop) "string")
          (setf (gethash "description" pattern-prop) "The pattern to search for (e.g., 'AbelianMonoid' or 'Int*')")
          (setf (gethash "pattern" list-props) pattern-prop)
          (setf (gethash "type" list-schema) "object")
          (setf (gethash "properties" list-schema) list-props)
          (setf (gethash "required" list-schema) '("pattern"))
          (setf (gethash "inputSchema" list-tool) list-schema)

        (let ((compile-tool (make-hash-table :test 'equal))
              (compile-schema (make-hash-table :test 'equal))
              (compile-props (make-hash-table :test 'equal))
              (path-prop (make-hash-table :test 'equal))
              (args-prop (make-hash-table :test 'equal)))
          (setf (gethash "name" compile-tool) "compile-spad")
          (setf (gethash "description" compile-tool) "Compile a SPAD (.spad) source file.")
          (setf (gethash "type" path-prop) "string")
          (setf (gethash "description" path-prop) "The path to the .spad file to compile")
          (setf (gethash "path" compile-props) path-prop)
          (setf (gethash "type" args-prop) "string")
          (setf (gethash "description" args-prop) "Optional compiler options or arguments (e.g., ')quiet', ')noquiet', ')vartype')")
          (setf (gethash "args" compile-props) args-prop)
          (setf (gethash "type" compile-schema) "object")
          (setf (gethash "properties" compile-schema) compile-props)
          (setf (gethash "required" compile-schema) '("path"))
          (setf (gethash "inputSchema" compile-tool) compile-schema)

          (let ((compile-lisp-tool (make-hash-table :test 'equal))
                (compile-lisp-schema (make-hash-table :test 'equal))
                (compile-lisp-props (make-hash-table :test 'equal))
                (lisp-path-prop (make-hash-table :test 'equal))
                (lisp-args-prop (make-hash-table :test 'equal)))
            (setf (gethash "name" compile-lisp-tool) "compile-lisp")
            (setf (gethash "description" compile-lisp-tool) "Compile and load a Common Lisp (.lisp or .lsp) source file using FriCAS system command )read.")
            (setf (gethash "type" lisp-path-prop) "string")
            (setf (gethash "description" lisp-path-prop) "The path to the .lisp or .lsp file to compile and load")
            (setf (gethash "path" compile-lisp-props) lisp-path-prop)
            (setf (gethash "type" lisp-args-prop) "string")
            (setf (gethash "description" lisp-args-prop) "Optional read options (e.g., ')quiet', ')noquiet')")
            (setf (gethash "args" compile-lisp-props) lisp-args-prop)
            (setf (gethash "type" compile-lisp-schema) "object")
            (setf (gethash "properties" compile-lisp-schema) compile-lisp-props)
            (setf (gethash "required" compile-lisp-schema) '("path"))
            (setf (gethash "inputSchema" compile-lisp-tool) compile-lisp-schema)

            (let ((compile-boot-tool (make-hash-table :test 'equal))
                  (compile-boot-schema (make-hash-table :test 'equal))
                  (compile-boot-props (make-hash-table :test 'equal))
                  (boot-path-prop (make-hash-table :test 'equal))
                  (boot-args-prop (make-hash-table :test 'equal)))
              (setf (gethash "name" compile-boot-tool) "compile-boot")
              (setf (gethash "description" compile-boot-tool) "Compile and load a Boot (.boot) source file using FriCAS system command )read.")
              (setf (gethash "type" boot-path-prop) "string")
              (setf (gethash "description" boot-path-prop) "The path to the .boot file to compile and load")
              (setf (gethash "path" compile-boot-props) boot-path-prop)
              (setf (gethash "type" boot-args-prop) "string")
              (setf (gethash "description" boot-args-prop) "Optional read options (e.g., ')quiet', ')noquiet')")
              (setf (gethash "args" compile-boot-props) boot-args-prop)
              (setf (gethash "type" compile-boot-schema) "object")
              (setf (gethash "properties" compile-boot-schema) compile-boot-props)
              (setf (gethash "required" compile-boot-schema) '("path"))
              (setf (gethash "inputSchema" compile-boot-tool) compile-boot-schema)
              (setf (gethash "tools" result) (list tool doc-tool search-doc-tool list-tool compile-tool compile-lisp-tool compile-boot-tool)))))))
      (send-result id result))))

(defun handle-call-tool (id name params)
  (cond
    ((string= name "evaluate")
     (let ((expr (gethash "expression" params))
           (format (gethash "format" params)))
       (if (not expr)
           (send-error id -32602 "Missing expression parameter")
           (progn
             (send-notification "repl/starteval" nil)
             ;; Echo code to terminal REPL
             (format *error-output* "~A~%" expr)
             (finish-output *error-output*)
             (let ((output (evaluate-expr expr)))
               ;; Echo result to terminal REPL
               (when (and output (not (string= output "")))
                 (format *error-output* "~A~%" output)
                 (finish-output *error-output*))
               (send-notification "repl/finisheval" nil)
               (let ((result (make-hash-table :test 'equal))
                     (content (make-hash-table :test 'equal)))
                 (if (string= format "markdown")
                     (progn
                       (setf (gethash "type" content) "text")
                       (setf (gethash "text" content) (format-fricas-output-as-markdown output)))
                     (progn
                       (setf (gethash "type" content) "text")
                       (setf (gethash "text" content) output)))
                 (setf (gethash "content" result) (list content))
                 (send-result id result)))))))
    ((string= name "compile-spad")
     (let ((path (or (gethash "path" params) (gethash "file" params)))
           (args (or (gethash "args" params) (gethash "options" params))))
       (if (not path)
           (send-error id -32602 "Missing path parameter")
           (progn
             (send-notification "repl/starteval" nil)
             (let* ((trimmed-args (when (and args (stringp args))
                                    (string-trim '(#\Space #\Tab #\Newline #\Return) args)))
                    (opt-str (if (and trimmed-args (not (string= trimmed-args "")))
                                 (if (char= (char trimmed-args 0) #\))
                                     (format nil " ~A" trimmed-args)
                                     (format nil " )~A" trimmed-args))
                                 ""))
                    (cmd (format nil ")compile ~A~A" path opt-str)))
               ;; Echo compilation command to terminal REPL
               (format *error-output* "~A~%" cmd)
               (finish-output *error-output*)
               (let ((output (evaluate-expr cmd)))
                 ;; Echo result to terminal REPL
                 (when (and output (not (string= output "")))
                   (format *error-output* "~A~%" output)
                   (finish-output *error-output*))
                 (send-notification "repl/finisheval" nil)
                 (let ((result (make-hash-table :test 'equal))
                       (content (make-hash-table :test 'equal)))
                   (setf (gethash "type" content) "text")
                   (setf (gethash "text" content) (or output ""))
                   (setf (gethash "content" result) (list content))
                   (send-result id result))))))))
    ((string= name "compile-lisp")
     (let ((path (or (gethash "path" params) (gethash "file" params)))
           (args (or (gethash "args" params) (gethash "options" params))))
       (if (not path)
           (send-error id -32602 "Missing path parameter")
           (progn
             (send-notification "repl/starteval" nil)
             (let* ((trimmed-args (when (and args (stringp args))
                                    (string-trim '(#\Space #\Tab #\Newline #\Return) args)))
                    (opt-str (if (and trimmed-args (not (string= trimmed-args "")))
                                 (if (char= (char trimmed-args 0) #\))
                                     (format nil " ~A" trimmed-args)
                                     (format nil " )~A" trimmed-args))
                                 ""))
                    (cmd (format nil ")read ~A~A" path opt-str)))
               ;; Echo command to terminal REPL
               (format *error-output* "~A~%" cmd)
               (finish-output *error-output*)
               (let ((output (evaluate-expr cmd)))
                 ;; Echo result to terminal REPL
                 (when (and output (not (string= output "")))
                   (format *error-output* "~A~%" output)
                   (finish-output *error-output*))
                 (send-notification "repl/finisheval" nil)
                 (let ((result (make-hash-table :test 'equal))
                       (content (make-hash-table :test 'equal)))
                   (setf (gethash "type" content) "text")
                   (setf (gethash "text" content) (or output ""))
                   (setf (gethash "content" result) (list content))
                   (send-result id result))))))))
    ((string= name "compile-boot")
     (let ((path (or (gethash "path" params) (gethash "file" params)))
           (args (or (gethash "args" params) (gethash "options" params))))
       (if (not path)
           (send-error id -32602 "Missing path parameter")
           (progn
             (send-notification "repl/starteval" nil)
             (let* ((trimmed-args (when (and args (stringp args))
                                    (string-trim '(#\Space #\Tab #\Newline #\Return) args)))
                    (opt-str (if (and trimmed-args (not (string= trimmed-args "")))
                                 (if (char= (char trimmed-args 0) #\))
                                     (format nil " ~A" trimmed-args)
                                     (format nil " )~A" trimmed-args))
                                 ""))
                    (cmd (format nil ")read ~A~A" path opt-str)))
               ;; Echo command to terminal REPL
               (format *error-output* "~A~%" cmd)
               (finish-output *error-output*)
               (let ((output (evaluate-expr cmd)))
                 ;; Echo result to terminal REPL
                 (when (and output (not (string= output "")))
                   (format *error-output* "~A~%" output)
                   (finish-output *error-output*))
                 (send-notification "repl/finisheval" nil)
                 (let ((result (make-hash-table :test 'equal))
                       (content (make-hash-table :test 'equal)))
                   (setf (gethash "type" content) "text")
                   (setf (gethash "text" content) (or output ""))
                   (setf (gethash "content" result) (list content))
                   (send-result id result))))))))
    ((string= name "get-documentation")
     (let ((entity-name (gethash "name" params))
           (entity-type (gethash "type" params)))
       (if (not entity-name)
           (send-error id -32602 "Missing name parameter")
           (let* ((doc (get-fricas-documentation entity-name entity-type))
                  (result (make-hash-table :test 'equal))
                  (content (make-hash-table :test 'equal)))
             (setf (gethash "type" content) "text")
             (setf (gethash "text" content) doc)
             (setf (gethash "content" result) (list content))
             (send-result id result)))))
    ((string= name "list-constructors")
     (let ((pattern (gethash "pattern" params)))
       (if (not pattern)
           (send-error id -32602 "Missing pattern parameter")
           (let* ((cmd (format nil "listConstructors(\"~A\")$SpadDoc" pattern))
                  (output (capture-fricas-output cmd)))
             (let ((result (make-hash-table :test 'equal))
                   (content (make-hash-table :test 'equal)))
               (setf (gethash "type" content) "text")
               (setf (gethash "text" content) (clean-fricas-doc-output output))
               (setf (gethash "content" result) (list content))
               (send-result id result))))))
    ((string= name "search-documentation")
     (let ((query (or (gethash "query" params) (gethash "pattern" params)))
           (max-results (or (gethash "max_results" params) 25))
           (out-format (or (gethash "format" params) "text")))
       (if (not query)
           (send-error id -32602 "Missing query parameter")
           (let* ((max-int (if (integerp max-results) max-results (or (ignore-errors (parse-integer (format nil "~A" max-results))) 25)))
                  (cmd (format nil "searchDocumentation(\"~A\", ~D)$SpadDoc" query max-int))
                  (output (capture-fricas-output cmd))
                  (cleaned (clean-fricas-doc-output output))
                  (final-text (if (string= out-format "markdown")
                                  (format-search-doc-as-markdown query cleaned)
                                  cleaned))
                  (result (make-hash-table :test 'equal))
                  (content (make-hash-table :test 'equal)))
             (setf (gethash "type" content) "text")
             (setf (gethash "text" content) final-text)
             (setf (gethash "content" result) (list content))
             (send-result id result)))))
    (t (send-error id -32601 (format nil "Tool not found: ~A" name)))))

(defun fricas-constructor-p (word)
  "Check if WORD is a known FriCAS constructor or abbreviation."
  (handler-case
      (let ((sym (intern word "BOOT")))
        (or (and (fboundp 'boot::|constructor?|) (boot::|constructor?| sym))
            (and (fboundp 'boot::|abbreviation?|) (boot::|abbreviation?| sym))))
    (error () nil)))

(defun query-fricas-doc (fricas-func entity-name)
  (let* ((cmd (format nil "~A(\"~A\")$SpadDoc" fricas-func entity-name))
         (output (capture-fricas-output cmd)))
    (clean-fricas-doc-output output)))

(defun get-fricas-documentation (entity-name &optional entity-type)
  "Fetch documentation for ENTITY-NAME. If ENTITY-TYPE is not specified,
   automatically detects whether it is a constructor or operation."
  (cond
    ((equal entity-type "constructor")
     (query-fricas-doc "constructorDocumentation" entity-name))
    ((equal entity-type "operation")
     (query-fricas-doc "operationDocumentation" entity-name))
    (t
     ;; Auto-detect: prioritize constructor if known constructor or starts with uppercase
     (let ((is-constructor (or (fricas-constructor-p entity-name)
                               (and (> (length entity-name) 0)
                                    (upper-case-p (char entity-name 0))))))
       (if is-constructor
           (let ((doc (query-fricas-doc "constructorDocumentation" entity-name)))
             (if (and doc (not (string= (string-trim '(#\Space #\Newline #\Return) doc) "")))
                 doc
                 (query-fricas-doc "operationDocumentation" entity-name)))
           (let ((doc (query-fricas-doc "operationDocumentation" entity-name)))
             (if (and doc (not (string= (string-trim '(#\Space #\Newline #\Return) doc) "")))
                 doc
                 (query-fricas-doc "constructorDocumentation" entity-name))))))))

(defun handle-repl-runcode (id params)
  (let ((code (gethash "code" params))
        (result (make-hash-table :test 'equal)))
    (if (not code)
        (send-error id -32602 "Missing code parameter")
        (progn
          (send-notification "repl/starteval" nil)
          ;; Always echo code to terminal REPL
          (format *error-output* "~A~%" code)
          (finish-output *error-output*)
          (let ((output (evaluate-expr code)))
            ;; Always echo result to terminal REPL
            (when (and output (not (string= output "")))
              (format *error-output* "~A~%" output)
              (finish-output *error-output*))
            (send-notification "repl/finisheval" nil)
            (setf (gethash "inline" result) (or output ""))
            (setf (gethash "all" result) (or output ""))
            (setf (gethash "stackframe" result) nil)
            (send-result id result))))))

(defun handle-repl-get-doc-from-word (id params)
  (let ((word (gethash "word" params))
        (entity-type (gethash "type" params))
        (result (make-hash-table :test 'equal)))
    (if (not word)
        (send-error id -32602 "Missing word parameter")
        (let ((doc (get-fricas-documentation word entity-type)))
          (setf (gethash "result" result) doc)
          (send-result id (gethash "result" result))))))

(defun handle-repl-get-doc-at (id params)
  (let ((word (gethash "word" params)))
    (if (not word)
        (send-error id -32602 "Missing word parameter")
        (handle-repl-get-doc-from-word id params))))

(defun handle-repl-search-documentation (id params)
  (let ((query (or (gethash "query" params) (gethash "word" params)))
        (max-results (or (gethash "max_results" params) 25))
        (result (make-hash-table :test 'equal)))
    (if (not query)
        (send-error id -32602 "Missing query parameter")
        (let* ((max-int (if (integerp max-results) max-results (or (ignore-errors (parse-integer (format nil "~A" max-results))) 25)))
               (cmd (format nil "searchDocumentation(\"~A\", ~D)$SpadDoc" query max-int))
               (output (capture-fricas-output cmd))
               (cleaned (clean-fricas-doc-output output)))
          (setf (gethash "result" result) cleaned)
          (send-result id (gethash "result" result))))))

(defun extract-completion-prefix (line)
  "Extract the trailing identifier or system-command prefix from LINE."
  (if (not (stringp line))
      ""
      (let* ((len (length line))
             (start len))
        (loop for i from (1- len) downto 0
              for ch = (char line i)
              while (or (alphanumericp ch)
                        (member ch '(#\_ #\? #\! #\% #\))))
              do (setf start i))
        (subseq line start len))))

(defun make-completion-item (label kind detail)
  "Create a VS Code CompletionItem hash table."
  (let ((item (make-hash-table :test 'equal)))
    (setf (gethash "label" item) label)
    (setf (gethash "kind" item) kind)
    (setf (gethash "detail" item) detail)
    item))

(defparameter *fricas-system-commands*
  '(")abbreviation" ")boot" ")cd" ")clear" ")compile" ")credits" ")display"
    ")edit" ")fin" ")frame" ")help" ")history" ")library" ")lisp"
    ")load" ")ltrace" ")pquit" ")quit" ")read" ")set" ")show"
    ")spool" ")summary" ")synonym" ")system" ")trace" ")undo" ")what"))

(defun handle-repl-get-completions (id params)
  (let* ((line (or (gethash "line" params) ""))
         (prefix (extract-completion-prefix line))
         (plen (length prefix))
         (items nil)
         (seen (make-hash-table :test 'equal))
         (max-items 50)
         (count 0))
    (when (> plen 0)
      (flet ((add-candidate (name kind detail)
               (when (and (< count max-items)
                          (>= (length name) plen)
                          (string= name prefix :end1 plen)
                          (not (gethash name seen)))
                 (setf (gethash name seen) t)
                 (push (make-completion-item name kind detail) items)
                 (incf count))))
        (if (char= (char prefix 0) #\))
            (dolist (cmd *fricas-system-commands*)
              (add-candidate cmd 14 "System Command"))
            (progn
              ;; 1. Interactive frame variables (Kind 6 = Variable)
              (let ((frame-sym (find-symbol "$InteractiveFrame" "BOOT")))
                (when (and frame-sym (boundp frame-sym))
                  (let ((frame (symbol-value frame-sym)))
                    (when (and (consp frame) (consp (car frame)) (consp (caar frame)))
                      (dolist (entry (caar frame))
                        (when (and (consp entry) (symbolp (car entry)))
                          (let ((vname (symbol-name (car entry))))
                            (unless (or (string= vname "%") (string= vname "%%"))
                              (add-candidate vname 6 "Variable")))))))))
              ;; 2. Constructors (Kind 7 = Class)
              (let ((all-con-fn (find-symbol "allConstructors" "BOOT")))
                (when (and all-con-fn (fboundp all-con-fn))
                  (dolist (con (funcall all-con-fn))
                    (when (>= count max-items) (return))
                    (let ((cname (symbol-name con)))
                      (unless (and (> (length cname) 0)
                                   (char= (char cname (1- (length cname))) #\&))
                        (add-candidate cname 7 "Constructor"))))))
              ;; 3. Operations (Kind 3 = Function)
              (let ((all-ops-fn (find-symbol "allOperations" "BOOT")))
                (when (and all-ops-fn (fboundp all-ops-fn))
                  (dolist (op (funcall all-ops-fn))
                    (when (>= count max-items) (return))
                    (add-candidate (symbol-name op) 3 "Operation"))))))))
    (send-result id (if items
                        (coerce (nreverse items) 'vector)
                        #()))))

(defun resolve-fricas-source-file (sourcefile)
  "Resolve a FriCAS SOURCEFILE database entry to an existing path or lowercase filename."
  (when (stringp sourcefile)
    (let* ((slash-pos (position #\/ sourcefile :from-end t))
           (base (if slash-pos (subseq sourcefile (1+ slash-pos)) sourcefile))
           (lower-base (string-downcase base))
           (spadroot-sym (find-symbol "$spadroot" "BOOT"))
           (spadroot (when (and spadroot-sym (boundp spadroot-sym))
                       (symbol-value spadroot-sym))))
      (cond
        ((and spadroot (probe-file (format nil "~A/src/algebra/~A" spadroot lower-base)))
         (namestring (probe-file (format nil "~A/src/algebra/~A" spadroot lower-base))))
        ((and spadroot (probe-file (format nil "~A/src/algebra/~A" spadroot base)))
         (namestring (probe-file (format nil "~A/src/algebra/~A" spadroot base))))
        ((probe-file sourcefile)
         (namestring (probe-file sourcefile)))
        (t lower-base)))))

(defun collect-modemap-origins (form origins)
  "Recursively collect origin constructor symbols for *1 in a modemap predicate."
  (when (consp form)
    (if (and (consp (cdr form))
             (eq (cadr form) 'boot::*1)
             (consp (cddr form))
             (consp (caddr form))
             (symbolp (car (caddr form))))
        (push (car (caddr form)) origins)
        (dolist (sub form)
          (when (consp sub)
            (setf origins (collect-modemap-origins sub origins))))))
  origins)

(defun handle-repl-get-definitions (id params)
  "Return a list of {origin, file, spadroot} definitions for an operation."
  (let* ((word (gethash "word" params))
         (results nil)
         (seen (make-hash-table :test 'equal))
         (spadroot-sym (find-symbol "$spadroot" "BOOT"))
         (spadroot (if (and spadroot-sym (boundp spadroot-sym) (stringp (symbol-value spadroot-sym)))
                       (symbol-value spadroot-sym)
                       "")))
    (when (and (stringp word) (> (length word) 0))
      (let* ((sym (intern word "BOOT"))
             (get-db-fn (find-symbol "get_database" "BOOT"))
             (modemaps (when (and get-db-fn (fboundp get-db-fn))
                         (funcall get-db-fn sym 'boot::OPERATION))))
        (dolist (mm modemaps)
          (when (and (consp mm) (consp (cdr mm)) (consp (cadr mm)))
            (dolist (origin-sym (nreverse (collect-modemap-origins (cadr mm) nil)))
              (let ((origin-name (symbol-name origin-sym)))
                (unless (gethash origin-name seen)
                  (setf (gethash origin-name seen) t)
                  (let* ((sf (funcall get-db-fn origin-sym 'boot::SOURCEFILE))
                         (resolved (or (resolve-fricas-source-file sf) "")))
                    (let ((entry (make-hash-table :test 'equal)))
                      (setf (gethash "origin" entry) origin-name)
                      (setf (gethash "file" entry) resolved)
                      (setf (gethash "spadroot" entry) spadroot)
                      (push entry results))))))))))
    (send-result id (if results
                        (coerce (nreverse results) 'vector)
                        #()))))

(defun fricas-split-lines (string)
  (let ((lines nil)
        (start 0))
    (loop for pos = (position #\Newline string :start start)
          while pos
          do (push (subseq string start pos) lines)
             (setf start (1+ pos))
          finally (push (subseq string start) lines))
    (nreverse lines)))

(defun clean-fricas-doc-output (text)
  "Clean up FriCAS output for documentation tools."
  (if (not (stringp text)) (return-from clean-fricas-doc-output ""))
  (let* ((lines (fricas-split-lines text))
         (cleaned-lines (mapcar (lambda (line)
                                  (let ((p (search ")  " line)))
                                    (if (and p (< p 10))
                                        (subseq line (+ p 3))
                                        line)))
                                lines))
         (joined (string-trim '(#\Space #\Newline #\Return)
                              (format nil "~{~A~^~%~}" cleaned-lines))))
    (when (or (and (>= (length joined) 17)
                   (string= (subseq joined 0 17) "Evaluation Error:"))
              (search ">> Error" joined)
              (search ">> System error" joined))
      (return-from clean-fricas-doc-output ""))
    ;; Strip trailing FriCAS types
    (dolist (marker '("Type: String" "Type: Void" "Type: OutputForm"))
      (let ((t-len (length joined))
            (m-len (length marker)))
        (when (and (>= t-len m-len)
                   (string= joined marker :start1 (- t-len m-len)))
          (setf joined (string-trim '(#\Space #\Newline #\Return)
                                    (subseq joined 0 (- t-len m-len)))))))
    joined))

(defun format-fricas-output-as-markdown (output)
  "Format FriCAS output string as Markdown."
  (if (or (null output) (string= output ""))
      ""
      (format nil "```fricas~%~A~%```" output)))

(defun format-search-doc-as-markdown (query text)
  "Convert search documentation output into formatted Markdown."
  (if (or (null text) (string= text ""))
      (format nil "No documentation found matching: ~A" query)
      (let* ((lines (fricas-split-lines text))
             (md-lines nil))
        (dolist (line lines)
          (let ((trimmed (string-trim '(#\Space #\Tab) line)))
            (cond
              ((and (>= (length trimmed) 4)
                    (string= (subseq trimmed 0 3) "==="))
               (push (format nil "## ~A" (string-trim '(#\= #\Space) trimmed)) md-lines))
              ((string= trimmed "Constructors:")
               (push "### Constructors" md-lines))
              ((and (>= (length trimmed) 11)
                    (string= (subseq trimmed 0 11) "Operations "))
               (push (format nil "### ~A" trimmed) md-lines))
              ((and (>= (length trimmed) 2)
                    (char= (char trimmed 0) #\*))
               (push (format nil "**~A**" trimmed) md-lines))
              ((and (>= (length trimmed) 5)
                    (string= (subseq trimmed 0 5) "From:"))
               (push (format nil "*~A*" trimmed) md-lines))
              (t
               (push line md-lines)))))
        (format nil "~{~A~^~%~}" (nreverse md-lines)))))


(defun ensure-fricas-databases-shared ()
  "Ensure FriCAS database streams are shared across threads in Clozure CL."
  #+openmcl
  (let ((open-file-streams-sym (find-symbol "OPEN-FILE-STREAMS" "CCL"))
        (stream-ioblock-sym (find-symbol "STREAM-IOBLOCK" "CCL"))
        (ioblock-sharing-sym (find-symbol "IOBLOCK-SHARING" "CCL"))
        (ioblock-owner-sym (find-symbol "IOBLOCK-OWNER" "CCL")))
    (when (and open-file-streams-sym stream-ioblock-sym
               ioblock-sharing-sym ioblock-owner-sym)
      (dolist (s (funcall open-file-streams-sym))
        (when (typep s 'file-stream)
          (let ((pn (ignore-errors (pathname s))))
            (when (and pn
                       (let ((pt (pathname-type pn)))
                         (member pt '("daase" "it" "data" "etc" "lib")
                                 :test #'string-equal)))
              (ignore-errors
                (let ((ib (funcall stream-ioblock-sym s t)))
                  (when ib
                    ;; Set sharing to :lock and owner to nil to allow cross-thread access
                    (funcall (fdefinition `(setf ,ioblock-sharing-sym)) :lock ib)
                    (funcall (fdefinition `(setf ,ioblock-owner-sym)) nil ib))))))))
      (setf *fricas-databases-shared* t)))
  t)

(defun fricas-statement-line-p (line)
  "Return T if LINE is a non-empty, non-comment FriCAS statement (or continuation)."
  (let ((trimmed (string-left-trim '(#\Space #\Tab) line)))
    (and (> (length trimmed) 0)
         (not (and (>= (length trimmed) 2)
                   (string= (subseq trimmed 0 2) "--"))))))

(defun split-fricas-statements (expr)
  "Split a multi-line FriCAS input string into individual statement strings.
   Lines that begin with whitespace are treated as continuations of the
   preceding statement. Blank lines and -- comments are skipped.
   Returns a list of trimmed statement strings."
  (let ((lines (fricas-split-lines expr))
        (statements nil)
        (current nil))
    (dolist (line lines)
      (let ((content (string-right-trim '(#\Space #\Tab #\Return) line)))
        (cond
          ;; Blank line: flush current statement
          ((string= (string-trim '(#\Space #\Tab #\Return) content) "")
           (when current
             (push (string-trim '(#\Space #\Tab #\Newline #\Return)
                               (format nil "~{~A~^~%~}" (nreverse current)))
                   statements)
             (setf current nil)))
          ;; Comment line: skip
          ((let ((tr (string-left-trim '(#\Space #\Tab) content)))
             (and (>= (length tr) 2) (string= (subseq tr 0 2) "--")))
           nil)
          ;; Continuation line (starts with whitespace) -- append to current
          ((and current
                (> (length content) 0)
                (or (char= (char content 0) #\Space)
                    (char= (char content 0) #\Tab)))
           (push content current))
          ;; New statement: flush old, start new
          (t
           (when current
             (push (string-trim '(#\Space #\Tab #\Newline #\Return)
                               (format nil "~{~A~^~%~}" (nreverse current)))
                   statements))
           (setf current (list content))))))
    ;; Flush last statement
    (when current
      (push (string-trim '(#\Space #\Tab #\Newline #\Return)
                         (format nil "~{~A~^~%~}" (nreverse current)))
            statements))
    (nreverse statements)))

(defun evaluate-expr (expr)
  "Evaluate FriCAS input, handling multi-line code blocks correctly.
   Single-line or system-command input is passed directly to capture-fricas-output.
   Multi-line input is split into individual statements; each is evaluated
   in sequence and the results are concatenated."
  (let ((clean (string-trim '(#\Space #\Tab #\Newline #\Return) expr)))
    (if (find #\Newline clean)
        ;; Multi-line: split and evaluate each statement
        (let* ((stmts (split-fricas-statements clean))
               (parts
                 (loop for stmt in stmts
                       for result = (capture-fricas-output stmt)
                       when (and result (not (string= result "")))
                         collect result)))
          (format nil "~{~A~^~%~}" parts))
        ;; Single line: fast path
        (capture-fricas-output clean))))

(defun capture-fricas-output (expr)
  (let ((out-str (make-string-output-stream))
        (boot-pkg (find-package "BOOT"))
        (trimmed (string-trim '(#\Space #\Tab #\Newline #\Return) expr)))
    (flet ((do-eval ()
             (ensure-fricas-databases-shared)
             (handler-case
                 (let* ((is-syscmd (and (> (length trimmed) 0)
                                        (char= (char trimmed 0) #\))))
                        (symbols '("$sayBrightlyStream" "$errorStream" "$algebraOutputStream" "$InteractiveMode" "$QuietCommand" "$collectOutput" "CUROUTSTREAM"))
                        (found-syms (mapcar (lambda (s) (find-symbol s boot-pkg)) symbols))
                        (int-frame-sym (find-symbol "$InteractiveFrame" boot-pkg))
                        (int-frame (if (and int-frame-sym (boundp int-frame-sym))
                                       (symbol-value int-frame-sym)
                                       nil))
                        (alg-rec-sym (find-symbol "$algebra_out_rec" boot-pkg))
                        (stream-off-sym (find-symbol "$stream_off" boot-pkg))
                        (alg-rec (when (and alg-rec-sym (boundp alg-rec-sym))
                                   (symbol-value alg-rec-sym)))
                        (stream-off (when (and stream-off-sym (boundp stream-off-sym))
                                      (symbol-value stream-off-sym)))
                        (has-alg-rec (and (vectorp alg-rec) (integerp stream-off) (< stream-off (length alg-rec))))
                        (old-alg-slot (when has-alg-rec (aref alg-rec stream-off))))

                   ;; Ensure we have an InteractiveFrame if we're evaluating
                   (when (and (not int-frame) int-frame-sym)
                     (let ((add-frame (find-symbol "addNewInterpreterFrame" boot-pkg)))
                       (when (and add-frame (fboundp add-frame))
                         (setf int-frame (funcall add-frame "Master"))
                         (set int-frame-sym int-frame))))

                   (let ((sym-list nil) (val-list nil))
                     (loop for sym in found-syms
                           for val in (list out-str out-str out-str t (if is-syscmd nil t) nil out-str)
                           do (when sym
                                (push sym sym-list)
                                (push val val-list)))

                     (progv sym-list val-list
                       (let ((*standard-output* out-str)
                             (*package* boot-pkg))
                         (unwind-protect
                              (progn
                                (when (and is-syscmd has-alg-rec)
                                  (setf (aref alg-rec stream-off) (cons nil out-str)))
                                (let ((res (catch 'boot::|top_level|
                                             (catch 'boot::SPAD_READER
                                               (if is-syscmd
                                                   (boot::|parseAndEvalStr| trimmed)
                                                   (boot::|parseAndEvalToString| expr))))))
                                  (let ((extra (get-output-stream-string out-str))
                                        (res-str (cond
                                                   ((null res) "")
                                                   (is-syscmd "")
                                                   ((consp res) (format nil "~{~A~^~%~}" res))
                                                   (t (format nil "~A" res)))))
                                    (cond
                                      ((string= extra "") res-str)
                                      ((string= res-str "") extra)
                                      (t (format nil "~A~%~A" extra res-str))))))
                           (when (and is-syscmd has-alg-rec)
                             (setf (aref alg-rec stream-off) old-alg-slot)))))))
               (error (c)
                 (format nil "Evaluation Error: ~A" c)))))
      #+openmcl
      (ccl:with-lock-grabbed (*fricas-eval-lock*)
        (do-eval))
      #+sbcl
      (sb-thread:with-mutex (*fricas-eval-lock*)
        (do-eval))
      #-(or openmcl sbcl)
      (do-eval))))

(defun read-binary-line (stream)
  "Read a CRLF/LF-terminated line from a binary stream, returning as string.
   Strips CR characters. Returns :eof on end of stream."
  (let ((bytes (make-array 64 :element-type '(unsigned-byte 8)
                              :adjustable t :fill-pointer 0)))
    (loop for byte = (read-byte stream nil :eof)
          do (cond
               ((eq byte :eof)
                (return (if (zerop (length bytes))
                            :eof
                            #+sbcl (sb-ext:octets-to-string bytes :external-format :utf-8)
                            #+openmcl (ccl:decode-string-from-octets bytes :external-format :utf-8)
                            #-(or sbcl openmcl) (map 'string #'code-char bytes))))
               ((= byte 10) ; LF - end of line
                (return #+sbcl (sb-ext:octets-to-string bytes :external-format :utf-8)
                        #+openmcl (ccl:decode-string-from-octets bytes :external-format :utf-8)
                        #-(or sbcl openmcl) (map 'string #'code-char bytes)))
               ((= byte 13) nil) ; CR - skip
               (t (vector-push-extend byte bytes))))))

(defun mcp-read-chars (stream n)
  "Read exactly N characters from STREAM into a string. For CCL bivalent sockets
   which cannot use read-sequence with a byte array."
  (let ((buf (make-string n)))
    (loop for i from 0 below n
          for ch = (read-char stream nil nil)
          while ch
          do (setf (char buf i) ch))
    buf))

(defun mcp-loop (&optional (input *standard-input*) (output *standard-output*))
  "Main MCP message loop. Auto-detects binary vs text input streams.
   Binary streams (SBCL): reads Content-Length as byte count (correct per LSP spec).
   CCL bivalent socket streams: uses character I/O with Content-Length as char count.
   Plain text streams: falls back to reading Content-Length as character count.
   NOTE: CCL (Clozure CL) bivalent sockets always report 'character' as their
   stream-element-type even though they support binary I/O. We use
   *mcp-use-content-length* as the authoritative signal for LSP/socket framing."
  (let* ((*mcp-output-stream* output)
         (connection-running t)
         ;; True only for SBCL actual binary streams (unsigned-byte 8 element-type).
         ;; CCL bivalent sockets report 'character' so we cannot rely on subtypep.
         (is-binary-sbcl (and (streamp input)
                              (subtypep (stream-element-type input) '(unsigned-byte 8))))
         ;; In socket/LSP mode (*mcp-use-content-length* = T) on CCL we use
         ;; character-mode Content-Length framing (bivalent streams support
         ;; read-char just fine, and we write text headers in send-json too).
         (use-content-length *mcp-use-content-length*)
         (is-binary is-binary-sbcl))
    (handler-case
        (loop while (and connection-running *mcp-running*)
              do (let ((line (if is-binary
                                (read-binary-line input)
                                (read-line input nil :eof))))
                   (cond
                     ((eq line :eof) (return))
                     ((and (stringp line) (> (length line) 14)
                           (string= (subseq line 0 15) "Content-Length:"))
                      (let* ((len-str (string-trim '(#\Return #\Newline #\Space)
                                                   (subseq line 15)))
                             (len (ignore-errors (parse-integer len-str))))
                        (when len
                          ;; Skip remaining headers until empty line
                          (if is-binary
                              (loop for l = (read-binary-line input)
                                    while (and (not (eq l :eof))
                                               (> (length l) 0)))
                              (loop for l = (read-line input nil :eof)
                                    while (and (not (eq l :eof))
                                               (> (length l) 0)
                                               (not (string= l (string #\Return))))))

                          ;; Read the message body
                          (let* ((json-str
                                  (if is-binary
                                      ;; SBCL binary: read exactly len bytes, decode UTF-8
                                      (let ((octets (make-array len
                                                      :element-type '(unsigned-byte 8))))
                                        (read-sequence octets input)
                                        #+sbcl (sb-ext:octets-to-string octets
                                                 :external-format :utf-8)
                                        #+openmcl (ccl:decode-string-from-octets octets
                                                    :external-format :utf-8)
                                        #-(or sbcl openmcl) (map 'string #'code-char octets))
                                      ;; Text/CCL bivalent: read len characters
                                      (if use-content-length
                                          ;; Socket/LSP mode: Content-Length is in bytes
                                          ;; but for ASCII-dominant JSON, chars == bytes.
                                          ;; Use mcp-read-chars for reliable CCL compat.
                                          (mcp-read-chars input len)
                                          ;; Stdlib stdio mode: simple read-sequence
                                          (let ((buf (make-string len)))
                                            (read-sequence buf input)
                                            buf))))
                                 (json (ignore-errors (json-parse json-str))))
                            (if (not json)
                                (send-error nil -32700 "Parse error")
                                (process-mcp-request json))))))
                     ((and use-content-length
                           (stringp line) (> (length line) 0)
                           ;; In socket mode, ignore non-Content-Length lines
                           ;; (they might be partial reads or protocol noise).
                           nil))
                     ((and (stringp line) (> (length line) 0))
                      ;; Fallback for line-based JSON (no Content-Length header, stdio mode)
                      (let ((json (ignore-errors (json-parse line))))
                        (when json (process-mcp-request json)))))))
      (error (c)
        (format *error-output* "MCP Loop aborted: ~A~%" c)))))

(defun process-mcp-request (json)
  (let ((id (gethash "id" json))
        (method (gethash "method" json))
        (params (gethash "params" json)))
    (cond
      ((string= method "initialize") (handle-initialize id params))
      ((string= method "tools/list") (handle-list-tools id))
      ((string= method "tools/call") (handle-call-tool id (gethash "name" params) (gethash "arguments" params)))
      ((string= method "resources/list") (handle-list-resources id))
      ((string= method "resources/read") (handle-read-resource id params))
      ((string= method "repl/runcode") (handle-repl-runcode id params))
      ((string= method "repl/getDocFromWord") (handle-repl-get-doc-from-word id params))
      ((string= method "repl/getDocAt") (handle-repl-get-doc-at id params))
      ((string= method "repl/searchDocumentation") (handle-repl-search-documentation id params))
      ((string= method "repl/getCompletions") (handle-repl-get-completions id params))
      ((string= method "repl/getDefinitions") (handle-repl-get-definitions id params))
      ((string= method "repl/interrupt") nil)
      ((string= method "repl/cd") nil)
      ((string= method "repl/activateProject") nil)
      ((string= method "repl/togglePlotPane") nil)
      ((string= method "repl/toggleProgress") nil)
      ((string= method "repl/toggleDiagnostics") nil)
      ((string= method "notifications/initialized") nil)
      ((string= method "shutdown") (send-result id nil))
      ((string= method "exit") (setf *mcp-running* nil))
      (t (if id (send-error id -32601 (format nil "Method not found: ~A" method)))))))

(defvar *fricas-mcp-initialized* nil)

(defun initialize-fricas-for-mcp ()
  "Initialize FriCAS interpreter for use by MCP tools."
  (when *fricas-mcp-initialized* (return-from initialize-fricas-for-mcp t))
  (let ((boot-pkg (find-package "BOOT")))
    (when boot-pkg
      ;; Redirect standard streams to stderr immediately to avoid polluting stdout (fd 1/3)
      (setf *standard-output* *error-output*)
      (setf *trace-output* *error-output*)
      (setf *debug-io* *error-output*)

      (handler-case
          (let ((msgs-sym (find-symbol "$displayStartMsgs" boot-pkg))
                (quiet-sym (find-symbol "$QuietCommand" boot-pkg))
                (initroot-sym (find-symbol "initroot" boot-pkg))
                (init-sym (find-symbol "fricas_init" boot-pkg))
                (curout-sym (find-symbol "CUROUTSTREAM" boot-pkg))
                (jl-init-sym (find-symbol "init_julia_env" boot-pkg))
                (load-libspad-sym (find-symbol "*FRICAS-LOAD-LIBSPAD*" boot-pkg)))

            (when msgs-sym (set msgs-sym nil))
            (when quiet-sym (set quiet-sym t))

            ;; Ensure CUROUTSTREAM and $algebra_out_rec are redirected to STDERR
            (when curout-sym (set curout-sym *error-output*))
            (let ((alg-rec-sym (find-symbol "$algebra_out_rec" boot-pkg))
                  (stream-off-sym (find-symbol "$stream_off" boot-pkg)))
              (when (and alg-rec-sym (boundp alg-rec-sym)
                         stream-off-sym (boundp stream-off-sym))
                (let ((alg-rec (symbol-value alg-rec-sym))
                      (stream-off (symbol-value stream-off-sym)))
                  (when (and (vectorp alg-rec) (integerp stream-off) (< stream-off (length alg-rec)))
                    (setf (aref alg-rec stream-off) (cons nil *error-output*))))))

            ;; Always ensure initroot is called so $spadroot is derived from FRICAS env var or binary path
            (when (and initroot-sym (fboundp initroot-sym))
              (funcall initroot-sym))

            ;; If fricas_init has not yet run (i.e. *FRICAS-LOAD-LIBSPAD* is true or unbound), run it now.
            ;; This loads libspad, gmp_wrap, julia_wrap and calls interpsys_restart (which opens databases).
            (if (and init-sym
                     (fboundp init-sym)
                     (or (null load-libspad-sym)
                         (not (boundp load-libspad-sym))
                         (symbol-value load-libspad-sym)))
                (let ((*standard-output* (make-broadcast-stream)))
                  (funcall init-sym))
                (let ((interp-restart-sym (find-symbol "interpsys_restart" boot-pkg)))
                  (when (and interp-restart-sym (fboundp interp-restart-sym))
                    (funcall interp-restart-sym))))

            ;; Patch database read for thread-safety before opening them
            (patch-fricas-database-read)

            ;; Force open all databases if they are not already open
            ;; This ensures they are available in the current process
            (let ((interp-db-sym (find-symbol "open_interp_db" boot-pkg))
                  (op-db-sym (find-symbol "open_operation_db" boot-pkg))
                  (cat-db-sym (find-symbol "open_category_db" boot-pkg))
                  (browse-db-sym (find-symbol "open_browse_db" boot-pkg)))
              (when interp-db-sym (funcall interp-db-sym nil))
              (when op-db-sym (funcall op-db-sym nil))
              (when cat-db-sym (funcall cat-db-sym nil))
              (when browse-db-sym (funcall browse-db-sym nil)))

            ;; Ensure foreign libraries (libspad.so, julia_wrap.so) are loaded
            (let ((quiet-load-sym (find-symbol "quiet_load_alien" boot-pkg))
                  (make-abs-sym (find-symbol "make_absolute_filename" boot-pkg))
                  (probe-sym (find-symbol "fricas_probe_file" boot-pkg)))
              (when (and quiet-load-sym make-abs-sym probe-sym)
                (let ((spad-lib (funcall make-abs-sym "/lib/libspad.so")))
                  (when (funcall probe-sym spad-lib)
                    (funcall quiet-load-sym spad-lib)))
                (when (member :fricas_has_julia *features*)
                  (let ((jl-wrap (funcall make-abs-sym "/lib/julia_wrap.so")))
                    (when (funcall probe-sym jl-wrap)
                      (funcall quiet-load-sym jl-wrap))))))

            ;; Initialize Julia if available
            (when (and (member :fricas_has_julia *features*)
                       jl-init-sym
                       (fboundp jl-init-sym))
              (funcall jl-init-sym))

            (setf *fricas-mcp-initialized* t)
            (ensure-fricas-databases-shared)
            t)
        (error (c)
          (format *error-output* "FriCAS initialization failed: ~A~%" c)
          nil)))))

(defun start-socket-mcp-server (port)
  #+sbcl
  (if *mcp-socket*
      (format *error-output* "MCP socket server already running.~%")
      (let ((is-local (stringp port))
            (srv-name (if (member :fricas_has_julia *features*) "jlFriCAS" "FriCAS")))
        (format *error-output* "Starting ~A MCP server on ~A ~A...~%" srv-name (if is-local "Unix socket" "port") port)
        (initialize-fricas-for-mcp)
        (setf *mcp-running* t)
        (setf *mcp-use-content-length* t)
        (let ((socket (if is-local
                          (make-instance 'sb-bsd-sockets:local-socket :type :stream)
                          (make-instance 'sb-bsd-sockets:inet-socket :type :stream :protocol :tcp))))
          (unless is-local
            (setf (sb-bsd-sockets:sockopt-reuse-address socket) t))
          (handler-case
              (progn
                (if is-local
                    (progn
                      (ignore-errors (delete-file port))
                      (sb-bsd-sockets:socket-bind socket port))
                    (sb-bsd-sockets:socket-bind socket #(127 0 0 1) port))
                (sb-bsd-sockets:socket-listen socket 5)
                (setf *mcp-socket* socket)
                (setf *mcp-thread*
                      (sb-thread:make-thread
                       (lambda ()
                         (unwind-protect
                              (loop while *mcp-running*
                                    do (handler-case
                                            (let* ((client-socket (sb-bsd-sockets:socket-accept socket))
                                                   (stream (sb-bsd-sockets:socket-make-stream client-socket
                                                                                              :input t
                                                                                              :output t
                                                                                              :buffering :full
                                                                                              :element-type '(unsigned-byte 8))))
                                              (sb-thread:make-thread
                                               (lambda ()
                                                 (unwind-protect
                                                      (mcp-loop stream stream)
                                                   (close stream)))
                                               :name (format nil "MCP Client on ~A" port)))
                                          (error (c)
                                            (when *mcp-running*
                                              (format *error-output* "Socket accept error: ~A~%" c)))))
                           (sb-bsd-sockets:socket-close socket)
                           (when (and is-local (probe-file port)) (ignore-errors (delete-file port)))
                           (setf *mcp-socket* nil)))
                       :name "MCP Socket Listener")))
            (error (c)
              (sb-bsd-sockets:socket-close socket)
              (format *error-output* "Failed to start socket server: ~A~%" c))))))
  #+openmcl
  (if *mcp-socket*
      (format *error-output* "MCP socket server already running.~%")
      (let ((is-local (stringp port))
            (srv-name (if (member :fricas_has_julia *features*) "jlFriCAS" "FriCAS")))
        (format *error-output* "Starting ~A MCP server on ~A ~A...~%"
                srv-name (if is-local "Unix socket" "port") port)
        (initialize-fricas-for-mcp)
        (setf *mcp-running* t)
        (setf *mcp-use-content-length* t)
        (handler-case
            (let ((listener (if is-local
                                (progn
                                  (ignore-errors (delete-file port))
                                  (ccl:make-socket :address-family :file
                                                   :connect :passive
                                                   :local-filename port
                                                   :format :bivalent))
                                (ccl:make-socket :connect :passive
                                                 :local-host "127.0.0.1"
                                                 :local-port port
                                                 :reuse-address t
                                                 :format :bivalent))))
              (setf *mcp-socket* listener)
              (setf *mcp-thread*
                    (ccl:process-run-function "MCP Socket Listener"
                      (lambda ()
                        (unwind-protect
                             (loop while *mcp-running*
                                   do (handler-case
                                           (let ((client (ccl:accept-connection listener)))
                                             (ccl:process-run-function
                                               (format nil "MCP Client on ~A" port)
                                               (lambda ()
                                                 (unwind-protect
                                                      (mcp-loop client client)
                                                   (close client)))))
                                         (error (c)
                                           (when *mcp-running*
                                             (format *error-output* "Socket accept error: ~A~%" c)))))
                          (close listener)
                          (when (and is-local (probe-file port))
                            (ignore-errors (delete-file port)))
                          (setf *mcp-socket* nil))))))
            (error (c)
              (format *error-output* "Failed to start socket server: ~A~%" c))))))

(defun start-socket-mcp-client (port)
  #+sbcl
  (let ((is-local (stringp port)))
    (format *error-output* "Connecting to MCP server on ~A ~A...~%" (if is-local "Unix socket" "port") port)
    (finish-output *error-output*)
    (initialize-fricas-for-mcp)
    (setf *mcp-use-content-length* t)
    (let ((socket (if is-local
                      (make-instance 'sb-bsd-sockets:local-socket :type :stream)
                      (make-instance 'sb-bsd-sockets:inet-socket :type :stream :protocol :tcp))))
      (handler-case
          (progn
            (if is-local
                (sb-bsd-sockets:socket-connect socket port)
                (sb-bsd-sockets:socket-connect socket #(127 0 0 1) port))
            (let ((stream (sb-bsd-sockets:socket-make-stream socket
                                                           :input t
                                                           :output t
                                                           :buffering :full
                                                           :element-type '(unsigned-byte 8))))
              (setf *mcp-running* t)
              (setf *mcp-thread*
                    (sb-thread:make-thread
                     (lambda ()
                       (unwind-protect
                            (mcp-loop stream stream)
                         (close stream)
                         (sb-bsd-sockets:socket-close socket)
                         (setf *mcp-thread* nil)))
                     :name "MCP Client Thread"))))
        (error (c)
          (sb-bsd-sockets:socket-close socket)
          (format *error-output* "Failed to connect to socket server: ~A~%" c)))))
  #+openmcl
  (let ((is-local (stringp port)))
    (format *error-output* "Connecting to MCP server on ~A ~A...~%"
            (if is-local "Unix socket" "port") port)
    (finish-output *error-output*)
    (initialize-fricas-for-mcp)
    (setf *mcp-use-content-length* t)
    (handler-case
        (let ((stream (if is-local
                          (ccl:make-socket :address-family :file
                                           :remote-filename port
                                           :format :bivalent)
                          (ccl:make-socket :remote-host "127.0.0.1"
                                           :remote-port port
                                           :format :bivalent))))
          (setf *mcp-running* t)
          (setf *mcp-thread*
                (ccl:process-run-function "MCP Client Thread"
                  (lambda ()
                    (unwind-protect
                         (mcp-loop stream stream)
                      (close stream)
                      (setf *mcp-thread* nil))))))
      (error (c)
        (format *error-output* "Failed to connect to socket server: ~A~%" c)))))

(defun start-mcp-server ()
  (if (or *mcp-thread* *mcp-socket*)
      (format *error-output* "MCP server already running.~%")
      (let ((srv-name (if (member :fricas_has_julia *features*) "jlFriCAS" "FriCAS")))
        (format *error-output* "Starting ~A MCP server on stdio...~%" srv-name)
        (initialize-fricas-for-mcp)
        (setf *mcp-running* t)
        (setf *mcp-use-content-length* nil) ;; stdio mode uses newline-delimited JSON
        (setf *mcp-thread*
              #+sbcl (sb-thread:make-thread
                      (lambda () (mcp-loop))
                      :name "MCP Server")
              #+openmcl (ccl:process-run-function "MCP Server"
                          (lambda () (mcp-loop)))))))

(defun stop-mcp-server ()
  (setf *mcp-running* nil)
  (when *mcp-socket*
    #+sbcl (sb-bsd-sockets:socket-close *mcp-socket*)
    #+openmcl (close *mcp-socket*))
  (setf *mcp-thread* nil))

(defun check-mcp-args ()
  "Check command line arguments for --mcp or --mcp-port flags and start server."
  (let* ((args (fricas-lisp:|getCLArgs|))
         (port-pos (position "--mcp-port" args :test #'string=))
         (raw-port-arg (when (and port-pos (< (1+ port-pos) (length args)))
                          (nth (1+ port-pos) args)))
         (port (when raw-port-arg
                 (handler-case (parse-integer raw-port-arg)
                    (error () raw-port-arg)))))
    (cond
      (port
       (format *error-output* "MCP socket mode detected on ~A ~A. Initializing FriCAS...~%" (if (stringp port) "Unix socket" "port") port)
       (start-socket-mcp-server port)
       ;; Keep main thread alive
       (loop while *mcp-running* do (sleep 1))
       (fricas-lisp:quit))
      ((member "--mcp" args :test #'string=)
       (let ((is-ls (or (boot::|getEnv| "FRICAS_LANGUAGESERVER")
                        (member "--lsp" args :test #'string=))))
         (setf *mcp-use-content-length* (if is-ls t nil))
         (format *error-output* "MCP stdio flag detected (~A mode). Initializing FriCAS...~%"
                 (if is-ls "LSP" "MCP")))

       ;; Use fd 3 for output (original stdout), fd 0 for input
       #+sbcl
       (let* ((using-fd3 t)
              (bin-out (handler-case
                           (sb-sys:make-fd-stream 3
                                                  :output t
                                                  :buffering :full
                                                  :element-type '(unsigned-byte 8))
                         (error ()
                           (setf using-fd3 nil)
                           (let ((saved-fd (sb-posix:dup 1)))
                             (sb-posix:dup2 2 1)
                             (sb-sys:make-fd-stream saved-fd
                                                    :output t
                                                    :buffering :full
                                                    :element-type '(unsigned-byte 8))))))
              (bin-in (sb-sys:make-fd-stream 0
                                              :input t
                                              :element-type '(unsigned-byte 8))))
         (setf *mcp-json-stream* bin-out)
         ;; Redirect fd 1 to stderr (fd 2) at the C level when using fd 3 too,
         ;; so any C-level output (e.g. "Checking for foreign routines")
         ;; goes to stderr instead of leaking to the MCP client.
         (when using-fd3
           (sb-posix:dup2 2 1))
         (unwind-protect
              (progn
                (initialize-fricas-for-mcp)
                (setf *mcp-running* t)
                (mcp-loop bin-in bin-out))
           (fricas-lisp:quit)))
       #+openmcl
       (let* ((using-fd3 t)
              (bin-out (handler-case
                           (ccl::make-fd-stream 3
                                                :direction :output
                                                :element-type '(unsigned-byte 8))
                         (error ()
                           (setf using-fd3 nil)
                           (let ((saved-fd (ccl:external-call "dup" :int 1 :int)))
                             (ccl:external-call "dup2" :int 2 :int 1 :int)
                             (ccl::make-fd-stream saved-fd
                                                  :direction :output
                                                  :element-type '(unsigned-byte 8))))))
              (bin-in (ccl::make-fd-stream 0
                                            :direction :input
                                            :element-type '(unsigned-byte 8))))
         (setf *mcp-json-stream* bin-out)
         ;; Redirect fd 1 to stderr (fd 2) at the C level when using fd 3 too.
         (when using-fd3
           (ccl:external-call "dup2" :int 2 :int 1 :int))
         (unwind-protect
              (progn
                (initialize-fricas-for-mcp)
                (setf *mcp-running* t)
                (format *error-output* "STARTING MCP SERVER LOOP...~%")
                (finish-output *error-output*)
                (mcp-loop bin-in bin-out))
           (fricas-lisp:quit)))))))

(in-package :boot)

(defun |startMCPServer| ()
  (fricas-mcp:start-mcp-server))

(defun |stopMCPServer| ()
  (fricas-mcp:stop-mcp-server))

(defun |sendDisplay| (kind data)
  (fricas-mcp::|sendDisplay| kind data))

(defun |mcp| (args)
  "Main entry point for )lisp |mcp| command."
  (let ((cmd (if (consp args) (car args) args)))
    (cond
      ((or (null cmd) (eq cmd '|start|))
       (|startMCPServer|))
      ((eq cmd '|stop|)
       (|stopMCPServer|))
      (t (format t "Unknown MCP command: ~A (use 'start' or 'stop')~%" cmd)))))

(fricas-mcp:check-mcp-args)
