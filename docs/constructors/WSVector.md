# WSVector

> **Kind**: Domain &nbsp;|&nbsp; \[[Source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L233)\] &nbsp;|&nbsp; **Group**: WS — MathLink

## Description

Julia WS vectors using the MathLink Julia package.

**WSVector(E: WSObject) is a domain constructor.**  
**Abbreviation for WSVector is WSVEC**

## Signatures

```fricas
 #? : % -> NonNegativeInteger if % has ATFINAG    #? : % -> WSInteger
 ?*? : (%, E) -> %    ?*? : (E, %) -> %
 ?*? : (WSInteger, %) -> %    ?*? : (Integer, %) -> % if E has ABELGRP
 ?+? : (%, %) -> %    -? : % -> %
 ?-? : (%, %) -> %    ?<? : (%, %) -> Boolean if % has ATFINAG and E has ORDSET
 ?<=? : (%, %) -> Boolean if % has ATFINAG and E has ORDSET    ?=? : (%, %) -> Boolean
 ?>? : (%, %) -> Boolean if % has ATFINAG and E has ORDSET    ?>=? : (%, %) -> Boolean if % has ATFINAG and E has ORDSET
 accumulate : % -> % if E has WSNUM    any? : ((E -> Boolean), %) -> Boolean if % has ATFINAG
 append : (%, E) -> %    coerce : % -> WSMatrix(E) if E has WSRING
 coerce : List(E) -> %    coerce : % -> WSExpression
 coerce : % -> JLObject    coerce : % -> OutputForm
 concat : (%, E) -> %    concat : (E, %) -> %
 concat : (%, %) -> %    concat : List(%) -> %
 construct : List(E) -> %    convert : % -> InputForm if E has KONVERT(INFORM)
 convert : % -> String    copy : % -> %
 copyInto! : (%, %, Integer) -> % if % has ATFINAG and % has ATSHMUT    count : ((E -> Boolean), %) -> NonNegativeInteger if % has ATFINAG
 count : (E, %) -> NonNegativeInteger if % has ATFINAG and E has BASTYPE    cross : (%, %) -> %
 delete : (%, Integer) -> %    delete : (%, UniversalSegment(Integer)) -> %
 delete : (%, WSList(WSInteger)) -> %    differences : % -> % if E has WSNUM
 dimensions : % -> WSList(WSInteger)    dot : (%, %) -> E
 elt : (%, Integer, E) -> E    elt : (%, UniversalSegment(Integer)) -> %
 elt : (%, Integer) -> E    empty : () -> %
 empty? : % -> Boolean    entries : % -> List(E)
 entry? : (E, %) -> Boolean if % has ATFINAG and E has BASTYPE    eq? : (%, %) -> Boolean
 eval : (%, List(Equation(E))) -> % if E has EVALAB(E) and E has SETCAT    eval : (%, Equation(E)) -> % if E has EVALAB(E) and E has SETCAT
 eval : (%, E, E) -> % if E has EVALAB(E) and E has SETCAT    eval : (%, List(E), List(E)) -> % if E has EVALAB(E) and E has SETCAT
 every? : ((E -> Boolean), %) -> Boolean if % has ATFINAG    extract : (%, WSExpression) -> %
 fill! : (%, E) -> % if % has ATSHMUT    find : ((E -> Boolean), %) -> Union(E,"failed")
 first : (%, NonNegativeInteger) -> %    first : % -> E
 hash : % -> SingleInteger if % has ATFINAG and E has HASHABL    hashUpdate! : (HashState, %) -> HashState if % has ATFINAG and E has HASHABL
 index? : (Integer, %) -> Boolean    indices : % -> List(Integer)
 insert : (E, %, Integer) -> %    insert : (%, %, Integer) -> %
 insert : (%, E, WSInteger) -> %    intersection : (%, %) -> %
 jWSAggregate : List(E) -> %    jWSInterpret : (String, String, String) -> %
 jWSInterpret : (String, String) -> %    jWSInterpret : String -> %
 jWSVector : String -> %    jWSVector : List(E) -> %
 jlAbout : % -> Void    jlApply : (String, %, %, %, %, %) -> JLObject
 jlApply : (String, %, %, %, %) -> JLObject    jlApply : (String, %, %, %) -> JLObject
 jlApply : (String, %, %) -> JLObject    jlApply : (String, %) -> JLObject
 jlCopy : % -> %    jlDeepCopy : % -> %
 jlDisplay : % -> Void    jlDump : % -> Void
 jlEval : % -> %    jlFieldNames : % -> JLObject
 jlGetField : (%, JLSymbol) -> JLObject    jlGetJuliaIndex : % -> String
 jlGetProperty : (%, JLSymbol) -> JLObject    jlHead : % -> WSSymbol
 jlId : % -> Integer    jlNames : % -> JLObject
 jlObject : () -> String    jlPrint : % -> Void
 jlPropertyNames : % -> JLObject    jlRef : % -> SExpression
 jlSymbolic : % -> String    jlText : (%, String) -> List(String)
 jlType : % -> Symbol    jlWSApply : (String, List(%)) -> WSExpression
 jlWSApply : (String, %, %, %, %, %) -> WSExpression    jlWSApply : (String, %, %, %, %) -> WSExpression
 jlWSApply : (String, %, %, %) -> WSExpression    jlWSApply : (String, %, %) -> WSExpression
 jlWSApply : (String, %) -> WSExpression    jlWSEval : (String, List(%)) -> WSExpression
 jlWSEval : (String, %, %, %, %, %) -> WSExpression    jlWSEval : (String, %, %, %, %) -> WSExpression
 jlWSEval : (String, %, %, %) -> WSExpression    jlWSEval : (String, %, %) -> WSExpression
 jlWSEval : (String, %) -> WSExpression    jlimref : String -> %
 jlref : String -> %    join : (%, %) -> %
 last : % -> E    latex : % -> String
 leftTrim : (%, E) -> % if % has ATFINAG and E has BASTYPE    length : % -> E if E has RADCAT and E has RING
 length : % -> WSInteger    less? : (%, NonNegativeInteger) -> Boolean
 map : ((E -> E), %) -> %    map : (((E, E) -> E), %, %) -> %
 map! : ((E -> E), %) -> % if % has ATSHMUT    max : (((E, E) -> Boolean), %) -> E if % has ATFINAG
 max : % -> E if % has ATFINAG and E has ORDSET    max : (%, %) -> % if % has ATFINAG and E has ORDSET
 maxIndex : % -> Integer if Integer has ORDSET    member? : (E, %) -> Boolean if % has ATFINAG and E has BASTYPE
 members : % -> List(E) if % has ATFINAG    merge : (((E, E) -> Boolean), %, %) -> % if % has ATFINAG
 merge : (%, %) -> % if % has ATFINAG and E has ORDSET    merge_unique : (((E, E) -> Boolean), %, %) -> % if % has ATFINAG and E has BASTYPE
 min : % -> E if % has ATFINAG and E has ORDSET    min : (%, %) -> % if % has ATFINAG and E has ORDSET
 minIndex : % -> Integer if Integer has ORDSET    missing? : % -> Boolean
 more? : (%, NonNegativeInteger) -> Boolean    mutable? : % -> Boolean
 negative? : % -> Boolean if % has SETCATZ and % has ATFINAG and E has ORDSET    new : (NonNegativeInteger, E) -> %
 norm : % -> E    nothing? : % -> Boolean
 numeric : (%, PositiveInteger) -> WSExpression    numeric : % -> WSExpression
 numeric? : % -> Boolean    outerProduct : (%, %) -> Matrix(E) if E has RING
 part : (%, WSInteger) -> E    parts : % -> List(E) if % has ATFINAG
 position : ((E -> Boolean), %) -> Integer if % has ATFINAG    position : (E, %) -> Integer if % has ATFINAG and E has BASTYPE
 position : (E, %, Integer) -> Integer if % has ATFINAG and E has BASTYPE    positive? : % -> Boolean if % has SETCATZ and % has ATFINAG and E has ORDSET
 prepend : (%, E) -> %    qelt : (%, Integer) -> E
 qsetelt : (%, Integer, E) -> %    qsetelt! : (%, Integer, E) -> E if % has ATSHMUT
 qsetelt! : (%, Integer, E) -> %    reduce : (((E, E) -> E), %, E, E) -> E if % has ATFINAG and E has BASTYPE
 reduce : (((E, E) -> E), %, E) -> E if % has ATFINAG    reduce : (((E, E) -> E), %) -> E if % has ATFINAG
 remove : (E, %) -> % if % has ATFINAG and E has BASTYPE    remove : ((E -> Boolean), %) -> % if % has ATFINAG
 removeDuplicates : % -> %    replacePart : (%, %) -> %
 rest : % -> %    reverse : (%, WSList(WSInteger)) -> %
 reverse : (%, WSInteger) -> %    reverse : % -> %
 reverse! : % -> % if % has ATFINAG and % has ATSHMUT    riffle : (%, %, %) -> %
 riffle : (%, %) -> %    rightTrim : (%, E) -> % if % has ATFINAG and E has BASTYPE
 sample : () -> %    select : ((E -> Boolean), %) -> % if % has ATFINAG
 setIntersection : (%, %) -> %    setelt : (%, Integer, E) -> %
 setelt! : (%, Integer, E) -> E if % has ATSHMUT    setelt! : (%, UniversalSegment(Integer), E) -> E if % has ATSHMUT
 setelt! : (%, Integer, E) -> %    sign : % -> Integer if % has SETCATZ and % has ATFINAG and E has ORDSET
 size? : (%, NonNegativeInteger) -> Boolean    smaller? : (%, %) -> Boolean if % has ATFINAG and E has COMPAR or % has ATFINAG and E has ORDSET
 sort : (((E, E) -> Boolean), %) -> % if % has ATFINAG    sort : % -> %
 sort! : (((E, E) -> Boolean), %) -> % if % has ATFINAG and % has ATSHMUT    sort! : % -> % if % has ATFINAG and % has ATSHMUT and E has ORDSET
 sorted? : (((E, E) -> Boolean), %) -> Boolean if % has ATFINAG    sorted? : % -> Boolean
 string : % -> String    swap! : (%, Integer, Integer) -> Void if % has ATSHMUT
 take : (%, WSList(WSInteger)) -> %    take : (%, Integer) -> %
 toString : % -> String    total : % -> E if E has WSNUM
 transpose : % -> %    trim : (%, E) -> % if % has ATFINAG and E has BASTYPE
 union : (%, %) -> %    vector : WSList(E) -> %
 zero : NonNegativeInteger -> % if E has ABELMON    zero? : % -> Boolean if E has ABELMON
 ?~=? : (%, %) -> Boolean
```

## Operations

### Operations Overview

| Operation | Summary |
| :--- | :--- |
| [`#`](#op-hash) | Where: Str : SetCategory Sym : SetCategory Int : SetCategory Flt : SetCategory #(u) return... |
| [`*`](#op-mul) | Operation defined in WSVector |
| [`+`](#op-add) | Operation defined in WSVector |
| [`<`](#op-lt) | Operation defined in WSVector |
| [`<=`](#op-le) | Operation defined in WSVector |
| [`>`](#op-gt) | Operation defined in WSVector |
| [`>=`](#op-ge) | Operation defined in WSVector |
| [`accumulate`](#accumulate) | accumulate(agg) returns the partial sums of elements in agg. |
| [`any?`](#any) | any?(p, u) tests if p(x) is true for any element x of u. Note: for collections, any?(p, u)... |
| [`append`](#append) | Where: S : Type append(l, elt) appends elt to the list l. |
| [`coerce`](#coerce) | Where: F : Field Expon : OrderedAbelianMonoidSup VarSet : OrderedSet DPoly : PolynomialCat... |
| [`concat`](#concat) | concat(u, v) returns an aggregate consisting of the elements of u followed by the elements... |
| [`construct`](#construct) | Where: V : Join(SetCategory,Aggregate) C : Join(SetCategory,Aggregate) construct([x, y, ..... |
| [`convert`](#convert) | Where: R : Join(SemiRng,AbelianMonoid) convert(a) transforms a into an element of S. |
| [`copy`](#copy) | copy(u) returns a top-level (non-recursive) copy of u. Note: for collections, copy(u) = [x... |
| [`copyInto!`](#copyinto) | copyInto!(u, v, i) returns aggregate u containing a copy of v inserted at element i. |
| [`count`](#count) | count(x, u) returns the number of occurrences of x in u. For collections, count(x, u) = re... |
| [`cross`](#cross) | cross(u, v) constructs the cross product of u and v. Error: if u and v are not of length 3... |
| [`delete`](#delete) | delete(u, i) returns a copy of u with the ith element deleted. Note: delete(u, i) = concat... |
| [`differences`](#differences) | differences(agg) returns the differences between adjacent elements in agg. |
| [`dimensions`](#dimensions) | dimensions(agg) returns dimensions of agg. |
| [`dot`](#dot) | dot(v1, v2) is the dot product of v1 and v2. |
| [`elt`](#elt) | Where: C : OrderedSet D : Ring elt(agg,i) returns the i-th element. |
| [`empty`](#empty) | empty()\$D creates an aggregate of type D with 0 elements. Note: The \$D can be dropped if... |
| [`empty?`](#empty) | empty?(u) tests if u has 0 elements. |
| [`entries`](#entries) | entries(u) returns a list of all the entries of aggregate u in no assumed order. |
| [`entry?`](#entry) | entry?(x, u) tests if x equals u . i for some index i. |
| [`eq?`](#eq) | eq?(u, v) tests if u and v are same objects. |
| [`eval`](#eval) | Where: R : NMRing x : Symbol eval(f, x, v) replaces x by v in f. |
| [`every?`](#every) | every?(p, u) tests if p(x) is true for all elements x of u. Note: for collections, every?(... |
| [`extract`](#extract) | extract(agg, parts) extracts parts of agg. |
| [`fill!`](#fill) | fill!(u, x) replaces each entry in aggregate u by x. The modified u is returned as value. |
| [`find`](#find) | find(p, u) returns the first x in u such that p(x) is true, and "failed" otherwise. |
| [`first`](#first) | first(u, n) returns a copy of the first n elements of u. Error: if u has less than n eleme... |
| [`hash`](#hash) | hash(s) calculates a hash code for s. |
| [`hashUpdate!`](#hashupdate) | hashUpdate!(hs, s) computes new HashState from old and s used for incremental computation ... |
| [`index?`](#index) | index?(i, u) tests if i is an index of aggregate u. |
| [`indices`](#indices) | indices(u) returns a list of indices of aggregate u in no particular order. |
| [`insert`](#insert) | insert(v, u, i) returns a copy of u having v inserted beginning at the ith element. Note: ... |
| [`intersection`](#intersection) | intersection(agg1, agg2) is the intersection operator. |
| [`jWSAggregate`](#jwsaggregate) | jWSAggregate(list) constructs agg to a WSAggregate. |
| [`jWSInterpret`](#jwsinterpret) | jWSInterpret(form) interprets form. |
| [`jWSVector`](#jwsvector) | jWSVector(list) constructs list as a WSVector. |
| [`jlAbout`](#jlabout) | jlAbout(obj) displays Julia information about obj if you have About.jl installed in Julia. |
| [`jlApply`](#jlapply) | jlApply(func, obj) applies the function func with obj as parameter and returns the result ... |
| [`jlCopy`](#jlcopy) | jlCopy(obj) returns a shallow copy of obj if it supports it the outer structure is copied ... |
| [`jlDeepCopy`](#jldeepcopy) | jlDeepCopy(obj) returns a deep copy of obj if it supports it the outer and the inner struc... |
| [`jlDisplay`](#jldisplay) | jlDisplay(v) pretty prints v (à la Julia). |
| [`jlDump`](#jldump) | jlDump(obj) dumps (shows) the Julia object (internal structure with types). |
| [`jlEval`](#jleval) | jlEval(expr) evaluates expr using the WS Transport Protocol. |
| [`jlFieldNames`](#jlfieldnames) | jlFieldNames(obj) returns the field names of obj. |
| [`jlGetField`](#jlgetfield) | jlGetField(obj, sym) returns the property/element sym of obj. |
| [`jlGetJuliaIndex`](#jlgetjuliaindex) | jlGetJuliaIndex(obj) returns the string that allows access to the Julia indexed dictionary... |
| [`jlGetProperty`](#jlgetproperty) | jlGetProperty(obj, sym) returns the property/element sym of obj. |
| [`jlHead`](#jlhead) | jlHead(expr) returns the Head type of expr. |
| [`jlId`](#jlid) | jlId(obj) returns the Julia indexed dictionary index referencing the object obj. |
| [`jlNames`](#jlnames) | jlNames(obj) returns the names of obj depending of the type of obj. |
| [`jlObject`](#jlobject) | jlObject() returns the internal Julia name of the Julia module used. For example: |
| [`jlPrint`](#jlprint) | jlPrint(v) prints v (à la Julia). |
| [`jlPropertyNames`](#jlpropertynames) | jlPropertyNames(obj) returns the property/element names of obj. |
| [`jlRef`](#jlref) | jlRef(obj) returns the internal Lisp representation of the Julia object obj. |
| [`jlSymbolic`](#jlsymbolic) | jlSymbolic(expr) returns the symbolic 'FullForm'. |
| [`jlText`](#jltext) | jlText(obj, mimest) returns the text representation of obj as a list of String lines with ... |
| [`jlType`](#jltype) | jlType(obj) returns the Julia type of obj. |
| [`jlWSApply`](#jlwsapply) | jlWSApply(sym, x) creates an unevaluated Wolfram expression sym[x]. |
| [`jlWSEval`](#jlwseval) | Where: R : WSNumber jlWSEval(func, x) evaluates the Wolfram function func on x. |
| [`jlimref`](#jlimref) | jlimref(str) evaluates the Julia command str and returns the corresponding FriCAS Julia im... |
| [`jlref`](#jlref) | jlref(str) evaluates the Julia command str and returns the corresponding FriCAS Julia muta... |
| [`join`](#join) | Where: C : OrderedSet D : Ring join(agg1, agg2) joins the two aggregates agg1 and agg2. |
| [`last`](#last) | Where: S : Type last(agg) returns the last element of agg. |
| [`latex`](#latex) | latex(s) returns a LaTeX-printable output representation of s. |
| [`leftTrim`](#lefttrim) | leftTrim(u, x) returns a copy of u with all leading x deleted. For example, leftTrim(" abc... |
| [`length`](#length) | Where: R : Ring UP : UnivariatePolynomialCategory(R) F : Join(FloatingPointSystem,Retracta... |
| [`less?`](#less) | less?(u, n) tests if u has less than n elements. |
| [`map`](#map) | Where: S : Type map(f, u) returns a copy of u with each element x replaced by f(x). For co... |
| [`map!`](#map) | Where: R : Type Row : IndexedAggregate(Integer,R) Col : IndexedAggregate(Integer,R) map!(f... |
| [`max`](#max) | max(x,y) returns the maximum of x and y relative to "<". |
| [`maxIndex`](#maxindex) | maxIndex(u) returns the maximum index i of aggregate u. Note: in general, maxIndex(u) = re... |
| [`member?`](#member) | member?(x, u) tests if x is a member of u. For collections, member?(x, u) = reduce(or, [x=... |
| [`members`](#members) | Where: P : Join(PartialOrder,SetCategory) R : Field members(u) returns a list of the conse... |
| [`merge`](#merge) | Where: VS : AbelianGroup merge(u, v) merges u and v in ascending order. Note: merge(u, v) ... |
| [`merge_unique`](#merge_unique) | merge_unique(p, a, b) returns an aggregate c which merges a and b uniquely. p is a binary ... |
| [`min`](#min) | min(x,y) returns the minimum of x and y relative to "<". |
| [`minIndex`](#minindex) | minIndex(u) returns the minimum index i of aggregate u. Note: in general, minIndex(a) = re... |
| [`missing?`](#missing) | missing?(obj) checks whether or not obj is missing. |
| [`more?`](#more) | more?(u, n) tests if u has more than n elements. |
| [`mutable?`](#mutable) | Where: VAR : OrderedSet F : Field mutable?(obj) checks whether or not obj is mutable. |
| [`negative?`](#negative) | Where: R : OrderedAbelianSemiGroup negative?(x) tests whether x is strictly less than 0. |
| [`new`](#new) | Where: C : OrderedSet D : Ring new(n, x) returns a new aggregate of size n all of whose en... |
| [`norm`](#norm) | Where: E : WSRing norm(v) computes the norm of the vector v. |
| [`nothing?`](#nothing) | nothing?(obj) checks whether or not obj is nothing. |
| [`numeric`](#numeric) | Where: S : ConvertibleTo(Float) numeric(expr) returns numerical expr if possible. |
| [`numeric?`](#numeric) | numeric?(x) checks whether or not x is or would yield a number. |
| [`outerProduct`](#outerproduct) | outerProduct(u, v) constructs the matrix whose (i, j)'th element is u(i)*v(j). |
| [`part`](#part) | part(agg,i) returns the i-th element. |
| [`parts`](#parts) | Where: R : Type Row : IndexedAggregate(Integer,R) Col : IndexedAggregate(Integer,R) parts(... |
| [`position`](#position) | position(x, a) returns the index i of the first occurrence of x in a, and minIndex(a) - 1 ... |
| [`positive?`](#positive) | Where: R : OrderedAbelianSemiGroup positive?(x) tests whether x is strictly greater than 0... |
| [`prepend`](#prepend) | prepend(l, elt) prepends elt to the list l. |
| [`qelt`](#qelt) | qelt(agg,i) returns the i-th element. No checks are done at the FriCAS level. |
| [`qsetelt`](#qsetelt) | qsetelt(l,i,elem) returns a copy of l with i-th element replaced by the element elem. No c... |
| [`qsetelt!`](#qsetelt) | qsetelt!(l,i,elem) returns l with i-th element replaced by elem. No checks are done at the... |
| [`reduce`](#reduce) | Where: m : NonNegativeInteger n : NonNegativeInteger R1 : Join(SemiRng,AbelianMonoid) Row1... |
| [`remove`](#remove) | remove(x, u) returns a copy of u with all elements equal to x removed. Note: remove(x, u) ... |
| [`removeDuplicates`](#removeduplicates) | removeDuplicates(u) returns a copy of u with all duplicates removed. |
| [`replacePart`](#replacepart) | replacePart(expr, part) replaces expr using rule(s) expressing position(s). |
| [`rest`](#rest) | Where: S : Type rest(agg) returns agg without the first element. |
| [`reverse`](#reverse) | Where: n : PositiveInteger K : Field bLin : SquareMatrix(n,K) reverse(a) returns a copy of... |
| [`reverse!`](#reverse) | Where: S : Type reverse!(u) returns u with its elements in reverse order. |
| [`riffle`](#riffle) | riffle(agg, elts) riffles (interleaves) element(s) elts inserts them. |
| [`rightTrim`](#righttrim) | rightTrim(u, x) returns a copy of u with all trailing occurrences of x deleted. For exampl... |
| [`sample`](#sample) | sample yields a value of type % |
| [`select`](#select) | select(p, u) returns a copy of u containing only those elements such p(x) is true. Note: s... |
| [`setIntersection`](#setintersection) | Where: S : Type setIntersection(agg1, agg2) is the intersection set operator. |
| [`setelt`](#setelt) | setelt(l,i,elem) returns a copy of l with i-th element replaced by the element elem. |
| [`setelt!`](#setelt) | setelt!(l,i,elem) returns l with i-th element replaced by elem. |
| [`sign`](#sign) | Where: R : WSNumber sign(x) is 1 if x is positive, -1 if x is negative, 0 if x equals 0. |
| [`size?`](#size) | size?(u, n) tests if u has exactly n elements. |
| [`smaller?`](#smaller) | smaller?(x, y) is a strict ordering on depending on representatives of elements of the set... |
| [`sort`](#sort) | Where: VS : AbelianGroup sort(u) returns a copy of u with elements in ascending order. Not... |
| [`sort!`](#sort) | sort!(u) returns u with its elements in ascending order. |
| [`sorted?`](#sorted) | sorted?(u) tests if the elements of u are in ascending order. |
| [`string`](#string) | Where: Str : SetCategory Sym : SetCategory Int : SetCategory Flt : SetCategory string(jt) ... |
| [`swap!`](#swap) | swap!(u, i, j) interchanges elements i and j of aggregate u. No meaningful value is return... |
| [`take`](#take) | take(l,i) returns the first i elements. |
| [`toString`](#tostring) | toString(obj) returns the string representation of obj. |
| [`total`](#total) | total(agg) returns the sum of the elements in agg. |
| [`transpose`](#transpose) | Where: E : WSRing transpose(v) transposes v. For esoteric purpose, and if you know what yo... |
| [`trim`](#trim) | trim(u, x) returns a copy of u with all occurrences of x deleted from right and left ends.... |
| [`union`](#union) | Where: S : SetCategory union(agg1, agg2) is the union set operator. Elements are sorted on... |
| [`vector`](#vector) | vector(list) returns list as a vector. Inplace coercion. |
| [`zero`](#zero) | zero(n) creates a zero vector of length n. |
| [`zero?`](#zero) | zero?(x) returns true if x is a zero vector, false otherwise. |
| [`~=`](#op-neq) | Operation defined in WSVector |

### Detailed Documentation

#### `#` <a id="op-hash"></a>

##### `#` : `% -> NonNegativeInteger`

Where: Str : SetCategory Sym : SetCategory Int : SetCategory Flt : SetCategory #(u) returns the number of elements in u.

- **From**: `Aggregate`

##### `#` : `% -> WSInteger`

Where: R : Ring E : Join(Monoid,OrderedMagma) #(agg) returns the length of agg. 0 if it is a scalar.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `#` : `% -> NonNegativeInteger if % has ATFINAG`

Operation defined in WSVector.

#### `*` <a id="op-mul"></a>

##### `*` : `(%, E) -> %`

Operation defined in WSVector.

##### `*` : `(E, %) -> %`

Operation defined in WSVector.

##### `*` : `(WSInteger, %) -> %`

Operation defined in WSVector.

##### `*` : `(Integer, %) -> % if E has ABELGRP`

Operation defined in WSVector.

#### `+` <a id="op-add"></a>

Operation defined in WSVector.

- **Signature**: `(%, %) -> %`

#### `<` <a id="op-lt"></a>

Operation defined in WSVector.

- **Signature**: `(%, %) -> Boolean if % has ATFINAG and E has ORDSET`

#### `<=` <a id="op-le"></a>

Operation defined in WSVector.

- **Signature**: `(%, %) -> Boolean if % has ATFINAG and E has ORDSET`

#### `>` <a id="op-gt"></a>

Operation defined in WSVector.

- **Signature**: `(%, %) -> Boolean if % has ATFINAG and E has ORDSET`

#### `>=` <a id="op-ge"></a>

Operation defined in WSVector.

- **Signature**: `(%, %) -> Boolean if % has ATFINAG and E has ORDSET`

#### `accumulate` <a id="accumulate"></a>

##### `accumulate` : `% -> %`

accumulate(agg) returns the partial sums of elements in agg.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `accumulate` : `% -> % if E has WSNUM`

Operation defined in WSVector.

#### `any?` <a id="any"></a>

##### `any?` : `((S -> Boolean), %) -> Boolean`

any?(p, u) tests if p(x) is true for any element x of u. Note: for collections, any?(p, u) = reduce(or, map(p, u), false, true). However, any?(p, u) returns as soon as it finds an element for which p gives true.

- **From**: `HomogeneousAggregate(S)`

##### `any?` : `((E -> Boolean), %) -> Boolean if % has ATFINAG`

Operation defined in WSVector.

#### `append` <a id="append"></a>

Where: S : Type append(l, elt) appends elt to the list l.

- **Signature**: `(%, E) -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `coerce` <a id="coerce"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L281)\]

##### `coerce` : `List(E) -> %`

Where: F : Field Expon : OrderedAbelianMonoidSup VarSet : OrderedSet DPoly : PolynomialCategory(F,Expon,VarSet) coerce(list) tries to coerce list to a WSAggregate.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `coerce` : `% -> S`

Where: Kernels : SetCategory R : PartialDifferentialRing(Kernels) var : Kernels coerce(a) transforms a into an element of S.

- **From**: `CoercibleTo(S)`

##### `coerce` : `% -> JLObject`

Where: R : JLObjectRing coerce(obj) coerces obj to JLObject. Convenience function.

- **From**: [`JLObjectType`](JLObjectType.md)

##### `coerce` : `% -> WSExpression`

Where: S : Type coerce(expr) returns the WSExpression representation of expr.

- **From**: [`WSObject`](WSObject.md)

##### `coerce` : `% -> WSMatrix(E)`

coerce(v) coerces inplace v to a WS matrix.

- **From**: [`WSVector(E)`](WSVector.md)

##### `coerce` : `% -> WSMatrix(E) if E has WSRING`

Operation defined in WSVector.

##### `coerce` : `% -> OutputForm`

Operation defined in WSVector.

#### `concat` <a id="concat"></a>

##### `concat` : `(%, %) -> %`

concat(u, v) returns an aggregate consisting of the elements of u followed by the elements of v. Note: if w = concat(u, v) then w.i = u.i for i in indices u and w.(j + maxIndex u) = v.j for j in indices v.

- **From**: `LinearAggregate(S)`

##### `concat` : `(%, S) -> %`

Where: S : Type concat(u, x) returns aggregate u with additional element x at the end. Note: for lists, concat(u, x) = concat(u, [x]).

- **From**: `LinearAggregate(S)`

##### `concat` : `(S, %) -> %`

Where: S : Type concat(x, u) returns aggregate u with additional element x at the front. Note: for lists: concat(x, u) = concat([x], u).

- **From**: `LinearAggregate(S)`

##### `concat` : `List(%) -> %`

Where: S : Type concat(u), where u is a list of aggregates [a, b, ..., c], returns a single aggregate consisting of the elements of a followed by those of b followed ... by the elements of c. Note: concat([a, b, ..., c]) = concat(a, concat([b, ..., c])).

- **From**: `LinearAggregate(S)`

##### `concat` : `(%, E) -> %`

Operation defined in WSVector.

##### `concat` : `(E, %) -> %`

Operation defined in WSVector.

#### `construct` <a id="construct"></a>

##### `construct` : `List(S) -> %`

Where: V : Join(SetCategory,Aggregate) C : Join(SetCategory,Aggregate) construct([x, y, ..., z]) returns the collection of elements x, y, ..., z ordered as given. Equivalently written as [x, y, ..., z]\$D, where D is the domain. D may be omitted for those of type List.

- **From**: `Collection(S)`

##### `construct` : `List(E) -> %`

Operation defined in WSVector.

#### `convert` <a id="convert"></a>

##### `convert` : `% -> S`

Where: R : Join(SemiRng,AbelianMonoid) convert(a) transforms a into an element of S.

- **From**: `ConvertibleTo(S)`

##### `convert` : `% -> InputForm if E has KONVERT(INFORM)`

Operation defined in WSVector.

##### `convert` : `% -> String`

Operation defined in WSVector.

#### `copy` <a id="copy"></a>

copy(u) returns a top-level (non-recursive) copy of u. Note: for collections, copy(u) = [x for x in u].

- **Signature**: `% -> %`
- **From**: `Aggregate`

#### `copyInto!` <a id="copyinto"></a>

##### `copyInto!` : `(%, %, Integer) -> %`

copyInto!(u, v, i) returns aggregate u containing a copy of v inserted at element i.

- **From**: `LinearAggregate(S)`

##### `copyInto!` : `(%, %, Integer) -> % if % has ATFINAG and % has ATSHMUT`

Operation defined in WSVector.

#### `count` <a id="count"></a>

##### `count` : `(S, %) -> NonNegativeInteger`

count(x, u) returns the number of occurrences of x in u. For collections, count(x, u) = reduce(+, [1 for y in u | x = y], 0).

- **From**: `HomogeneousAggregate(S)`

##### `count` : `((S -> Boolean), %) -> NonNegativeInteger`

Where: S : Type count(p, u) returns the number of elements x in u such that p(x) is true. For collections, count(p, u) = reduce(+, [1 for x in u | p(x)], 0).

- **From**: `HomogeneousAggregate(S)`

##### `count` : `((E -> Boolean), %) -> NonNegativeInteger if % has ATFINAG`

Operation defined in WSVector.

##### `count` : `(E, %) -> NonNegativeInteger if % has ATFINAG and E has BASTYPE`

Operation defined in WSVector.

#### `cross` <a id="cross"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L270)\]

cross(u, v) constructs the cross product of u and v. Error: if u and v are not of length 3.

- **Signature**: `(%, %) -> %`
- **From**: `VectorCategory(R)`

#### `delete` <a id="delete"></a>

##### `delete` : `(%, Integer) -> %`

delete(u, i) returns a copy of u with the ith element deleted. Note: delete(u, i) = concat(u(minIndex(u)..i - 1), u(i + 1..)).

- **From**: `LinearAggregate(S)`

##### `delete` : `(%, UniversalSegment(Integer)) -> %`

Where: S : Type delete(u, i..j) returns a copy of u with the ith through jth element deleted. Note: delete(u, i..j) = concat(u(minIndex(u)..i-1), u(j+1..)).

- **From**: `LinearAggregate(S)`

##### `delete` : `(%, WSList(WSInteger)) -> %`

Where: S : Type delete(l, inds) deletes element(s) of the list l at index(es) inds.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `differences` <a id="differences"></a>

##### `differences` : `% -> %`

differences(agg) returns the differences between adjacent elements in agg.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `differences` : `% -> % if E has WSNUM`

Operation defined in WSVector.

#### `dimensions` <a id="dimensions"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L530)\]

dimensions(agg) returns dimensions of agg.

- **Signature**: `% -> WSList(WSInteger)`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `dot` <a id="dot"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L266)\]

##### `dot` : `(%, %) -> E`

dot(v1, v2) is the dot product of v1 and v2.

- **From**: [`WSVector(E)`](WSVector.md)

##### `dot` : `(%, %) -> R`

Where: dim : NonNegativeInteger R : Type dot(x, y) computes the inner product of the two vectors x and y. Error: if x and y are not of the same length.

- **From**: `VectorCategory(R)`

#### `elt` <a id="elt"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L393)\]

##### `elt` : `(%, Integer) -> E`

Where: C : OrderedSet D : Ring elt(agg,i) returns the i-th element.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `elt` : `(%, D) -> I`

Where: VAR : OrderedSet F : Field elt(u, i) (also written: u.i) returns the element of u indexed by i. Error: if i is not an index of u.

- **From**: `Eltable(D,I)`

##### `elt` : `(%, Dom, Im) -> Im`

Where: D : Type I : Type elt(u, x, y) applies u to x if x is in the domain of u, and returns y otherwise.

- **From**: `EltableAggregate(Dom,Im)`

##### `elt` : `(%, Integer, E) -> E`

Operation defined in WSVector.

##### `elt` : `(%, UniversalSegment(Integer)) -> %`

Operation defined in WSVector.

#### `empty` <a id="empty"></a>

empty()\$D creates an aggregate of type D with 0 elements. Note: The \$D can be dropped if understood by context, u: D := empty().

- **Signature**: `() -> %`
- **From**: `Aggregate`

#### `empty?` <a id="empty"></a>

empty?(u) tests if u has 0 elements.

- **Signature**: `% -> Boolean`
- **From**: `Aggregate`

#### `entries` <a id="entries"></a>

##### `entries` : `% -> List(Entry)`

entries(u) returns a list of all the entries of aggregate u in no assumed order.

- **From**: `IndexedAggregate(Index,Entry)`

##### `entries` : `% -> List(E)`

Operation defined in WSVector.

#### `entry?` <a id="entry"></a>

##### `entry?` : `(Entry, %) -> Boolean`

entry?(x, u) tests if x equals u . i for some index i.

- **From**: `IndexedAggregate(Index,Entry)`

##### `entry?` : `(E, %) -> Boolean if % has ATFINAG and E has BASTYPE`

Operation defined in WSVector.

#### `eq?` <a id="eq"></a>

eq?(u, v) tests if u and v are same objects.

- **Signature**: `(%, %) -> Boolean`
- **From**: `Aggregate`

#### `eval` <a id="eval"></a>

##### `eval` : `(%, A, B) -> %`

Where: R : NMRing x : Symbol eval(f, x, v) replaces x by v in f.

- **From**: `InnerEvalable(A,B)`

##### `eval` : `(%, Equation(R)) -> %`

Where: K : KernelCategory(%) eval(f, x = v) replaces x by v in f.

- **From**: `Evalable(R)`

##### `eval` : `(%, List(A), List(B)) -> %`

Where: S : Type eval(f, [x1, ..., xn], [v1, ..., vn]) replaces xi by vi in f.

- **From**: `InnerEvalable(A,B)`

##### `eval` : `(%, List(Equation(R))) -> %`

Where: K : KernelCategory(%) eval(f, [x1 = v1, ..., xn = vn]) replaces xi by vi in f.

- **From**: `Evalable(R)`

##### `eval` : `(%, List(Equation(E))) -> % if E has EVALAB(E) and E has SETCAT`

Operation defined in WSVector.

##### `eval` : `(%, Equation(E)) -> % if E has EVALAB(E) and E has SETCAT`

Operation defined in WSVector.

##### `eval` : `(%, E, E) -> % if E has EVALAB(E) and E has SETCAT`

Operation defined in WSVector.

##### `eval` : `(%, List(E), List(E)) -> % if E has EVALAB(E) and E has SETCAT`

Operation defined in WSVector.

#### `every?` <a id="every"></a>

##### `every?` : `((S -> Boolean), %) -> Boolean`

every?(p, u) tests if p(x) is true for all elements x of u. Note: for collections, every?(p, u) = reduce(and, map(p, u), true, false). However, every?(p, u) returns as soon as it finds an element for which p gives false.

- **From**: `HomogeneousAggregate(S)`

##### `every?` : `((E -> Boolean), %) -> Boolean if % has ATFINAG`

Operation defined in WSVector.

#### `extract` <a id="extract"></a>

extract(agg, parts) extracts parts of agg.

- **Signature**: `(%, WSExpression) -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `fill!` <a id="fill"></a>

##### `fill!` : `(%, Entry) -> %`

fill!(u, x) replaces each entry in aggregate u by x. The modified u is returned as value.

- **From**: `IndexedAggregate(Index,Entry)`

##### `fill!` : `(%, E) -> % if % has ATSHMUT`

Operation defined in WSVector.

#### `find` <a id="find"></a>

##### `find` : `((S -> Boolean), %) -> Union(S,"failed")`

find(p, u) returns the first x in u such that p(x) is true, and "failed" otherwise.

- **From**: `Collection(S)`

##### `find` : `((E -> Boolean), %) -> Union(E,"failed")`

Operation defined in WSVector.

#### `first` <a id="first"></a>

##### `first` : `(%, NonNegativeInteger) -> %`

first(u, n) returns a copy of the first n elements of u. Error: if u has less than n elements.

- **From**: `LinearAggregate(S)`

##### `first` : `% -> E`

Where: A : SetCategory B : SetCategory first(agg) returns the first element of agg.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `first` : `% -> Entry`

Where: E : WSObject first(u) returns the first element x of u. Note: for collections, first([x, y, ..., z]) = x. Error: if u is empty.

- **From**: `IndexedAggregate(Index,Entry)`

#### `hash` <a id="hash"></a>

##### `hash` : `% -> SingleInteger`

hash(s) calculates a hash code for s.

- **From**: `Hashable`

##### `hash` : `% -> SingleInteger if % has ATFINAG and E has HASHABL`

Operation defined in WSVector.

#### `hashUpdate!` <a id="hashupdate"></a>

##### `hashUpdate!` : `(HashState, %) -> HashState`

hashUpdate!(hs, s) computes new HashState from old and s used for incremental computation of hash values. hashUpdate! might destructively work on its first argument.

- **From**: `Hashable`

##### `hashUpdate!` : `(HashState, %) -> HashState if % has ATFINAG and E has HASHABL`

Operation defined in WSVector.

#### `index?` <a id="index"></a>

##### `index?` : `(Index, %) -> Boolean`

index?(i, u) tests if i is an index of aggregate u.

- **From**: `IndexedAggregate(Index,Entry)`

##### `index?` : `(Integer, %) -> Boolean`

Operation defined in WSVector.

#### `indices` <a id="indices"></a>

##### `indices` : `% -> List(Index)`

indices(u) returns a list of indices of aggregate u in no particular order.

- **From**: `IndexedAggregate(Index,Entry)`

##### `indices` : `% -> List(Integer)`

Operation defined in WSVector.

#### `insert` <a id="insert"></a>

##### `insert` : `(%, %, Integer) -> %`

insert(v, u, i) returns a copy of u having v inserted beginning at the ith element. Note: insert(v, u, i) = concat(u(minIndex(u)..i-1), concat(v, u(i..))).

- **From**: `LinearAggregate(S)`

##### `insert` : `(%, E, WSInteger) -> %`

Where: S : Type insert(l, elt, ind) inserts elt to the list l at index ind.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `insert` : `(S, %, Integer) -> %`

Where: E : WSObject insert(x, u, i) returns a copy of u having x as its ith element. Note: insert(x, u, i) = concat(u(minIndex(u)..i-1), concat(x, u(i..))).

- **From**: `LinearAggregate(S)`

##### `insert` : `(E, %, Integer) -> %`

Operation defined in WSVector.

#### `intersection` <a id="intersection"></a>

intersection(agg1, agg2) is the intersection operator.

- **Signature**: `(%, %) -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `jWSAggregate` <a id="jwsaggregate"></a>

jWSAggregate(list) constructs agg to a WSAggregate.

- **Signature**: `List(E) -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `jWSInterpret` <a id="jwsinterpret"></a>

##### `jWSInterpret` : `String -> %`

jWSInterpret(form) interprets form.

- **From**: [`WSObject`](WSObject.md)

##### `jWSInterpret` : `(String, String) -> %`

jWSInterpret(Type|Form, Expr) interprets Expr to be of type Type or Form using the WS Language. For example:

```fricas
jWSInterpret("Number","3.2")@WSREAL
jWSInterpret("Real","3.2")@WSREAL
jWSInterpret("Location","Lille")$WSEXPR
See jWSExpression "$InterpreterTypes"
```

- **From**: [`WSObject`](WSObject.md)

##### `jWSInterpret` : `(String, String, String) -> %`

jWSInterpret(form1,form2,form3) interprets forms.

- **From**: [`WSObject`](WSObject.md)

#### `jWSVector` <a id="jwsvector"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L283)\]

##### `jWSVector` : `List(E) -> %`

jWSVector(list) constructs list as a WSVector.

- **From**: [`WSVector(E)`](WSVector.md)

##### `jWSVector` : `String -> %`

Where: E : WSObject jWSVector(str) constructs str as a WSVector. str must be in the WS language (list).

- **From**: [`WSVector(E)`](WSVector.md)

#### `jlAbout` <a id="jlabout"></a>

jlAbout(obj) displays Julia information about obj if you have About.jl installed in Julia.

- **Signature**: `% -> Void`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlApply` <a id="jlapply"></a>

##### `jlApply` : `(String, %) -> JLObject`

jlApply(func, obj) applies the function func with obj as parameter and returns the result as a FriCAS JLObject. For example, using JLMatrix(JLObjFloat64):

```fricas
M:=nrand(4,4);
jlApply("svd", M::JLMatrix(JLObjFloat64)).S
should be "equivalent" to svdvals(M).
```

- **From**: [`JLObjectType`](JLObjectType.md)

##### `jlApply` : `(String, %, %) -> JLObject`

jlApply(func, obj1, obj2) applies the function func with obj1 and obj2 as parameters and returns the result as a FriCAS JLObject. For example (equivalent to map(cos, v)):

```fricas
v:=urand01(5)$JLVector(JLFloat)
jlApply("map", "cos", coerce v)
```

- **From**: [`JLObjectType`](JLObjectType.md)

##### `jlApply` : `(String, %, %, %) -> JLObject`

jlApply(func, obj1, obj2, obj3) applies the function func with obj1, obj2 and obj3 as parameters and returns the result as a FriCAS JLObject.

- **From**: [`JLObjectType`](JLObjectType.md)

##### `jlApply` : `(String, %, %, %, %) -> JLObject`

jlApply(func, obj1, obj2, obj3, obj4) applies the function func with obj1, obj2, obj3 and obj4 as parameters and returns the result as a FriCAS JLObject.

- **From**: [`JLObjectType`](JLObjectType.md)

##### `jlApply` : `(String, %, %, %, %, %) -> JLObject`

jlApply(func, obj1, obj2, obj3, obj4, obj5) applies the function func with obj1, obj2, obj3, obj4 and obj5 as parameters and returns the result as a FriCAS JLObject.

- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlCopy` <a id="jlcopy"></a>

jlCopy(obj) returns a shallow copy of obj if it supports it the outer structure is copied but the internal structure is not.

- **Signature**: `% -> %`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlDeepCopy` <a id="jldeepcopy"></a>

jlDeepCopy(obj) returns a deep copy of obj if it supports it the outer and the inner structure are copied.

- **Signature**: `% -> %`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlDisplay` <a id="jldisplay"></a>

jlDisplay(v) pretty prints v (à la Julia).

- **Signature**: `% -> Void`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlDump` <a id="jldump"></a>

jlDump(obj) dumps (shows) the Julia object (internal structure with types).

- **Signature**: `% -> Void`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlEval` <a id="jleval"></a>

jlEval(expr) evaluates expr using the WS Transport Protocol.

- **Signature**: `% -> %`
- **From**: [`WSObject`](WSObject.md)

#### `jlFieldNames` <a id="jlfieldnames"></a>

jlFieldNames(obj) returns the field names of obj.

- **Signature**: `% -> JLObject`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlGetField` <a id="jlgetfield"></a>

jlGetField(obj, sym) returns the property/element sym of obj.

- **Signature**: `(%, JLSymbol) -> JLObject`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlGetJuliaIndex` <a id="jlgetjuliaindex"></a>

jlGetJuliaIndex(obj) returns the string that allows access to the Julia indexed dictionary index referencing the object obj. Convenience function for use in the interpreter (jlref). For example: jlGetJuliaIndex(df) => "getindex(refs,10)"

- **Signature**: `% -> String`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlGetProperty` <a id="jlgetproperty"></a>

jlGetProperty(obj, sym) returns the property/element sym of obj.

- **Signature**: `(%, JLSymbol) -> JLObject`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlHead` <a id="jlhead"></a>

jlHead(expr) returns the Head type of expr.

- **Signature**: `% -> WSSymbol`
- **From**: [`WSObject`](WSObject.md)

#### `jlId` <a id="jlid"></a>

jlId(obj) returns the Julia indexed dictionary index referencing the object obj.

- **Signature**: `% -> Integer`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlNames` <a id="jlnames"></a>

jlNames(obj) returns the names of obj depending of the type of obj.

- **Signature**: `% -> JLObject`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlObject` <a id="jlobject"></a>

jlObject() returns the internal Julia name of the Julia module used. For example:

```fricas
jlObject()$NMUnivariatePolynomial(NINT,'x)
```

- **Signature**: `() -> String`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlPrint` <a id="jlprint"></a>

jlPrint(v) prints v (à la Julia).

- **Signature**: `% -> Void`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlPropertyNames` <a id="jlpropertynames"></a>

jlPropertyNames(obj) returns the property/element names of obj.

- **Signature**: `% -> JLObject`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlRef` <a id="jlref"></a>

jlRef(obj) returns the internal Lisp representation of the Julia object obj.

- **Signature**: `% -> SExpression`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlSymbolic` <a id="jlsymbolic"></a>

jlSymbolic(expr) returns the symbolic 'FullForm'.

- **Signature**: `% -> String`
- **From**: [`WSObject`](WSObject.md)

#### `jlText` <a id="jltext"></a>

jlText(obj, mimest) returns the text representation of obj as a list of String lines with mime subtype mimest, for example "plain" for "text/plain" or "html" for "text/html" if is implemented at Julia level. Use internally the 'show' method. For example:

```fricas
df:=jdframe nrand(6,3)
jlText(df, "plain")
jlText(df, "html")
jlText(df, "csv")
jlText(df, "latex")
```

- **Signature**: `(%, String) -> List(String)`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlType` <a id="jltype"></a>

jlType(obj) returns the Julia type of obj.

- **Signature**: `% -> Symbol`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlWSApply` <a id="jlwsapply"></a>

##### `jlWSApply` : `(String, %) -> WSExpression`

jlWSApply(sym, x) creates an unevaluated Wolfram expression sym[x].

- **From**: [`WSObject`](WSObject.md)

##### `jlWSApply` : `(String, %, %) -> WSExpression`

jlWSApply(sym, x, y) creates an unevaluated Wolfram expression sym[x, y].

- **From**: [`WSObject`](WSObject.md)

##### `jlWSApply` : `(String, %, %, %) -> WSExpression`

jlWSApply(sym, x, y, z) creates an unevaluated Wolfram expression sym[x, y, z].

- **From**: [`WSObject`](WSObject.md)

##### `jlWSApply` : `(String, %, %, %, %) -> WSExpression`

jlWSApply(sym, a, b, c, d) creates an unevaluated Wolfram expression on 4 arguments.

- **From**: [`WSObject`](WSObject.md)

##### `jlWSApply` : `(String, %, %, %, %, %) -> WSExpression`

jlWSApply(sym, a, b, c, d, e) creates an unevaluated Wolfram expression on 5 arguments.

- **From**: [`WSObject`](WSObject.md)

##### `jlWSApply` : `(String, List(%)) -> WSExpression`

jlWSApply(sym, list) creates an unevaluated Wolfram expression sym[list...].

- **From**: [`WSObject`](WSObject.md)

#### `jlWSEval` <a id="jlwseval"></a>

##### `jlWSEval` : `(String, %) -> WSExpression`

Where: R : WSNumber jlWSEval(func, x) evaluates the Wolfram function func on x.

- **From**: [`WSObject`](WSObject.md)

##### `jlWSEval` : `(String, %, %) -> WSExpression`

jlWSEval(func, x, y) evaluates the Wolfram function func on x and y.

- **From**: [`WSObject`](WSObject.md)

##### `jlWSEval` : `(String, %, %, %) -> WSExpression`

jlWSEval(func, x, y, z) evaluates the Wolfram function func on x, y, and z.

- **From**: [`WSObject`](WSObject.md)

##### `jlWSEval` : `(String, %, %, %, %) -> WSExpression`

jlWSEval(func, a, b, c, d) evaluates the Wolfram function func on 4 arguments.

- **From**: [`WSObject`](WSObject.md)

##### `jlWSEval` : `(String, %, %, %, %, %) -> WSExpression`

jlWSEval(func, a, b, c, d, e) evaluates the Wolfram function func on 5 arguments.

- **From**: [`WSObject`](WSObject.md)

##### `jlWSEval` : `(String, List(%)) -> WSExpression`

jlWSEval(func, list) evaluates the Wolfram function func on a list of arguments.

- **From**: [`WSObject`](WSObject.md)

#### `jlimref` <a id="jlimref"></a>

jlimref(str) evaluates the Julia command str and returns the corresponding FriCAS Julia immutable object.

- **Signature**: `String -> %`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `jlref` <a id="jlref"></a>

jlref(str) evaluates the Julia command str and returns the corresponding FriCAS Julia mutable object.

- **Signature**: `String -> %`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `join` <a id="join"></a>

Where: C : OrderedSet D : Ring join(agg1, agg2) joins the two aggregates agg1 and agg2.

- **Signature**: `(%, %) -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `last` <a id="last"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L539)\]

Where: S : Type last(agg) returns the last element of agg.

- **Signature**: `% -> E`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `latex` <a id="latex"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L518)\]

latex(s) returns a LaTeX-printable output representation of s.

- **Signature**: `% -> String`
- **From**: `SetCategory`

#### `leftTrim` <a id="lefttrim"></a>

##### `leftTrim` : `(%, S) -> %`

leftTrim(u, x) returns a copy of u with all leading x deleted. For example, leftTrim(" abc ", char " ") returns "abc ".

- **From**: `LinearAggregate(S)`

##### `leftTrim` : `(%, E) -> % if % has ATFINAG and E has BASTYPE`

Operation defined in WSVector.

#### `length` <a id="length"></a>

##### `length` : `% -> R`

Where: R : Ring UP : UnivariatePolynomialCategory(R) F : Join(FloatingPointSystem,RetractableTo(R),Field,TranscendentalFunctionCategory,ElementaryFunctionCategory) length(v) computes the sqrt(dot(v, v)), the euclidean length

- **From**: `VectorCategory(R)`

##### `length` : `% -> WSInteger`

Where: VarSet : OrderedSet length(agg) returns the length of agg. 0 if it is a scalar.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `length` : `% -> E if E has RADCAT and E has RING`

Operation defined in WSVector.

#### `less?` <a id="less"></a>

less?(u, n) tests if u has less than n elements.

- **Signature**: `(%, NonNegativeInteger) -> Boolean`
- **From**: `Aggregate`

#### `map` <a id="map"></a>

##### `map` : `((S -> S), %) -> %`

Where: S : Type map(f, u) returns a copy of u with each element x replaced by f(x). For collections, map(f, u) = [f(x) for x in u].

- **From**: `HomogeneousAggregate(S)`

##### `map` : `(((S, S) -> S), %, %) -> %`

Where: S : Type map(f, u, v) returns a new aggregate w with elements z = f(x, y) for corresponding elements x and y from u and v. Note: w.i = f(u.i, v.i).

- **From**: `LinearAggregate(S)`

##### `map` : `((E -> E), %) -> %`

Operation defined in WSVector.

##### `map` : `(((E, E) -> E), %, %) -> %`

Operation defined in WSVector.

#### `map!` <a id="map"></a>

##### `map!` : `((S -> S), %) -> %`

Where: R : Type Row : IndexedAggregate(Integer,R) Col : IndexedAggregate(Integer,R) map!(f, u) destructively replaces each element x of u by f(x).

- **From**: `HomogeneousAggregate(S)`

##### `map!` : `((E -> E), %) -> % if % has ATSHMUT`

Operation defined in WSVector.

#### `max` <a id="max"></a>

##### `max` : `(%, %) -> %`

max(x,y) returns the maximum of x and y relative to "<".

- **From**: `OrderedSet`

##### `max` : `% -> S`

max(u) returns maximal element of u. Error if u is empty.

- **From**: `HomogeneousAggregate(S)`

##### `max` : `(((S, S) -> Boolean), %) -> S`

Where: S : OrderedSet max(p, u) returns maximal element of u with respect to total ordering predicate p. Error if u is empty.

- **From**: `HomogeneousAggregate(S)`

##### `max` : `(((E, E) -> Boolean), %) -> E if % has ATFINAG`

Operation defined in WSVector.

##### `max` : `% -> E if % has ATFINAG and E has ORDSET`

Operation defined in WSVector.

##### `max` : `(%, %) -> % if % has ATFINAG and E has ORDSET`

Operation defined in WSVector.

#### `maxIndex` <a id="maxindex"></a>

##### `maxIndex` : `% -> Index`

maxIndex(u) returns the maximum index i of aggregate u. Note: in general, maxIndex(u) = reduce(max, indices u); for List, maxIndex(u) = #u.

- **From**: `IndexedAggregate(Index,Entry)`

##### `maxIndex` : `% -> Integer if Integer has ORDSET`

Operation defined in WSVector.

#### `member?` <a id="member"></a>

##### `member?` : `(S, %) -> Boolean`

member?(x, u) tests if x is a member of u. For collections, member?(x, u) = reduce(or, [x=y for y in u], false). However, member?(x, u) returns as soon as it finds a member.

- **From**: `HomogeneousAggregate(S)`

##### `member?` : `(E, %) -> Boolean if % has ATFINAG and E has BASTYPE`

Operation defined in WSVector.

#### `members` <a id="members"></a>

##### `members` : `% -> List(S)`

Where: P : Join(PartialOrder,SetCategory) R : Field members(u) returns a list of the consecutive elements of u. For multisets members gives result with no repetition. See also parts.

- **From**: `HomogeneousAggregate(S)`

##### `members` : `% -> List(E) if % has ATFINAG`

Operation defined in WSVector.

#### `merge` <a id="merge"></a>

##### `merge` : `(%, %) -> %`

Where: VS : AbelianGroup merge(u, v) merges u and v in ascending order. Note: merge(u, v) = merge(<=, u, v).

- **From**: `LinearAggregate(S)`

##### `merge` : `(((S, S) -> Boolean), %, %) -> %`

Where: R : Ring merge(p, a, b) returns an aggregate c which merges a and b. The result is produced by examining each element x of a and y of b successively. If p(x, y) is true, then x is inserted into the result; otherwise y is inserted. If x is chosen, the next element of a is examined, and so on. When all the elements of one aggregate are examined, the remaining elements of the other are appended. For example, merge(<, [1, 3], [2, 7, 5]) returns [1, 2, 3, 7, 5].

- **From**: `LinearAggregate(S)`

##### `merge` : `(((E, E) -> Boolean), %, %) -> % if % has ATFINAG`

Operation defined in WSVector.

##### `merge` : `(%, %) -> % if % has ATFINAG and E has ORDSET`

Operation defined in WSVector.

#### `merge_unique` <a id="merge_unique"></a>

##### `merge_unique` : `(((S, S) -> Boolean), %, %) -> %`

merge_unique(p, a, b) returns an aggregate c which merges a and b uniquely. p is a binary predicate and aggregates a and b are assumed to be ordered under p and without duplicates. The result aggregate c is also ordered under p, and contains all elements from a and b, also without duplicates. For example, merge_unique(<, [1, 3, 5], [3, 5, 6]) returns [1, 3, 5, 6].

- **From**: `LinearAggregate(S)`

##### `merge_unique` : `(((E, E) -> Boolean), %, %) -> % if % has ATFINAG and E has BASTYPE`

Operation defined in WSVector.

#### `min` <a id="min"></a>

##### `min` : `(%, %) -> %`

min(x,y) returns the minimum of x and y relative to "<".

- **From**: `OrderedSet`

##### `min` : `% -> S`

min(u) returns minimal element of u. Error if u is empty.

- **From**: `HomogeneousAggregate(S)`

##### `min` : `% -> E if % has ATFINAG and E has ORDSET`

Operation defined in WSVector.

##### `min` : `(%, %) -> % if % has ATFINAG and E has ORDSET`

Operation defined in WSVector.

#### `minIndex` <a id="minindex"></a>

##### `minIndex` : `% -> Index`

minIndex(u) returns the minimum index i of aggregate u. Note: in general, minIndex(a) = reduce(min, indices a); for List, minIndex(a) = 1.

- **From**: `IndexedAggregate(Index,Entry)`

##### `minIndex` : `% -> Integer if Integer has ORDSET`

Operation defined in WSVector.

#### `missing?` <a id="missing"></a>

missing?(obj) checks whether or not obj is missing.

- **Signature**: `% -> Boolean`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `more?` <a id="more"></a>

more?(u, n) tests if u has more than n elements.

- **Signature**: `(%, NonNegativeInteger) -> Boolean`
- **From**: `Aggregate`

#### `mutable?` <a id="mutable"></a>

Where: VAR : OrderedSet F : Field mutable?(obj) checks whether or not obj is mutable.

- **Signature**: `% -> Boolean`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `negative?` <a id="negative"></a>

##### `negative?` : `% -> Boolean`

Where: R : OrderedAbelianSemiGroup negative?(x) tests whether x is strictly less than 0.

- **From**: `OrderedSet`

##### `negative?` : `% -> Boolean if % has SETCATZ and % has ATFINAG and E has ORDSET`

Operation defined in WSVector.

#### `new` <a id="new"></a>

##### `new` : `(NonNegativeInteger, S) -> %`

Where: C : OrderedSet D : Ring new(n, x) returns a new aggregate of size n all of whose entries are x.

- **From**: `LinearAggregate(S)`

##### `new` : `(NonNegativeInteger, E) -> %`

Operation defined in WSVector.

#### `norm` <a id="norm"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L268)\]

Where: E : WSRing norm(v) computes the norm of the vector v.

- **Signature**: `% -> E`
- **From**: [`WSVector(E)`](WSVector.md)

#### `nothing?` <a id="nothing"></a>

nothing?(obj) checks whether or not obj is nothing.

- **Signature**: `% -> Boolean`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `numeric` <a id="numeric"></a>

##### `numeric` : `% -> WSExpression`

Where: S : ConvertibleTo(Float) numeric(expr) returns numerical expr if possible.

- **From**: [`WSObject`](WSObject.md)

##### `numeric` : `(%, PositiveInteger) -> WSExpression`

numeric(expr, prec) returns the numerical expr with prec digits of precision if possible.

- **From**: [`WSObject`](WSObject.md)

#### `numeric?` <a id="numeric"></a>

numeric?(x) checks whether or not x is or would yield a number.

- **Signature**: `% -> Boolean`
- **From**: [`WSObject`](WSObject.md)

#### `outerProduct` <a id="outerproduct"></a>

##### `outerProduct` : `(%, %) -> Matrix(R)`

outerProduct(u, v) constructs the matrix whose (i, j)'th element is u(i)*v(j).

- **From**: `VectorCategory(R)`

##### `outerProduct` : `(%, %) -> Matrix(E) if E has RING`

Operation defined in WSVector.

#### `part` <a id="part"></a>

part(agg,i) returns the i-th element.

- **Signature**: `(%, WSInteger) -> E`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `parts` <a id="parts"></a>

##### `parts` : `% -> List(S)`

Where: R : Type Row : IndexedAggregate(Integer,R) Col : IndexedAggregate(Integer,R) parts(u) returns a list of the consecutive elements of u. For finite collections, construct(parts(u)) = u.

- **From**: `HomogeneousAggregate(S)`

##### `parts` : `% -> List(E) if % has ATFINAG`

Operation defined in WSVector.

#### `position` <a id="position"></a>

##### `position` : `(S, %) -> Integer`

position(x, a) returns the index i of the first occurrence of x in a, and minIndex(a) - 1 if there is no such x.

- **From**: `LinearAggregate(S)`

##### `position` : `(S, %, Integer) -> Integer`

Where: S : Type position(x, a, n) returns the index i of the first occurrence of x in a where i >= n, and minIndex(a) - 1 if no such x is found.

- **From**: `LinearAggregate(S)`

##### `position` : `((S -> Boolean), %) -> Integer`

position(p, a) returns the index i of the first x in a such that p(x) is true, and minIndex(a) - 1 if there is no such x.

- **From**: `LinearAggregate(S)`

##### `position` : `((E -> Boolean), %) -> Integer if % has ATFINAG`

Operation defined in WSVector.

##### `position` : `(E, %) -> Integer if % has ATFINAG and E has BASTYPE`

Operation defined in WSVector.

##### `position` : `(E, %, Integer) -> Integer if % has ATFINAG and E has BASTYPE`

Operation defined in WSVector.

#### `positive?` <a id="positive"></a>

##### `positive?` : `% -> Boolean`

Where: R : OrderedAbelianSemiGroup positive?(x) tests whether x is strictly greater than 0.

- **From**: `OrderedSet`

##### `positive?` : `% -> Boolean if % has SETCATZ and % has ATFINAG and E has ORDSET`

Operation defined in WSVector.

#### `prepend` <a id="prepend"></a>

prepend(l, elt) prepends elt to the list l.

- **Signature**: `(%, E) -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `qelt` <a id="qelt"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L395)\]

##### `qelt` : `(%, Integer) -> E`

qelt(agg,i) returns the i-th element. No checks are done at the FriCAS level.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `qelt` : `(%, Dom) -> Im`

Where: E : WSRing qelt(u, x) applies u to x without checking whether x is in the domain of u. If x is not in the domain of u a memory-access violation may occur. If a check on whether x is in the domain of u is required, use the function elt.

- **From**: `EltableAggregate(Dom,Im)`

#### `qsetelt` <a id="qsetelt"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L401)\]

qsetelt(l,i,elem) returns a copy of l with i-th element replaced by the element elem. No checks are done at the FriCAS level.

- **Signature**: `(%, Integer, E) -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `qsetelt!` <a id="qsetelt"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L404)\]

##### `qsetelt!` : `(%, Integer, E) -> %`

qsetelt!(l,i,elem) returns l with i-th element replaced by elem. No checks are done at the FriCAS level.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `qsetelt!` : `(%, Dom, Im) -> Im`

Where: E : WSRing qsetelt!(u, x, y) sets the image of x to be y under u, without checking that x is in the domain of u. If such a check is required use the function setelt!.

- **From**: `EltableAggregate(Dom,Im)`

##### `qsetelt!` : `(%, Integer, E) -> E if % has ATSHMUT`

Operation defined in WSVector.

#### `reduce` <a id="reduce"></a>

##### `reduce` : `(((S, S) -> S), %) -> S`

Where: m : NonNegativeInteger n : NonNegativeInteger R1 : Join(SemiRng,AbelianMonoid) Row1 : DirectProductCategory(n,R1) Col1 : DirectProductCategory(m,R1) M1 : RectangularMatrixCategory(m,n,R1,Row1,Col1) R2 : Join(SemiRng,AbelianMonoid) Row2 : DirectProductCategory(n,R2) Col2 : DirectProductCategory(m,R2) M2 : RectangularMatrixCategory(m,n,R2,Row2,Col2) reduce(f, u) reduces the binary operation f across u. For example, if u is [x, y, ..., z] then reduce(f, u) returns f(..f(f(x, y), ...), z). Note: if u has one element x, reduce(f, u) returns x. Error: if u is empty.

- **From**: `Collection(S)`

##### `reduce` : `(((S, S) -> S), %, S) -> S`

Where: S : Type reduce(f, u, x) reduces the binary operation f across u, where x is the identity operation of f. Same as reduce(f, u) if u has 2 or more elements. Returns f(y, x) if u has one element y. Returns x if u is empty. For example, reduce(+, u, 0) returns the sum of the elements of u.

- **From**: `Collection(S)`

##### `reduce` : `(((S, S) -> S), %, S, S) -> S`

Where: S : Type reduce(f, u, x, z) reduces the binary operation f across u, stopping when an "absorbing element" z is encountered. As for reduce(f, u, x), x is the identity element of f. Same as reduce(f, u, x) when u contains no element z. Thus the third argument x is returned when u is empty.

- **From**: `Collection(S)`

##### `reduce` : `(((E, E) -> E), %, E, E) -> E if % has ATFINAG and E has BASTYPE`

Operation defined in WSVector.

##### `reduce` : `(((E, E) -> E), %, E) -> E if % has ATFINAG`

Operation defined in WSVector.

##### `reduce` : `(((E, E) -> E), %) -> E if % has ATFINAG`

Operation defined in WSVector.

#### `remove` <a id="remove"></a>

##### `remove` : `(S, %) -> %`

remove(x, u) returns a copy of u with all elements equal to x removed. Note: remove(x, u) = [y for y in u | y ~= x].

- **From**: `Collection(S)`

##### `remove` : `((S -> Boolean), %) -> %`

Where: S : SetCategory remove(p, u) returns a copy of u removing all elements x such that p(x) is true. Note: remove(p, u) = [x for x in u | not p(x)].

- **From**: `Collection(S)`

##### `remove` : `(E, %) -> % if % has ATFINAG and E has BASTYPE`

Operation defined in WSVector.

##### `remove` : `((E -> Boolean), %) -> % if % has ATFINAG`

Operation defined in WSVector.

#### `removeDuplicates` <a id="removeduplicates"></a>

removeDuplicates(u) returns a copy of u with all duplicates removed.

- **Signature**: `% -> %`
- **From**: `Collection(S)`

#### `replacePart` <a id="replacepart"></a>

replacePart(expr, part) replaces expr using rule(s) expressing position(s).

- **Signature**: `(%, %) -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `rest` <a id="rest"></a>

Where: S : Type rest(agg) returns agg without the first element.

- **Signature**: `% -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `reverse` <a id="reverse"></a>

##### `reverse` : `% -> %`

Where: n : PositiveInteger K : Field bLin : SquareMatrix(n,K) reverse(a) returns a copy of a with elements in reverse order.

- **From**: `LinearAggregate(S)`

##### `reverse` : `(%, WSInteger) -> %`

Where: R : NMRing x : Symbol reverse(agg, lev) reverses the elements of agg at level lev.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `reverse` : `(%, WSList(WSInteger)) -> %`

Where: E : WSObject reverse(agg, levels) reverses the elements of agg using levels.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `reverse!` <a id="reverse"></a>

##### `reverse!` : `% -> %`

Where: S : Type reverse!(u) returns u with its elements in reverse order.

- **From**: `LinearAggregate(S)`

##### `reverse!` : `% -> % if % has ATFINAG and % has ATSHMUT`

Operation defined in WSVector.

#### `riffle` <a id="riffle"></a>

##### `riffle` : `(%, %) -> %`

riffle(agg, elts) riffles (interleaves) element(s) elts inserts them.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `riffle` : `(%, %, %) -> %`

Where: E : WSObject riffle(agg, elts, inds) riffles (interleaves) element(s) elts inserts them. If inds is min, max, n inserts at position min, min+n, min+2n..max.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `rightTrim` <a id="righttrim"></a>

##### `rightTrim` : `(%, S) -> %`

rightTrim(u, x) returns a copy of u with all trailing occurrences of x deleted. For example, rightTrim(" abc ", char " ") returns " abc".

- **From**: `LinearAggregate(S)`

##### `rightTrim` : `(%, E) -> % if % has ATFINAG and E has BASTYPE`

Operation defined in WSVector.

#### `sample` <a id="sample"></a>

sample yields a value of type %

- **Signature**: `() -> %`
- **From**: `Aggregate`

#### `select` <a id="select"></a>

##### `select` : `((S -> Boolean), %) -> %`

select(p, u) returns a copy of u containing only those elements such p(x) is true. Note: select(p, u) = [x for x in u | p(x)].

- **From**: `Collection(S)`

##### `select` : `((E -> Boolean), %) -> % if % has ATFINAG`

Operation defined in WSVector.

#### `setIntersection` <a id="setintersection"></a>

Where: S : Type setIntersection(agg1, agg2) is the intersection set operator.

- **Signature**: `(%, %) -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `setelt` <a id="setelt"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L398)\]

setelt(l,i,elem) returns a copy of l with i-th element replaced by the element elem.

- **Signature**: `(%, Integer, E) -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `setelt!` <a id="setelt"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L578)\]

##### `setelt!` : `(%, Integer, E) -> %`

setelt!(l,i,elem) returns l with i-th element replaced by elem.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `setelt!` : `(%, Dom, Im) -> Im`

Where: VAR : OrderedSet F : Field setelt!(u, x, y) sets the image of x to be y under u, if x is in the domain of u. Error: if x is not in the domain of u.

- **From**: `EltableAggregate(Dom,Im)`

##### `setelt!` : `(%, UniversalSegment(Integer), S) -> S`

Where: S : Type setelt!(u, i..j, x) (also written: u(i..j) := x) destructively replaces each element in the segment u(i..j) by x. The value x is returned. Note: u is destructively changed so that u.k := x for k in i..j; its length remains unchanged.

- **From**: `LinearAggregate(S)`

##### `setelt!` : `(%, Integer, E) -> E if % has ATSHMUT`

Operation defined in WSVector.

##### `setelt!` : `(%, UniversalSegment(Integer), E) -> E if % has ATSHMUT`

Operation defined in WSVector.

#### `sign` <a id="sign"></a>

##### `sign` : `% -> Integer`

Where: R : WSNumber sign(x) is 1 if x is positive, -1 if x is negative, 0 if x equals 0.

- **From**: `OrderedSet`

##### `sign` : `% -> Integer if % has SETCATZ and % has ATFINAG and E has ORDSET`

Operation defined in WSVector.

#### `size?` <a id="size"></a>

size?(u, n) tests if u has exactly n elements.

- **Signature**: `(%, NonNegativeInteger) -> Boolean`
- **From**: `Aggregate`

#### `smaller?` <a id="smaller"></a>

##### `smaller?` : `(%, %) -> Boolean`

smaller?(x, y) is a strict ordering on depending on representatives of elements of the set. If % has Comparable then smaller? gives mathematical linear order.

- **From**: `ComparableRepresentation`

##### `smaller?` : `(%, %) -> Boolean if % has ATFINAG and E has COMPAR or % has ATFINAG and E has ORDSET`

Operation defined in WSVector.

#### `sort` <a id="sort"></a>

##### `sort` : `% -> %`

Where: VS : AbelianGroup sort(u) returns a copy of u with elements in ascending order. Note: sort(u) = sort(<, u).

- **From**: `LinearAggregate(S)`

##### `sort` : `(((S, S) -> Boolean), %) -> %`

Where: E : WSObject sort(p, a) returns a copy of a sorted using total ordering predicate p.

- **From**: `LinearAggregate(S)`

##### `sort` : `(((E, E) -> Boolean), %) -> % if % has ATFINAG`

Operation defined in WSVector.

#### `sort!` <a id="sort"></a>

##### `sort!` : `% -> %`

sort!(u) returns u with its elements in ascending order.

- **From**: `LinearAggregate(S)`

##### `sort!` : `(((S, S) -> Boolean), %) -> %`

Where: S : Type sort!(p, u) returns u with its elements ordered by p.

- **From**: `LinearAggregate(S)`

##### `sort!` : `(((E, E) -> Boolean), %) -> % if % has ATFINAG and % has ATSHMUT`

Operation defined in WSVector.

##### `sort!` : `% -> % if % has ATFINAG and % has ATSHMUT and E has ORDSET`

Operation defined in WSVector.

#### `sorted?` <a id="sorted"></a>

##### `sorted?` : `% -> Boolean`

sorted?(u) tests if the elements of u are in ascending order.

- **From**: `LinearAggregate(S)`

##### `sorted?` : `(((S, S) -> Boolean), %) -> Boolean`

Where: E : WSObject sorted?(p, a) tests if a is sorted according to predicate p.

- **From**: `LinearAggregate(S)`

##### `sorted?` : `(((E, E) -> Boolean), %) -> Boolean if % has ATFINAG`

Operation defined in WSVector.

#### `string` <a id="string"></a>

Where: Str : SetCategory Sym : SetCategory Int : SetCategory Flt : SetCategory string(jt) returns the string representation of jt.

- **Signature**: `% -> String`
- **From**: [`JLType`](JLType.md)

#### `swap!` <a id="swap"></a>

##### `swap!` : `(%, Index, Index) -> Void`

swap!(u, i, j) interchanges elements i and j of aggregate u. No meaningful value is returned.

- **From**: `IndexedAggregate(Index,Entry)`

##### `swap!` : `(%, Integer, Integer) -> Void if % has ATSHMUT`

Operation defined in WSVector.

#### `take` <a id="take"></a>

##### `take` : `(%, Integer) -> %`

take(l,i) returns the first i elements.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `take` : `(%, WSList(WSInteger)) -> %`

Where: E : WSObject take(l,i) returns the first i elements.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `toString` <a id="tostring"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L499)\]

toString(obj) returns the string representation of obj.

- **Signature**: `% -> String`
- **From**: [`WSObject`](WSObject.md)

#### `total` <a id="total"></a>

##### `total` : `% -> E`

total(agg) returns the sum of the elements in agg.

- **From**: [`WSAggregate(E)`](WSAggregate.md)

##### `total` : `% -> E if E has WSNUM`

Operation defined in WSVector.

#### `transpose` <a id="transpose"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L272)\]

Where: E : WSRing transpose(v) transposes v. For esoteric purpose, and if you know what you are doing. There is only one type of vector in the Wolfram language. Should not be used, and for normal purpose, does nothing.

- **Signature**: `% -> %`
- **From**: [`WSVector(E)`](WSVector.md)

#### `trim` <a id="trim"></a>

##### `trim` : `(%, S) -> %`

trim(u, x) returns a copy of u with all occurrences of x deleted from right and left ends. For example, trim(" abc ", char " ") returns "abc".

- **From**: `LinearAggregate(S)`

##### `trim` : `(%, E) -> % if % has ATFINAG and E has BASTYPE`

Operation defined in WSVector.

#### `union` <a id="union"></a>

Where: S : SetCategory union(agg1, agg2) is the union set operator. Elements are sorted on output.

- **Signature**: `(%, %) -> %`
- **From**: [`WSAggregate(E)`](WSAggregate.md)

#### `vector` <a id="vector"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jwsagg.spad#L276)\]

vector(list) returns list as a vector. Inplace coercion.

```fricas
vector(range(5)
```

- **Signature**: `WSList(E) -> %`
- **From**: [`WSVector(E)`](WSVector.md)

#### `zero` <a id="zero"></a>

##### `zero` : `NonNegativeInteger -> %`

zero(n) creates a zero vector of length n.

- **From**: `VectorCategory(R)`

##### `zero` : `NonNegativeInteger -> % if E has ABELMON`

Operation defined in WSVector.

#### `zero?` <a id="zero"></a>

##### `zero?` : `% -> Boolean`

zero?(x) returns true if x is a zero vector, false otherwise.

- **From**: `VectorCategory(R)`

##### `zero?` : `% -> Boolean if E has ABELMON`

Operation defined in WSVector.

#### `~=` <a id="op-neq"></a>

Operation defined in WSVector.

- **Signature**: `(%, %) -> Boolean`

---

[Back to Index](../index.md)
