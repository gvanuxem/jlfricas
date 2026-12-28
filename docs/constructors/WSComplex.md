# WSComplex

> **Kind**: Domain &nbsp;|&nbsp; \[[Source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1214)\] &nbsp;|&nbsp; **Group**: WS — MathLink

## Description

Julia WS complex numbers using the MathLink Julia package.

**WSComplex is a domain constructor.**  
**Abbreviation for WSComplex is WSCPLX**  
**164 names for 243 operations in this domain.**

## Signatures

```fricas
 0 : () -> %    1 : () -> %
 ?*? : (%, %) -> %    ?*? : (%, Fraction(Integer)) -> %
 ?*? : (%, WSReal) -> %    ?*? : (Fraction(Integer), %) -> %
 ?*? : (Integer, %) -> %    ?*? : (NonNegativeInteger, %) -> %
 ?*? : (PositiveInteger, %) -> %    ?*? : (WSInteger, %) -> %
 ?*? : (WSReal, %) -> %    ?*? : (NMInteger, %) -> JLObject
 ?+? : (%, %) -> %    -? : % -> %
 ?-? : (%, %) -> %    ?/? : (%, %) -> %
 ?=? : (%, %) -> Boolean    Chi : % -> %
 Ci : % -> %    D : % -> %
 D : (%, (WSReal -> WSReal)) -> %    D : (%, (WSReal -> WSReal), NonNegativeInteger) -> %
 D : (%, NonNegativeInteger) -> %    Ei : % -> %
 Shi : % -> %    Si : % -> %
 ?^? : (%, %) -> %    ?^? : (%, Fraction(Integer)) -> %
 ?^? : (%, Integer) -> %    ?^? : (%, NonNegativeInteger) -> %
 ?^? : (%, PositiveInteger) -> %    abs : % -> WSReal
 acos : % -> %    acosh : % -> %
 acot : % -> %    acoth : % -> %
 acsc : % -> %    acsch : % -> %
 annihilate? : (%, %) -> Boolean    antiCommutator : (%, %) -> %
 argument : % -> WSReal    asec : % -> %
 asech : % -> %    asin : % -> %
 asinh : % -> %    associates? : (%, %) -> Boolean
 associator : (%, %, %) -> %    atan : % -> %
 atan : (%, %) -> %    atanh : % -> %
 basis : () -> Vector(%)    characteristic : () -> NonNegativeInteger
 characteristicPolynomial : % -> SparseUnivariatePolynomial(WSReal)    coerce : % -> %
 coerce : Complex(Integer) -> %    coerce : Fraction(Integer) -> %
 coerce : Integer -> %    coerce : WSInteger -> %
 coerce : WSReal -> %    coerce : % -> Complex(DoubleFloat)
 coerce : % -> Complex(JLFloat64)    coerce : % -> JLObject
 coerce : % -> OutputForm    coerce : % -> WSExpression
 commutator : (%, %) -> %    complex : (WSReal, WSReal) -> %
 conjugate : % -> %    convert : SparseUnivariatePolynomial(WSReal) -> %
 convert : Vector(WSReal) -> %    convert : % -> Complex(DoubleFloat)
 convert : % -> Complex(Float)    convert : % -> Pattern(Float)
 convert : % -> SparseUnivariatePolynomial(WSReal)    convert : % -> String
 convert : % -> Vector(WSReal)    coordinates : Vector(%) -> Matrix(WSReal)
 coordinates : (Vector(%), Vector(%)) -> Matrix(WSReal)    coordinates : % -> Vector(WSReal)
 coordinates : (%, Vector(%)) -> Vector(WSReal)    cos : % -> %
 cosh : % -> %    cot : % -> %
 coth : % -> %    csc : % -> %
 csch : % -> %    definingPolynomial : () -> SparseUnivariatePolynomial(WSReal)
 derivationCoordinates : (Vector(%), (WSReal -> WSReal)) -> Matrix(WSReal)    differentiate : % -> %
 differentiate : (%, (WSReal -> WSReal)) -> %    differentiate : (%, (WSReal -> WSReal), NonNegativeInteger) -> %
 differentiate : (%, NonNegativeInteger) -> %    dilog : % -> %
 discriminant : () -> WSReal    discriminant : Vector(%) -> WSReal
 divide : (%, %) -> Record(quotient: %,remainder: %)    erf : % -> %
 erf : (%, %) -> %    erfc : % -> %
 erfi : % -> %    euclideanSize : % -> NonNegativeInteger
 exp : () -> %    exp : % -> %
 expressIdealMember : (List(%), %) -> Union(List(%),"failed")    ?exquo? : (%, %) -> Union(%,"failed")
 ?exquo? : (%, WSReal) -> Union(%,"failed")    extendedEuclidean : (%, %) -> Record(coef1: %,coef2: %,generator: %)
 extendedEuclidean : (%, %, %) -> Union(Record(coef1: %,coef2: %),"failed")    factor : % -> Factored(%)
 fresnelC : % -> %    fresnelS : % -> %
 gcd : (%, %) -> %    gcd : List(%) -> %
 gcdPolynomial : (SparseUnivariatePolynomial(%), SparseUnivariatePolynomial(%)) -> SparseUnivariatePolynomial(%)    generator : () -> %
 imag : % -> WSReal    imaginary : () -> %
 integral : (%, SegmentBinding(%)) -> %    integral : (%, Symbol) -> %
 inv : % -> %    jWSComplex : WSReal -> %
 jWSComplex : (WSReal, WSReal) -> %    jWSInterpret : String -> %
 jWSInterpret : (String, String) -> %    jWSInterpret : (String, String, String) -> %
 jlAbout : % -> Void    jlApply : (String, %) -> JLObject
 jlApply : (String, %, %) -> JLObject    jlApply : (String, %, %, %) -> JLObject
 jlApply : (String, %, %, %, %) -> JLObject    jlApply : (String, %, %, %, %, %) -> JLObject
 jlApprox? : (%, %) -> Boolean    jlCopy : % -> %
 jlDeepCopy : % -> %    jlDisplay : % -> Void
 jlDump : % -> Void    jlEval : % -> %
 jlFieldNames : % -> JLObject    jlGetField : (%, JLSymbol) -> JLObject
 jlGetJuliaIndex : % -> String    jlGetProperty : (%, JLSymbol) -> JLObject
 jlHead : % -> WSSymbol    jlId : % -> Integer
 jlNames : % -> JLObject    jlObject : () -> String
 jlPrint : % -> Void    jlPropertyNames : % -> JLObject
 jlRef : % -> SExpression    jlSymbolic : % -> String
 jlText : (%, String) -> List(String)    jlType : % -> Symbol
 jlWSApply : (String, %) -> WSExpression    jlWSApply : (String, %, %) -> WSExpression
 jlWSApply : (String, %, %, %) -> WSExpression    jlWSApply : (String, %, %, %, %) -> WSExpression
 jlWSApply : (String, %, %, %, %, %) -> WSExpression    jlWSApply : (String, List(%)) -> WSExpression
 jlWSEval : (String, %) -> WSExpression    jlWSEval : (String, %, %) -> WSExpression
 jlWSEval : (String, %, %, %) -> WSExpression    jlWSEval : (String, %, %, %, %) -> WSExpression
 jlWSEval : (String, %, %, %, %, %) -> WSExpression    jlWSEval : (String, List(%)) -> WSExpression
 jlimref : String -> %    jlref : String -> %
 latex : % -> String    lcm : (%, %) -> %
 lcm : List(%) -> %    lcmCoef : (%, %) -> Record(llcm_res: %,coeff1: %,coeff2: %)
 leftPower : (%, NonNegativeInteger) -> %    leftPower : (%, PositiveInteger) -> %
 leftRecip : % -> Union(%,"failed")    li : % -> %
 lift : % -> SparseUnivariatePolynomial(WSReal)    log : % -> %
 log10 : % -> %    log2 : % -> %
 map : ((WSReal -> WSReal), %) -> %    minimalPolynomial : % -> SparseUnivariatePolynomial(WSReal)
 missing? : % -> Boolean    multiEuclidean : (List(%), %) -> Union(List(%),"failed")
 mutable? : % -> Boolean    norm : % -> WSReal
 nothing? : % -> Boolean    nthRoot : (%, Integer) -> %
 numeric : % -> WSExpression    numeric : (%, PositiveInteger) -> WSExpression
 numeric? : % -> Boolean    one? : % -> Boolean
 opposite? : (%, %) -> Boolean    patternMatch : (%, Pattern(Float), PatternMatchResult(Float,%)) -> PatternMatchResult(Float,%)
 pi : () -> %    plenaryPower : (%, PositiveInteger) -> %
 polarCoordinates : % -> Record(r: WSReal,phi: WSReal)    prime? : % -> Boolean
 principalIdeal : List(%) -> Record(coef: List(%),generator: %)    ?quo? : (%, %) -> %
 rank : () -> PositiveInteger    real : % -> WSReal
 recip : % -> Union(%,"failed")    reduce : SparseUnivariatePolynomial(WSReal) -> %
 reduce : Fraction(SparseUnivariatePolynomial(WSReal)) -> Union(%,"failed")    reducedSystem : Matrix(%) -> Matrix(WSReal)
 reducedSystem : (Matrix(%), Vector(%)) -> Record(mat: Matrix(WSReal),vec: Vector(WSReal))    regularRepresentation : % -> Matrix(WSReal)
 regularRepresentation : (%, Vector(%)) -> Matrix(WSReal)    ?rem? : (%, %) -> %
 represents : Vector(WSReal) -> %    represents : (Vector(WSReal), Vector(%)) -> %
 retract : % -> Fraction(Integer)    retract : % -> Integer
 retract : % -> WSReal    retractIfCan : % -> Union(Fraction(Integer),"failed")
 retractIfCan : % -> Union(Integer,"failed")    retractIfCan : % -> Union(WSReal,"failed")
 rightPower : (%, NonNegativeInteger) -> %    rightPower : (%, PositiveInteger) -> %
 rightRecip : % -> Union(%,"failed")    sample : () -> %
 sec : % -> %    sech : % -> %
 sin : % -> %    sinc : % -> %
 sinh : % -> %    sizeLess? : (%, %) -> Boolean
 smaller? : (%, %) -> Boolean    sqrt : % -> %
 squareFree : % -> Factored(%)    squareFreePart : % -> %
 string : % -> String    subtractIfCan : (%, %) -> Union(%,"failed")
 tan : % -> %    tanh : % -> %
 toString : % -> String    toString : (%, WSExpression) -> String
 trace : % -> WSReal    traceMatrix : () -> Matrix(WSReal)
 traceMatrix : Vector(%) -> Matrix(WSReal)    unit? : % -> Boolean
 unitCanonical : % -> %    unitNormal : % -> Record(unit: %,canonical: %,associate: %)
 urand01 : () -> %    zero? : % -> Boolean
 ?~=? : (%, %) -> Boolean
```

## Operations

### Operations Overview

| Operation | Summary |
| :--- | :--- |
| [`*`](#op-mul) | n * x multiplies n by x. |
| [`+`](#op-add) | Operation defined in WSComplex |
| [`/`](#op-div) | Operation defined in WSComplex |
| [`0`](#0) | Where: R : SetCategory 0 is a distinguished element, in AbelianMonoid it is the additive i... |
| [`1`](#1) | 1 returns the unit element, denoted by 1. |
| [`Chi`](#chi) | Chi(x) returns the hyperbolic cosine integral of x, the integral of cosh(x) / x dx. |
| [`Ci`](#ci) | Ci(x) returns the cosine integral of x, the integral of cos(x) / x dx. |
| [`D`](#d) | Where: A : Ring D(x) returns the derivative of x. This function is a simple differential o... |
| [`Ei`](#ei) | Ei(x) returns the exponential integral of x, the integral of exp(x)/x dx. |
| [`Shi`](#shi) | Shi(x) returns the hyperbolic sine integral of x, the integral of sinh(x) / x dx. |
| [`Si`](#si) | Si(x) returns the sine integral of x, the integral of sin(x) / x dx. |
| [`^`](#op-pow) | Operation defined in WSComplex |
| [`abs`](#abs) | Where: R : Join(ComparableRepresentation,IntegralDomain) F : FunctionSpace(R) abs(x) retur... |
| [`acos`](#acos) | acos(x) returns the arc-cosine of x. When evaluated into some subset of the complex number... |
| [`acosh`](#acosh) | acosh(x) returns the hyperbolic arc-cosine of x. |
| [`acot`](#acot) | acot(x) returns the arc-cotangent of x. |
| [`acoth`](#acoth) | acoth(x) returns the hyperbolic arc-cotangent of x. |
| [`acsc`](#acsc) | acsc(x) returns the arc-cosecant of x. |
| [`acsch`](#acsch) | acsch(x) returns the hyperbolic arc-cosecant of x. |
| [`annihilate?`](#annihilate) | annihilate?(x,y) holds when the product of x and y is 0. |
| [`antiCommutator`](#anticommutator) | antiCommutator(a, b) returns a*b+b*a. |
| [`argument`](#argument) | Where: E : OrderedSet argument(x) returns the angle made by (1, 0) and x. |
| [`asec`](#asec) | asec(x) returns the arc-secant of x. |
| [`asech`](#asech) | asech(x) returns the hyperbolic arc-secant of x. |
| [`asin`](#asin) | asin(x) returns the arc-sine of x. When evaluated into some subset of the complex numbers,... |
| [`asinh`](#asinh) | asinh(x) returns the hyperbolic arc-sine of x. |
| [`associates?`](#associates) | associates?(x, y) tests whether x and y are associates, differ by a unit factor. |
| [`associator`](#associator) | associator(a, b, c) returns (a*b)*c-a*(b*c). |
| [`atan`](#atan) | atan(z1,z2) computes the arc tangent of z2/z1. |
| [`atanh`](#atanh) | atanh(x) returns the hyperbolic arc-tangent of x. |
| [`basis`](#basis) | basis() returns the fixed R-module basis. |
| [`characteristic`](#characteristic) | characteristic() returns the characteristic of the ring. |
| [`characteristicPolynomial`](#characteristicpolynomial) | Where: R : CommutativeRing characteristicPolynomial(a) returns the characteristic polynomi... |
| [`coerce`](#coerce) | coerce(z) coerces z to a FriCAS Complex(DoubleFloat). |
| [`commutator`](#commutator) | Where: JB : JetBundleCategory D : JetBundleFunctionCategory(JB) commutator(a, b) returns a... |
| [`complex`](#complex) | complex(re,im) constructs a WSComplex from real part re and imaginary part im. |
| [`conjugate`](#conjugate) | conjugate(x + %i y) returns x - %i y. |
| [`convert`](#convert) | Where: Str : SetCategory Sym : SetCategory Int : SetCategory Flt : SetCategory convert(up)... |
| [`coordinates`](#coordinates) | coordinates([v1, ..., vm]) returns the coordinates of the vi's with respect to the fixed b... |
| [`cos`](#cos) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`cosh`](#cosh) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`cot`](#cot) | cot(x) returns the cotangent of x. |
| [`coth`](#coth) | coth(x) returns the hyperbolic cotangent of x. |
| [`csc`](#csc) | csc(x) returns the cosecant of x. |
| [`csch`](#csch) | csch(x) returns the hyperbolic cosecant of x. |
| [`definingPolynomial`](#definingpolynomial) | Where: TheField : Join(OrderedRing,Field) ThePols : UnivariatePolynomialCategory(TheField)... |
| [`derivationCoordinates`](#derivationcoordinates) | derivationCoordinates(b, ') returns M such that b' = M b. |
| [`differentiate`](#differentiate) | differentiate(x) returns the derivative of x. This function is a simple differential opera... |
| [`dilog`](#dilog) | dilog(x) returns the dilogarithm of x, the integral of log(x) / (1 - x) dx. |
| [`discriminant`](#discriminant) | Where: R : Join(SemiRng,AbelianMonoid) E : OrderedAbelianMonoidSup VarSet : OrderedSet dis... |
| [`divide`](#divide) | divide(x, y) divides x by y producing a record containing a quotient and remainder, where ... |
| [`erf`](#erf) | erf(x) is the error function. |
| [`erfc`](#erfc) | erfc(x) is the complementary error function. |
| [`erfi`](#erfi) | erfi(x) denotes -%i*erf(%i*x) |
| [`euclideanSize`](#euclideansize) | euclideanSize(x) returns the euclidean size of the element x. Error: if x is zero. |
| [`exp`](#exp) | exp() returns the WSComplex ℯ (%e or exp(1)). |
| [`expressIdealMember`](#expressidealmember) | expressIdealMember([f1, ..., fn], h) returns a representation of h as a linear combination... |
| [`exquo`](#exquo) | exquo(a, b) either returns an element c such that c*b=a or "failed" if no such element can... |
| [`extendedEuclidean`](#extendedeuclidean) | extendedEuclidean(x, y) returns a record rec where rec.coef1*x+rec.coef2*y = rec.generator... |
| [`factor`](#factor) | Where: R : Join(NMRing,IntegralDomain) factor(x) returns the factorization of x into irred... |
| [`fresnelC`](#fresnelc) | fresnelC(x) is the Fresnel integral C, defined by C(x) = integrate(cos(%pi*t^2/2), t=0..x) |
| [`fresnelS`](#fresnels) | fresnelS(x) is the Fresnel integral S, defined by S(x) = integrate(sin(%pi*t^2/2), t=0..x) |
| [`gcd`](#gcd) | gcd(x, y) returns the greatest common divisor of x and y. |
| [`gcdPolynomial`](#gcdpolynomial) | gcdPolynomial(p, q) returns the greatest common divisor (gcd) of univariate polynomials ov... |
| [`generator`](#generator) | Where: g : Symbol generator() returns the generator for this domain. |
| [`imag`](#imag) | Where: R : Join(GcdDomain,ComparableRepresentation,RetractableTo(Integer),LinearlyExplicit... |
| [`imaginary`](#imaginary) | imaginary() = sqrt(-1) = %i. |
| [`integral`](#integral) | integral(f, x = a..b) returns the formal definite integral of f dx for x between a and b. |
| [`inv`](#inv) | Where: R : OrderedAbelianSemiGroup inv x returns the multiplicative inverse of x. Error: i... |
| [`jWSComplex`](#jwscomplex) | jWSComplex(re) constructs a WSComplex with real part re. |
| [`jWSInterpret`](#jwsinterpret) | jWSInterpret(form) interprets form. |
| [`jlAbout`](#jlabout) | jlAbout(obj) displays Julia information about obj if you have About.jl installed in Julia. |
| [`jlApply`](#jlapply) | jlApply(func, obj) applies the function func with obj as parameter and returns the result ... |
| [`jlApprox?`](#jlapprox) | jlApprox?(x,y) computes inexact equality comparison with WS default parameters (Equal). |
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
| [`latex`](#latex) | latex(s) returns a LaTeX-printable output representation of s. |
| [`lcm`](#lcm) | lcm(x, y) returns the least common multiple of x and y. |
| [`lcmCoef`](#lcmcoef) | lcmCoef(c1, c2) computes (llcm_res, coeff1, coeff2) such that llcm_res is least left commo... |
| [`leftPower`](#leftpower) | leftPower(a, n) returns the n-th left power of a, leftPower(a, n) := a * leftPower(a, n-1)... |
| [`leftRecip`](#leftrecip) | Where: R : CommutativeRing leftRecip(a) returns an element, which is a left inverse of a, ... |
| [`li`](#li) | li(x) returns the logarithmic integral of x, the integral of dx / log(x). |
| [`lift`](#lift) | Where: R : Ring Rep : UnivariatePolynomialCategory(R) lift(z) returns a minimal degree uni... |
| [`log`](#log) | log(x) returns the natural logarithm of x. When evaluated into some subset of the complex ... |
| [`log10`](#log10) | log10(z) computes the logarithm of z in base 10. |
| [`log2`](#log2) | log2(z) computes the logarithm of z in base 2. |
| [`map`](#map) | Where: R : IntegralDomain map(f, ex) evaluates ex, applying f to values of type R in ex. |
| [`minimalPolynomial`](#minimalpolynomial) | Where: R : NMRing x : Symbol minimalPolynomial(a) returns the minimal polynomial of a. |
| [`missing?`](#missing) | missing?(obj) checks whether or not obj is missing. |
| [`multiEuclidean`](#multieuclidean) | multiEuclidean([f1, ..., fn], z) returns a list of coefficients [a1, ..., an] such that z ... |
| [`mutable?`](#mutable) | Where: VAR : OrderedSet F : Field mutable?(obj) checks whether or not obj is mutable. |
| [`norm`](#norm) | Where: R : GcdDomain PolR : UnivariatePolynomialCategory(R) E : MonogenicAlgebra(R,PolR) P... |
| [`nothing?`](#nothing) | nothing?(obj) checks whether or not obj is nothing. |
| [`nthRoot`](#nthroot) | nthRoot(x, n) returns the nth root of x. |
| [`numeric`](#numeric) | Where: S : ConvertibleTo(Float) numeric(expr) returns numerical expr if possible. |
| [`numeric?`](#numeric) | numeric?(x) checks whether or not x is or would yield a number. |
| [`one?`](#one) | one?(a) tests whether a is the unit 1. |
| [`opposite?`](#opposite) | opposite?(x,y) holds if the sum of x and y is 0. |
| [`patternMatch`](#patternmatch) | Where: R : SetCategory S : Join(PatternMatchable(R),CommutativeRing) CS : ComplexCategory(... |
| [`pi`](#pi) | pi() returns the constant pi. |
| [`plenaryPower`](#plenarypower) | plenaryPower(a, n) is recursively defined to be plenaryPower(a, n-1)*plenaryPower(a, n-1) ... |
| [`polarCoordinates`](#polarcoordinates) | polarCoordinates(x) returns (r, phi) such that x = r * exp(%i * phi). |
| [`prime?`](#prime) | prime?(x) tests if x can never be written as the product of two non-units of the ring, x i... |
| [`principalIdeal`](#principalideal) | principalIdeal([f1, ..., fn]) returns a record whose generator component is a generator of... |
| [`quo`](#quo) | x quo y is the same as divide(x, y).quotient. See divide from EuclideanDomain. |
| [`rank`](#rank) | Where: F : Field rank() returns the rank of the algebra. |
| [`real`](#real) | Where: R : Join(GcdDomain,ComparableRepresentation,RetractableTo(Integer),LinearlyExplicit... |
| [`recip`](#recip) | Where: R : CommutativeRing recip(a) returns an element, which is both a left and a right i... |
| [`reduce`](#reduce) | Where: R : Ring Rep : UnivariatePolynomialCategory(R) reduce(up) converts the univariate p... |
| [`reducedSystem`](#reducedsystem) | Where: R : Join(IntegralDomain,ComparableRepresentation) F : FunctionSpace(R) reducedSyste... |
| [`regularRepresentation`](#regularrepresentation) | regularRepresentation(a) returns the matrix m of the linear map defined by left multiplica... |
| [`rem`](#rem) | x rem y is the same as divide(x, y).remainder. See divide from EuclideanDomain. |
| [`represents`](#represents) | represents([a1, .., an]) returns a1*v1 + ... + an*vn, where v1, ..., vn are the elements o... |
| [`retract`](#retract) | retract(a) transforms a into an element of S if possible. Error: if a cannot be made into ... |
| [`retractIfCan`](#retractifcan) | retractIfCan(a) transforms a into an element of S if possible. Returns "failed" if a canno... |
| [`rightPower`](#rightpower) | rightPower(a, n) returns the n-th right power of a, rightPower(a, n) := rightPower(a, n-1)... |
| [`rightRecip`](#rightrecip) | Where: R : CommutativeRing rightRecip(a) returns an element, which is a right inverse of a... |
| [`sample`](#sample) | Where: minix : Integer dim : NonNegativeInteger R : CommutativeRing sample yields a value ... |
| [`sec`](#sec) | sec(x) returns the secant of x. |
| [`sech`](#sech) | sech(x) returns the hyperbolic secant of x. |
| [`sin`](#sin) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`sinc`](#sinc) | sinc(z) computes the unnormalized sinc of z, sin(z)/z and 0 if z = 0. |
| [`sinh`](#sinh) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`sizeLess?`](#sizeless) | sizeLess?(x, y) tests whether x is strictly smaller than y with respect to the euclideanSi... |
| [`smaller?`](#smaller) | smaller?(x, y) is a strict ordering on depending on representatives of elements of the set... |
| [`sqrt`](#sqrt) | sqrt(x) returns the square root of x. The branch cut lies along the negative real axis, co... |
| [`squareFree`](#squarefree) | Where: R : Join(SemiRng,AbelianMonoid) E : OrderedAbelianMonoidSup VarSet : OrderedSet squ... |
| [`squareFreePart`](#squarefreepart) | Where: R : Join(SemiRng,AbelianMonoid) E : OrderedAbelianMonoidSup VarSet : OrderedSet squ... |
| [`string`](#string) | Where: Str : SetCategory Sym : SetCategory Int : SetCategory Flt : SetCategory string(jt) ... |
| [`subtractIfCan`](#subtractifcan) | subtractIfCan(x, y) returns an element z such that z+y=x or "failed" if no such element ex... |
| [`tan`](#tan) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`tanh`](#tanh) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`toString`](#tostring) | toString(expr, form) returns the string representation of expr with WS language format for... |
| [`trace`](#trace) | Where: E : WSRing trace(a) returns the trace of the regular representation of a with respe... |
| [`traceMatrix`](#tracematrix) | traceMatrix() is the n-by-n matrix ( Tr(vi * vj) ), where v1, ..., vn are the elements of ... |
| [`unit?`](#unit) | Where: R : OrderedAbelianSemiGroup unit?(x) tests whether x is a unit, is invertible. |
| [`unitCanonical`](#unitcanonical) | unitCanonical(x) returns unitNormal(x).canonical. |
| [`unitNormal`](#unitnormal) | unitNormal(x) tries to choose a canonical element from the associate class of x. The attri... |
| [`urand01`](#urand01) | urand01() returns a unit square random complex number. |
| [`zero?`](#zero) | Where: F : Field Expon : OrderedAbelianMonoidSup VarSet : OrderedSet DPoly : PolynomialCat... |
| [`~=`](#op-neq) | Operation defined in WSComplex |

### Detailed Documentation

#### `*` <a id="op-mul"></a>

##### `*` : `(WSInteger, %) -> %`

n * x multiplies n by x.

##### `*` : `(%, %) -> %`

Operation defined in WSComplex.

##### `*` : `(%, Fraction(Integer)) -> %`

Operation defined in WSComplex.

##### `*` : `(%, WSReal) -> %`

Operation defined in WSComplex.

##### `*` : `(Fraction(Integer), %) -> %`

Operation defined in WSComplex.

##### `*` : `(Integer, %) -> %`

Operation defined in WSComplex.

##### `*` : `(NonNegativeInteger, %) -> %`

Operation defined in WSComplex.

##### `*` : `(PositiveInteger, %) -> %`

Operation defined in WSComplex.

##### `*` : `(WSReal, %) -> %`

Operation defined in WSComplex.

##### `*` : `(NMInteger, %) -> JLObject`

Operation defined in WSComplex.

#### `+` <a id="op-add"></a>

Operation defined in WSComplex.

- **Signature**: `(%, %) -> %`

#### `/` <a id="op-div"></a>

Operation defined in WSComplex.

- **Signature**: `(%, %) -> %`

#### `0` <a id="0"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1283)\]

Where: R : SetCategory 0 is a distinguished element, in AbelianMonoid it is the additive identity element, in MagmaWithZero it is multiplicative zero.

- **Signature**: `() -> %`
- **From**: `SetWithZero`

#### `1` <a id="1"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1284)\]

1 returns the unit element, denoted by 1.

- **Signature**: `() -> %`
- **From**: `MagmaWithUnit`

#### `Chi` <a id="chi"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1394)\]

Chi(x) returns the hyperbolic cosine integral of x, the integral of cosh(x) / x dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `Ci` <a id="ci"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1393)\]

Ci(x) returns the cosine integral of x, the integral of cos(x) / x dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `D` <a id="d"></a>

##### `D` : `% -> %`

Where: A : Ring D(x) returns the derivative of x. This function is a simple differential operator where no variable needs to be specified.

- **From**: `DifferentialRing`

##### `D` : `(%, (R -> R)) -> %`

Where: S : SetCategory D(x, deriv) differentiates x extending the derivation deriv on R.

- **From**: `DifferentialExtension(R)`

##### `D` : `(%, (R -> R), NonNegativeInteger) -> %`

Where: R : Ring D(x, deriv, n) differentiate x n times using a derivation which extends deriv on R.

- **From**: `DifferentialExtension(R)`

##### `D` : `(%, NonNegativeInteger) -> %`

Where: R : Ring D(x, n) returns the n-th derivative of x.

- **From**: `DifferentialRing`

##### `D` : `(%, (WSReal -> WSReal)) -> %`

Operation defined in WSComplex.

##### `D` : `(%, (WSReal -> WSReal), NonNegativeInteger) -> %`

Operation defined in WSComplex.

#### `Ei` <a id="ei"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1395)\]

Ei(x) returns the exponential integral of x, the integral of exp(x)/x dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `Shi` <a id="shi"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1392)\]

Shi(x) returns the hyperbolic sine integral of x, the integral of sinh(x) / x dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `Si` <a id="si"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1391)\]

Si(x) returns the sine integral of x, the integral of sin(x) / x dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `^` <a id="op-pow"></a>

##### `^` : `(%, %) -> %`

Operation defined in WSComplex.

##### `^` : `(%, Fraction(Integer)) -> %`

Operation defined in WSComplex.

##### `^` : `(%, Integer) -> %`

Operation defined in WSComplex.

##### `^` : `(%, NonNegativeInteger) -> %`

Operation defined in WSComplex.

##### `^` : `(%, PositiveInteger) -> %`

Operation defined in WSComplex.

#### `abs` <a id="abs"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1327)\]

##### `abs` : `% -> R`

Where: R : Join(ComparableRepresentation,IntegralDomain) F : FunctionSpace(R) abs(x) returns the absolute value of x = sqrt(norm(x)).

- **From**: `ComplexCategory(R)`

##### `abs` : `% -> WSReal`

Operation defined in WSComplex.

#### `acos` <a id="acos"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1352)\]

acos(x) returns the arc-cosine of x. When evaluated into some subset of the complex numbers, one branch cut for acos lies along the negative real axis to the left of -1 (inclusive), continuous with the upper half plane, the other along the positive real axis to the right of 1 (inclusive), continuous with the lower half plane.

- **Signature**: `% -> %`
- **From**: `ArcTrigonometricFunctionCategory`

#### `acosh` <a id="acosh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1371)\]

acosh(x) returns the hyperbolic arc-cosine of x.

- **Signature**: `% -> %`
- **From**: `ArcHyperbolicFunctionCategory`

#### `acot` <a id="acot"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1361)\]

acot(x) returns the arc-cotangent of x.

- **Signature**: `% -> %`
- **From**: `ArcTrigonometricFunctionCategory`

#### `acoth` <a id="acoth"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1382)\]

acoth(x) returns the hyperbolic arc-cotangent of x.

- **Signature**: `% -> %`
- **From**: `ArcHyperbolicFunctionCategory`

#### `acsc` <a id="acsc"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1358)\]

acsc(x) returns the arc-cosecant of x.

- **Signature**: `% -> %`
- **From**: `ArcTrigonometricFunctionCategory`

#### `acsch` <a id="acsch"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1379)\]

acsch(x) returns the hyperbolic arc-cosecant of x.

- **Signature**: `% -> %`
- **From**: `ArcHyperbolicFunctionCategory`

#### `annihilate?` <a id="annihilate"></a>

annihilate?(x,y) holds when the product of x and y is 0.

- **Signature**: `(%, %) -> Boolean`
- **From**: `Rng`

#### `antiCommutator` <a id="anticommutator"></a>

antiCommutator(a, b) returns a*b+b*a.

- **Signature**: `(%, %) -> %`
- **From**: `NonAssociativeSemiRng`

#### `argument` <a id="argument"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1328)\]

##### `argument` : `% -> R`

Where: E : OrderedSet argument(x) returns the angle made by (1, 0) and x.

- **From**: `ComplexCategory(R)`

##### `argument` : `% -> WSReal`

Operation defined in WSComplex.

#### `asec` <a id="asec"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1355)\]

asec(x) returns the arc-secant of x.

- **Signature**: `% -> %`
- **From**: `ArcTrigonometricFunctionCategory`

#### `asech` <a id="asech"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1376)\]

asech(x) returns the hyperbolic arc-secant of x.

- **Signature**: `% -> %`
- **From**: `ArcHyperbolicFunctionCategory`

#### `asin` <a id="asin"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1351)\]

asin(x) returns the arc-sine of x. When evaluated into some subset of the complex numbers, one branch cut for asin lies along the negative real axis to the left of -1 (inclusive), continuous with the upper half plane, the other along the positive real axis to the right of 1 (inclusive), continuous with the lower half plane.

- **Signature**: `% -> %`
- **From**: `ArcTrigonometricFunctionCategory`

#### `asinh` <a id="asinh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1370)\]

asinh(x) returns the hyperbolic arc-sine of x.

- **Signature**: `% -> %`
- **From**: `ArcHyperbolicFunctionCategory`

#### `associates?` <a id="associates"></a>

associates?(x, y) tests whether x and y are associates, differ by a unit factor.

- **Signature**: `(%, %) -> Boolean`
- **From**: `EntireRing`

#### `associator` <a id="associator"></a>

associator(a, b, c) returns (a*b)*c-a*(b*c).

- **Signature**: `(%, %, %) -> %`
- **From**: `NonAssociativeRng`

#### `atan` <a id="atan"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1245)\]

##### `atan` : `(%, %) -> %`

atan(z1,z2) computes the arc tangent of z2/z1.

##### `atan` : `% -> %`

atan(x) returns the arc-tangent of x. When evaluated into some subset of the complex numbers, one branch cut for atan lies along the positive imaginary axis above %i (exclusive), continuous with the left half plane, the other along the negative imaginary axis below -%i (exclusive) continuous with the right half plane. The domain does not contain %i and -%i.

- **From**: `ArcTrigonometricFunctionCategory`

#### `atanh` <a id="atanh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1372)\]

atanh(x) returns the hyperbolic arc-tangent of x.

- **Signature**: `% -> %`
- **From**: `ArcHyperbolicFunctionCategory`

#### `basis` <a id="basis"></a>

basis() returns the fixed R-module basis.

- **Signature**: `() -> Vector(%)`
- **From**: `FramedModule(R)`

#### `characteristic` <a id="characteristic"></a>

characteristic() returns the characteristic of the ring.

- **Signature**: `() -> NonNegativeInteger`
- **From**: `NonAssociativeRing`

#### `characteristicPolynomial` <a id="characteristicpolynomial"></a>

##### `characteristicPolynomial` : `% -> UP`

Where: R : CommutativeRing characteristicPolynomial(a) returns the characteristic polynomial of the regular representation of a with respect to any basis.

- **From**: `FiniteRankAlgebra(R,UP)`

##### `characteristicPolynomial` : `% -> SparseUnivariatePolynomial(WSReal)`

Operation defined in WSComplex.

#### `coerce` <a id="coerce"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1254)\]

##### `coerce` : `% -> Complex(DoubleFloat)`

coerce(z) coerces z to a FriCAS Complex(DoubleFloat).

##### `coerce` : `% -> Complex(JLFloat64)`

coerce(z) coerces z to a FriCAS Complex(JLFloat64).

##### `coerce` : `Integer -> %`

coerce(int): coerces int. Convenience function.

##### `coerce` : `Complex(Integer) -> %`

coerce(z) coerce z. Convenience function. -- %i operations for example

##### `coerce` : `WSInteger -> %`

coerce(int): coerces int. Convenience function.

##### `coerce` : `R -> %`

Where: R : Ring VarSet : OrderedSet E : OrderedAbelianMonoidSup P : PolynomialCategory(R,E,VarSet) vl : List(VarSet) wl : List(NonNegativeInteger) wtlevel : NonNegativeInteger coerce(r) maps the ring element r to a member of the algebra.

- **From**: `Algebra(R)`

##### `coerce` : `S -> %`

Where: R : Ring coerce(a) transforms a into an element of %.

- **From**: `CoercibleFrom(S)`

##### `coerce` : `% -> S`

Where: Kernels : SetCategory R : PartialDifferentialRing(Kernels) var : Kernels coerce(a) transforms a into an element of S.

- **From**: `CoercibleTo(S)`

##### `coerce` : `% -> JLObject`

Where: R : JLObjectRing coerce(obj) coerces obj to JLObject. Convenience function.

- **From**: [`JLObjectType`](JLObjectType.md)

##### `coerce` : `% -> WSExpression`

Where: S : Type coerce(expr) returns the WSExpression representation of expr.

- **From**: [`WSObject`](WSObject.md)

##### `coerce` : `% -> %`

Operation defined in WSComplex.

##### `coerce` : `Fraction(Integer) -> %`

Operation defined in WSComplex.

##### `coerce` : `WSReal -> %`

Operation defined in WSComplex.

##### `coerce` : `% -> OutputForm`

Operation defined in WSComplex.

#### `commutator` <a id="commutator"></a>

Where: JB : JetBundleCategory D : JetBundleFunctionCategory(JB) commutator(a, b) returns a*b-b*a.

- **Signature**: `(%, %) -> %`
- **From**: `NonAssociativeRng`

#### `complex` <a id="complex"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1264)\]

##### `complex` : `(WSReal, WSReal) -> %`

complex(re,im) constructs a WSComplex from real part re and imaginary part im.

##### `complex` : `(R, R) -> %`

complex(x, y) constructs x + %i*y.

- **From**: `ComplexCategory(R)`

#### `conjugate` <a id="conjugate"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1297)\]

conjugate(x + %i y) returns x - %i y.

- **Signature**: `% -> %`
- **From**: `ComplexCategory(R)`

#### `convert` <a id="convert"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1406)\]

##### `convert` : `UP -> %`

Where: Str : SetCategory Sym : SetCategory Int : SetCategory Flt : SetCategory convert(up) converts the univariate polynomial up to an algebra element, reducing by the definingPolynomial() if necessary.

- **From**: `MonogenicAlgebra(R,UP)`

##### `convert` : `Vector(R) -> %`

convert([a1, .., an]) returns a1*v1 + ... + an*vn, where v1, ..., vn are the elements of the fixed basis.

- **From**: `FramedModule(R)`

##### `convert` : `% -> S`

Where: R : Join(SemiRng,AbelianMonoid) convert(a) transforms a into an element of S.

- **From**: `ConvertibleTo(S)`

##### `convert` : `% -> Vector(R)`

convert(a) returns the coordinates of a with respect to the fixed R-module basis.

- **From**: `FramedModule(R)`

##### `convert` : `SparseUnivariatePolynomial(WSReal) -> %`

Operation defined in WSComplex.

##### `convert` : `Vector(WSReal) -> %`

Operation defined in WSComplex.

##### `convert` : `% -> Complex(DoubleFloat)`

Operation defined in WSComplex.

##### `convert` : `% -> Complex(Float)`

Operation defined in WSComplex.

##### `convert` : `% -> Pattern(Float)`

Operation defined in WSComplex.

##### `convert` : `% -> SparseUnivariatePolynomial(WSReal)`

Operation defined in WSComplex.

##### `convert` : `% -> String`

Operation defined in WSComplex.

##### `convert` : `% -> Vector(WSReal)`

Operation defined in WSComplex.

#### `coordinates` <a id="coordinates"></a>

##### `coordinates` : `Vector(%) -> Matrix(R)`

coordinates([v1, ..., vm]) returns the coordinates of the vi's with respect to the fixed basis. The coordinates of vi are contained in the ith row of the matrix returned by this function.

- **From**: `FramedModule(R)`

##### `coordinates` : `(Vector(%), Vector(%)) -> Matrix(R)`

Where: R : Join(SemiRng,AbelianMonoid) coordinates([v1, ..., vm], basis) returns the coordinates of the vi's with respect to the basis basis. The coordinates of vi are contained in the ith row of the matrix returned by this function.

- **From**: `FiniteRankAlgebra(R,UP)`

##### `coordinates` : `% -> Vector(R)`

Where: R : CommutativeRing coordinates(a) returns the coordinates of a with respect to the fixed R-module basis.

- **From**: `FramedModule(R)`

##### `coordinates` : `(%, Vector(%)) -> Vector(R)`

Where: R : Join(SemiRng,AbelianMonoid) coordinates(a, basis) returns the coordinates of a with respect to the basis basis.

- **From**: `FiniteRankAlgebra(R,UP)`

##### `coordinates` : `Vector(%) -> Matrix(WSReal)`

Operation defined in WSComplex.

##### `coordinates` : `(Vector(%), Vector(%)) -> Matrix(WSReal)`

Operation defined in WSComplex.

##### `coordinates` : `% -> Vector(WSReal)`

Operation defined in WSComplex.

##### `coordinates` : `(%, Vector(%)) -> Vector(WSReal)`

Operation defined in WSComplex.

#### `cos` <a id="cos"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1343)\]

Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTypeCategory cos(x) returns the cosine of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `cosh` <a id="cosh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1364)\]

Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTypeCategory cosh(x) returns the hyperbolic cosine of x.

- **Signature**: `% -> %`
- **From**: `HyperbolicFunctionCategory`

#### `cot` <a id="cot"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1347)\]

cot(x) returns the cotangent of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `coth` <a id="coth"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1368)\]

coth(x) returns the hyperbolic cotangent of x.

- **Signature**: `% -> %`
- **From**: `HyperbolicFunctionCategory`

#### `csc` <a id="csc"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1346)\]

csc(x) returns the cosecant of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `csch` <a id="csch"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1367)\]

csch(x) returns the hyperbolic cosecant of x.

- **Signature**: `% -> %`
- **From**: `HyperbolicFunctionCategory`

#### `definingPolynomial` <a id="definingpolynomial"></a>

##### `definingPolynomial` : `() -> UP`

Where: TheField : Join(OrderedRing,Field) ThePols : UnivariatePolynomialCategory(TheField) definingPolynomial() returns the minimal polynomial which generator() satisfies.

- **From**: `MonogenicAlgebra(R,UP)`

##### `definingPolynomial` : `() -> SparseUnivariatePolynomial(WSReal)`

Operation defined in WSComplex.

#### `derivationCoordinates` <a id="derivationcoordinates"></a>

##### `derivationCoordinates` : `(Vector(%), (R -> R)) -> Matrix(R)`

derivationCoordinates(b, ') returns M such that b' = M b.

- **From**: `MonogenicAlgebra(R,UP)`

##### `derivationCoordinates` : `(Vector(%), (WSReal -> WSReal)) -> Matrix(WSReal)`

Operation defined in WSComplex.

#### `differentiate` <a id="differentiate"></a>

##### `differentiate` : `% -> %`

differentiate(x) returns the derivative of x. This function is a simple differential operator where no variable needs to be specified.

- **From**: `DifferentialRing`

##### `differentiate` : `(%, (R -> R)) -> %`

Where: S : SetCategory differentiate(x, deriv) differentiates x extending the derivation deriv on R.

- **From**: `DifferentialExtension(R)`

##### `differentiate` : `(%, (R -> R), NonNegativeInteger) -> %`

Where: R : Join(SemiRng,AbelianMonoid) differentiate(x, deriv, n) differentiate x n times using a derivation which extends deriv on R.

- **From**: `DifferentialExtension(R)`

##### `differentiate` : `(%, NonNegativeInteger) -> %`

Where: R : Join(NMCommutativeRing,IntegralDomain) differentiate(x, n) returns the n-th derivative of x.

- **From**: `DifferentialRing`

##### `differentiate` : `(%, (WSReal -> WSReal)) -> %`

Operation defined in WSComplex.

##### `differentiate` : `(%, (WSReal -> WSReal), NonNegativeInteger) -> %`

Operation defined in WSComplex.

#### `dilog` <a id="dilog"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1399)\]

dilog(x) returns the dilogarithm of x, the integral of log(x) / (1 - x) dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `discriminant` <a id="discriminant"></a>

##### `discriminant` : `() -> R`

Where: R : Join(SemiRng,AbelianMonoid) E : OrderedAbelianMonoidSup VarSet : OrderedSet discriminant() = determinant(traceMatrix()).

- **From**: `FramedAlgebra(R,UP)`

##### `discriminant` : `Vector(%) -> R`

Where: R : IntegralDomain polR : UnivariatePolynomialCategory(R) discriminant([v1, .., vn]) returns determinant(traceMatrix([v1, .., vn])).

- **From**: `FiniteRankAlgebra(R,UP)`

##### `discriminant` : `() -> WSReal`

Operation defined in WSComplex.

##### `discriminant` : `Vector(%) -> WSReal`

Operation defined in WSComplex.

#### `divide` <a id="divide"></a>

divide(x, y) divides x by y producing a record containing a quotient and remainder, where the remainder is smaller (see sizeLess? from EuclideanDomain) than the divisor y.

- **Signature**: `(%, %) -> Record(quotient: %,remainder: %)`
- **From**: `EuclideanDomain`

#### `erf` <a id="erf"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1247)\]

##### `erf` : `(%, %) -> %`

erf(x) is the error function.

##### `erf` : `% -> %`

erf(x) returns the error function of x, 2 / sqrt(%pi) times the integral of exp(-x^2) dx.

- **From**: `LiouvillianFunctionCategory`

#### `erfc` <a id="erfc"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1249)\]

erfc(x) is the complementary error function.

- **Signature**: `% -> %`

#### `erfi` <a id="erfi"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1390)\]

erfi(x) denotes -%i*erf(%i*x)

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `euclideanSize` <a id="euclideansize"></a>

euclideanSize(x) returns the euclidean size of the element x. Error: if x is zero.

- **Signature**: `% -> NonNegativeInteger`
- **From**: `EuclideanDomain`

#### `exp` <a id="exp"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1237)\]

##### `exp` : `() -> %`

exp() returns the WSComplex ℯ (%e or exp(1)).

##### `exp` : `% -> %`

exp(x) returns %e to the power x.

- **From**: `ElementaryFunctionCategory`

#### `expressIdealMember` <a id="expressidealmember"></a>

expressIdealMember([f1, ..., fn], h) returns a representation of h as a linear combination of the fi or "failed" if h is not in the ideal generated by the fi.

- **Signature**: `(List(%), %) -> Union(List(%),"failed")`
- **From**: `PrincipalIdealDomain`

#### `exquo` <a id="exquo"></a>

##### `exquo` : `(%, %) -> Union(%,"failed")`

exquo(a, b) either returns an element c such that c*b=a or "failed" if no such element can be found.

- **From**: `EntireRing`

##### `exquo` : `(%, R) -> Union(%,"failed")`

exquo(x, r) returns the exact quotient of x by r, or "failed" if r does not divide x exactly.

- **From**: `ComplexCategory(R)`

##### `exquo` : `(%, WSReal) -> Union(%,"failed")`

Operation defined in WSComplex.

#### `extendedEuclidean` <a id="extendedeuclidean"></a>

##### `extendedEuclidean` : `(%, %) -> Record(coef1: %,coef2: %,generator: %)`

extendedEuclidean(x, y) returns a record rec where rec.coef1*x+rec.coef2*y = rec.generator and rec.generator is a gcd of x and y. The gcd is unique only up to associates if canonicalUnitNormal is not asserted. principalIdeal provides a version of this operation which accepts an arbitrary length list of arguments.

- **From**: `EuclideanDomain`

##### `extendedEuclidean` : `(%, %, %) -> Union(Record(coef1: %,coef2: %),"failed")`

extendedEuclidean(x, y, z) either returns a record rec where rec.coef1*x+rec.coef2*y=z or returns "failed" if z cannot be expressed as a linear combination of x and y.

- **From**: `EuclideanDomain`

#### `factor` <a id="factor"></a>

Where: R : Join(NMRing,IntegralDomain) factor(x) returns the factorization of x into irreducibles.

- **Signature**: `% -> Factored(%)`
- **From**: `UniqueFactorizationDomain`

#### `fresnelC` <a id="fresnelc"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1396)\]

fresnelC(x) is the Fresnel integral C, defined by C(x) = integrate(cos(%pi*t^2/2), t=0..x)

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `fresnelS` <a id="fresnels"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1397)\]

fresnelS(x) is the Fresnel integral S, defined by S(x) = integrate(sin(%pi*t^2/2), t=0..x)

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `gcd` <a id="gcd"></a>

##### `gcd` : `(%, %) -> %`

gcd(x, y) returns the greatest common divisor of x and y.

- **From**: `GcdDomain`

##### `gcd` : `List(%) -> %`

gcd(l) returns the common gcd of the elements in the list l.

- **From**: `GcdDomain`

#### `gcdPolynomial` <a id="gcdpolynomial"></a>

gcdPolynomial(p, q) returns the greatest common divisor (gcd) of univariate polynomials over the domain

- **Signature**: `(SparseUnivariatePolynomial(%), SparseUnivariatePolynomial(%)) -> SparseUnivariatePolynomial(%)`
- **From**: `GcdDomain`

#### `generator` <a id="generator"></a>

Where: g : Symbol generator() returns the generator for this domain.

- **Signature**: `() -> %`
- **From**: `MonogenicAlgebra(R,UP)`

#### `imag` <a id="imag"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1295)\]

##### `imag` : `% -> R`

Where: R : Join(GcdDomain,ComparableRepresentation,RetractableTo(Integer),LinearlyExplicitOver(Integer)) F : Join(AlgebraicallyClosedField,TranscendentalFunctionCategory,FunctionSpace(R)) imag(x) returns imaginary part of x.

- **From**: `ComplexCategory(R)`

##### `imag` : `% -> WSReal`

Operation defined in WSComplex.

#### `imaginary` <a id="imaginary"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1285)\]

imaginary() = sqrt(-1) = %i.

- **Signature**: `() -> %`
- **From**: `ComplexCategory(R)`

#### `integral` <a id="integral"></a>

##### `integral` : `(%, SegmentBinding(%)) -> %`

integral(f, x = a..b) returns the formal definite integral of f dx for x between a and b.

- **From**: `PrimitiveFunctionCategory`

##### `integral` : `(%, Symbol) -> %`

integral(f, x) returns the formal integral of f dx.

- **From**: `PrimitiveFunctionCategory`

#### `inv` <a id="inv"></a>

Where: R : OrderedAbelianSemiGroup inv x returns the multiplicative inverse of x. Error: if x is 0.

- **Signature**: `% -> %`
- **From**: `DivisionRing`

#### `jWSComplex` <a id="jwscomplex"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1267)\]

##### `jWSComplex` : `WSReal -> %`

jWSComplex(re) constructs a WSComplex with real part re.

##### `jWSComplex` : `(WSReal, WSReal) -> %`

jWSComplex(re, im) constructs a WSComplex from real part re and imaginary part im.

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

#### `jlApprox?` <a id="jlapprox"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1234)\]

jlApprox?(x,y) computes inexact equality comparison with WS default parameters (Equal).

- **Signature**: `(%, %) -> Boolean`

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

#### `jlref` <a id="jlref"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1414)\]

jlref(str) evaluates the Julia command str and returns the corresponding FriCAS Julia mutable object.

- **Signature**: `String -> %`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `latex` <a id="latex"></a>

latex(s) returns a LaTeX-printable output representation of s.

- **Signature**: `% -> String`
- **From**: `SetCategory`

#### `lcm` <a id="lcm"></a>

##### `lcm` : `(%, %) -> %`

lcm(x, y) returns the least common multiple of x and y.

- **From**: `GcdDomain`

##### `lcm` : `List(%) -> %`

lcm(l) returns the least common multiple of the elements of the list l.

- **From**: `GcdDomain`

#### `lcmCoef` <a id="lcmcoef"></a>

lcmCoef(c1, c2) computes (llcm_res, coeff1, coeff2) such that llcm_res is least left common multiple of c1 and c2 and llcm_res = coeff1*c1 = coeff2*c2

- **Signature**: `(%, %) -> Record(llcm_res: %,coeff1: %,coeff2: %)`
- **From**: `LeftOreRing`

#### `leftPower` <a id="leftpower"></a>

##### `leftPower` : `(%, NonNegativeInteger) -> %`

leftPower(a, n) returns the n-th left power of a, leftPower(a, n) := a * leftPower(a, n-1) and leftPower(a, 0) := 1.

- **From**: `MagmaWithUnit`

##### `leftPower` : `(%, PositiveInteger) -> %`

leftPower(a, n) returns the n-th left power of a, leftPower(a, n) := a * leftPower(a, n-1) and leftPower(a, 1) := a.

- **From**: `Magma`

#### `leftRecip` <a id="leftrecip"></a>

Where: R : CommutativeRing leftRecip(a) returns an element, which is a left inverse of a, or "failed" if such an element doesn't exist or cannot be determined (see unitsKnown).

- **Signature**: `% -> Union(%,"failed")`
- **From**: `MagmaWithUnit`

#### `li` <a id="li"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1398)\]

li(x) returns the logarithmic integral of x, the integral of dx / log(x).

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `lift` <a id="lift"></a>

##### `lift` : `% -> UP`

Where: R : Ring Rep : UnivariatePolynomialCategory(R) lift(z) returns a minimal degree univariate polynomial up such that z=reduce up.

- **From**: `MonogenicAlgebra(R,UP)`

##### `lift` : `% -> SparseUnivariatePolynomial(WSReal)`

Operation defined in WSComplex.

#### `log` <a id="log"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1332)\]

log(x) returns the natural logarithm of x. When evaluated into some subset of the complex numbers, the branch cut lies along the negative real axis, continuous with quadrant II. The domain does not contain the origin.

- **Signature**: `% -> %`
- **From**: `ElementaryFunctionCategory`

#### `log10` <a id="log10"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1243)\]

log10(z) computes the logarithm of z in base 10.

- **Signature**: `% -> %`

#### `log2` <a id="log2"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1241)\]

log2(z) computes the logarithm of z in base 2.

- **Signature**: `% -> %`

#### `map` <a id="map"></a>

##### `map` : `((R -> R), %) -> %`

Where: R : IntegralDomain map(f, ex) evaluates ex, applying f to values of type R in ex.

- **From**: `FullyEvalableOver(R)`

##### `map` : `((WSReal -> WSReal), %) -> %`

Operation defined in WSComplex.

#### `minimalPolynomial` <a id="minimalpolynomial"></a>

##### `minimalPolynomial` : `% -> UP`

Where: R : NMRing x : Symbol minimalPolynomial(a) returns the minimal polynomial of a.

- **From**: `FiniteRankAlgebra(R,UP)`

##### `minimalPolynomial` : `% -> SparseUnivariatePolynomial(WSReal)`

Operation defined in WSComplex.

#### `missing?` <a id="missing"></a>

missing?(obj) checks whether or not obj is missing.

- **Signature**: `% -> Boolean`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `multiEuclidean` <a id="multieuclidean"></a>

multiEuclidean([f1, ..., fn], z) returns a list of coefficients [a1, ..., an] such that z / prod fi = sum aj/fj. If no such list of coefficients exists, "failed" is returned.

- **Signature**: `(List(%), %) -> Union(List(%),"failed")`
- **From**: `EuclideanDomain`

#### `mutable?` <a id="mutable"></a>

Where: VAR : OrderedSet F : Field mutable?(obj) checks whether or not obj is mutable.

- **Signature**: `% -> Boolean`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `norm` <a id="norm"></a>

##### `norm` : `% -> R`

Where: R : GcdDomain PolR : UnivariatePolynomialCategory(R) E : MonogenicAlgebra(R,PolR) PolE : UnivariatePolynomialCategory(E) norm(x) returns x * conjugate(x)

- **From**: `ComplexCategory(R)`

##### `norm` : `% -> WSReal`

Operation defined in WSComplex.

#### `nothing?` <a id="nothing"></a>

nothing?(obj) checks whether or not obj is nothing.

- **Signature**: `% -> Boolean`
- **From**: [`JLObjectType`](JLObjectType.md)

#### `nthRoot` <a id="nthroot"></a>

nthRoot(x, n) returns the nth root of x.

- **Signature**: `(%, Integer) -> %`
- **From**: `RadicalCategory`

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

#### `one?` <a id="one"></a>

one?(a) tests whether a is the unit 1.

- **Signature**: `% -> Boolean`
- **From**: `MagmaWithUnit`

#### `opposite?` <a id="opposite"></a>

opposite?(x,y) holds if the sum of x and y is 0.

- **Signature**: `(%, %) -> Boolean`
- **From**: `AbelianMonoid`

#### `patternMatch` <a id="patternmatch"></a>

##### `patternMatch` : `(%, Pattern(S), PatternMatchResult(S,%)) -> PatternMatchResult(S,%)`

Where: R : SetCategory S : Join(PatternMatchable(R),CommutativeRing) CS : ComplexCategory(S) patternMatch(expr, pat, res) matches the pattern pat to the expression expr. res contains the variables of pat which are already matched and their matches (necessary for recursion). Initially, res is just the result of new which is an empty list of matches.

- **From**: `PatternMatchable(S)`

##### `patternMatch` : `(%, Pattern(Float), PatternMatchResult(Float,%)) -> PatternMatchResult(Float,%)`

Operation defined in WSComplex.

#### `pi` <a id="pi"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1291)\]

pi() returns the constant pi.

- **Signature**: `() -> %`
- **From**: `TranscendentalFunctionCategory`

#### `plenaryPower` <a id="plenarypower"></a>

plenaryPower(a, n) is recursively defined to be plenaryPower(a, n-1)*plenaryPower(a, n-1) for n>1 and a for n=1.

- **Signature**: `(%, PositiveInteger) -> %`
- **From**: `NonAssociativeAlgebra(R)`

#### `polarCoordinates` <a id="polarcoordinates"></a>

##### `polarCoordinates` : `% -> Record(r: R,phi: R)`

polarCoordinates(x) returns (r, phi) such that x = r * exp(%i * phi).

- **From**: `ComplexCategory(R)`

##### `polarCoordinates` : `% -> Record(r: WSReal,phi: WSReal)`

Operation defined in WSComplex.

#### `prime?` <a id="prime"></a>

prime?(x) tests if x can never be written as the product of two non-units of the ring, x is an irreducible element.

- **Signature**: `% -> Boolean`
- **From**: `UniqueFactorizationDomain`

#### `principalIdeal` <a id="principalideal"></a>

principalIdeal([f1, ..., fn]) returns a record whose generator component is a generator of the ideal generated by [f1, ..., fn] whose coef component satisfies generator = sum (input.i * coef.i)

- **Signature**: `List(%) -> Record(coef: List(%),generator: %)`
- **From**: `PrincipalIdealDomain`

#### `quo` <a id="quo"></a>

x quo y is the same as divide(x, y).quotient. See divide from EuclideanDomain.

- **Signature**: `(%, %) -> %`
- **From**: `EuclideanDomain`

#### `rank` <a id="rank"></a>

Where: F : Field rank() returns the rank of the algebra.

- **Signature**: `() -> PositiveInteger`
- **From**: `FiniteRankAlgebra(R,UP)`

#### `real` <a id="real"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1294)\]

##### `real` : `% -> R`

Where: R : Join(GcdDomain,ComparableRepresentation,RetractableTo(Integer),LinearlyExplicitOver(Integer)) F : Join(AlgebraicallyClosedField,TranscendentalFunctionCategory,FunctionSpace(R)) real(x) returns real part of x.

- **From**: `ComplexCategory(R)`

##### `real` : `% -> WSReal`

Operation defined in WSComplex.

#### `recip` <a id="recip"></a>

Where: R : CommutativeRing recip(a) returns an element, which is both a left and a right inverse of a, or "failed" if such an element doesn't exist or cannot be determined (see unitsKnown).

- **Signature**: `% -> Union(%,"failed")`
- **From**: `MagmaWithUnit`

#### `reduce` <a id="reduce"></a>

##### `reduce` : `UP -> %`

Where: R : Ring Rep : UnivariatePolynomialCategory(R) reduce(up) converts the univariate polynomial up to an algebra element, reducing by the definingPolynomial() if necessary.

- **From**: `MonogenicAlgebra(R,UP)`

##### `reduce` : `Fraction(UP) -> Union(%,"failed")`

Where: C : GcdDomain E : OrderedAbelianMonoidSup R : Join(FiniteAbelianMonoidRing(C,E),VariablesCommuteWithCoefficients) reduce(frac) converts the fraction frac to an algebra element.

- **From**: `MonogenicAlgebra(R,UP)`

##### `reduce` : `SparseUnivariatePolynomial(WSReal) -> %`

Operation defined in WSComplex.

##### `reduce` : `Fraction(SparseUnivariatePolynomial(WSReal)) -> Union(%,"failed")`

Operation defined in WSComplex.

#### `reducedSystem` <a id="reducedsystem"></a>

##### `reducedSystem` : `Matrix(%) -> Matrix(R)`

Where: R : Join(IntegralDomain,ComparableRepresentation) F : FunctionSpace(R) reducedSystem(A) returns a matrix B such that A x = 0 and B x = 0 have the same solutions in R.

- **From**: `LinearlyExplicitOver(R)`

##### `reducedSystem` : `(Matrix(%), Vector(%)) -> Record(mat: Matrix(R),vec: Vector(R))`

Where: R : Join(IntegralDomain,ComparableRepresentation) F : FunctionSpace(R) reducedSystem(A, v) returns a matrix B and a vector w such that A x = v and B x = w have the same solutions in R.

- **From**: `LinearlyExplicitOver(R)`

##### `reducedSystem` : `Matrix(%) -> Matrix(WSReal)`

Operation defined in WSComplex.

##### `reducedSystem` : `(Matrix(%), Vector(%)) -> Record(mat: Matrix(WSReal),vec: Vector(WSReal))`

Operation defined in WSComplex.

#### `regularRepresentation` <a id="regularrepresentation"></a>

##### `regularRepresentation` : `% -> Matrix(R)`

regularRepresentation(a) returns the matrix m of the linear map defined by left multiplication by a with respect to the fixed basis. That is for all x we have coordinates(a*x) = m*coordinates(x).

- **From**: `FramedAlgebra(R,UP)`

##### `regularRepresentation` : `(%, Vector(%)) -> Matrix(R)`

Where: R : CommutativeRing UP : UnivariatePolynomialCategory(R) regularRepresentation(a, basis) returns the matrix m of the linear map defined by left multiplication by a with respect to the basis basis. That is for all x we have coordinates(a*x, basis) = m*coordinates(x, basis).

- **From**: `FiniteRankAlgebra(R,UP)`

##### `regularRepresentation` : `% -> Matrix(WSReal)`

Operation defined in WSComplex.

##### `regularRepresentation` : `(%, Vector(%)) -> Matrix(WSReal)`

Operation defined in WSComplex.

#### `rem` <a id="rem"></a>

x rem y is the same as divide(x, y).remainder. See divide from EuclideanDomain.

- **Signature**: `(%, %) -> %`
- **From**: `EuclideanDomain`

#### `represents` <a id="represents"></a>

##### `represents` : `Vector(R) -> %`

represents([a1, .., an]) returns a1*v1 + ... + an*vn, where v1, ..., vn are the elements of the fixed basis.

- **From**: `FramedModule(R)`

##### `represents` : `(Vector(R), Vector(%)) -> %`

Where: R : Join(SemiRng,AbelianMonoid) represents([a1, .., an], [v1, .., vn]) returns a1*v1 + ... + an*vn.

- **From**: `FiniteRankAlgebra(R,UP)`

##### `represents` : `Vector(WSReal) -> %`

Operation defined in WSComplex.

##### `represents` : `(Vector(WSReal), Vector(%)) -> %`

Operation defined in WSComplex.

#### `retract` <a id="retract"></a>

##### `retract` : `% -> S`

retract(a) transforms a into an element of S if possible. Error: if a cannot be made into an element of S.

- **From**: `RetractableTo(S)`

##### `retract` : `% -> Fraction(Integer)`

Operation defined in WSComplex.

##### `retract` : `% -> Integer`

Operation defined in WSComplex.

##### `retract` : `% -> WSReal`

Operation defined in WSComplex.

#### `retractIfCan` <a id="retractifcan"></a>

##### `retractIfCan` : `% -> Union(S,"failed")`

retractIfCan(a) transforms a into an element of S if possible. Returns "failed" if a cannot be made into an element of S.

- **From**: `RetractableTo(S)`

##### `retractIfCan` : `% -> Union(Fraction(Integer),"failed")`

Operation defined in WSComplex.

##### `retractIfCan` : `% -> Union(Integer,"failed")`

Operation defined in WSComplex.

##### `retractIfCan` : `% -> Union(WSReal,"failed")`

Operation defined in WSComplex.

#### `rightPower` <a id="rightpower"></a>

##### `rightPower` : `(%, NonNegativeInteger) -> %`

rightPower(a, n) returns the n-th right power of a, rightPower(a, n) := rightPower(a, n-1) * a and rightPower(a, 0) := 1.

- **From**: `MagmaWithUnit`

##### `rightPower` : `(%, PositiveInteger) -> %`

rightPower(a, n) returns the n-th right power of a, rightPower(a, n) := rightPower(a, n-1) * a and rightPower(a, 1) := a.

- **From**: `Magma`

#### `rightRecip` <a id="rightrecip"></a>

Where: R : CommutativeRing rightRecip(a) returns an element, which is a right inverse of a, or "failed" if such an element doesn't exist or cannot be determined (see unitsKnown).

- **Signature**: `% -> Union(%,"failed")`
- **From**: `MagmaWithUnit`

#### `sample` <a id="sample"></a>

Where: minix : Integer dim : NonNegativeInteger R : CommutativeRing sample yields a value of type %

- **Signature**: `() -> %`
- **From**: `MagmaWithUnit`

#### `sec` <a id="sec"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1345)\]

sec(x) returns the secant of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `sech` <a id="sech"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1366)\]

sech(x) returns the hyperbolic secant of x.

- **Signature**: `% -> %`
- **From**: `HyperbolicFunctionCategory`

#### `sin` <a id="sin"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1342)\]

Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTypeCategory sin(x) returns the sine of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `sinc` <a id="sinc"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1239)\]

sinc(z) computes the unnormalized sinc of z, sin(z)/z and 0 if z = 0.

- **Signature**: `% -> %`

#### `sinh` <a id="sinh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1363)\]

Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTypeCategory sinh(x) returns the hyperbolic sine of x.

- **Signature**: `% -> %`
- **From**: `HyperbolicFunctionCategory`

#### `sizeLess?` <a id="sizeless"></a>

sizeLess?(x, y) tests whether x is strictly smaller than y with respect to the euclideanSize from EuclideanDomain. Note: zero is considered smaller than every nonzero element.

- **Signature**: `(%, %) -> Boolean`
- **From**: `EuclideanDomain`

#### `smaller?` <a id="smaller"></a>

smaller?(x, y) is a strict ordering on depending on representatives of elements of the set. If % has Comparable then smaller? gives mathematical linear order.

- **Signature**: `(%, %) -> Boolean`
- **From**: `ComparableRepresentation`

#### `sqrt` <a id="sqrt"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1331)\]

sqrt(x) returns the square root of x. The branch cut lies along the negative real axis, continuous with quadrant II.

- **Signature**: `% -> %`
- **From**: `ComplexCategory(R)`

#### `squareFree` <a id="squarefree"></a>

Where: R : Join(SemiRng,AbelianMonoid) E : OrderedAbelianMonoidSup VarSet : OrderedSet squareFree(x) returns the square-free factorization of x such that the factors are pairwise relatively prime and each has multiple prime factors.

- **Signature**: `% -> Factored(%)`
- **From**: `UniqueFactorizationDomain`

#### `squareFreePart` <a id="squarefreepart"></a>

Where: R : Join(SemiRng,AbelianMonoid) E : OrderedAbelianMonoidSup VarSet : OrderedSet squareFreePart(x) returns a product of prime factors of x each taken with multiplicity one.

- **Signature**: `% -> %`
- **From**: `UniqueFactorizationDomain`

#### `string` <a id="string"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1405)\]

Where: Str : SetCategory Sym : SetCategory Int : SetCategory Flt : SetCategory string(jt) returns the string representation of jt.

- **Signature**: `% -> String`
- **From**: [`JLType`](JLType.md)

#### `subtractIfCan` <a id="subtractifcan"></a>

subtractIfCan(x, y) returns an element z such that z+y=x or "failed" if no such element exists.

- **Signature**: `(%, %) -> Union(%,"failed")`
- **From**: `CancellationAbelianMonoid`

#### `tan` <a id="tan"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1344)\]

Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTypeCategory tan(x) returns the tangent of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `tanh` <a id="tanh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1365)\]

Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTypeCategory tanh(x) returns the hyperbolic tangent of x.

- **Signature**: `% -> %`
- **From**: `HyperbolicFunctionCategory`

#### `toString` <a id="tostring"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1251)\]

##### `toString` : `(%, WSExpression) -> String`

toString(expr, form) returns the string representation of expr with WS language format form.

##### `toString` : `% -> String`

toString(obj) returns the string representation of obj.

- **From**: [`WSObject`](WSObject.md)

#### `trace` <a id="trace"></a>

##### `trace` : `% -> R`

Where: E : WSRing trace(a) returns the trace of the regular representation of a with respect to any basis.

- **From**: `FiniteRankAlgebra(R,UP)`

##### `trace` : `% -> WSReal`

Operation defined in WSComplex.

#### `traceMatrix` <a id="tracematrix"></a>

##### `traceMatrix` : `() -> Matrix(R)`

traceMatrix() is the n-by-n matrix ( Tr(vi * vj) ), where v1, ..., vn are the elements of the fixed basis.

- **From**: `FramedAlgebra(R,UP)`

##### `traceMatrix` : `Vector(%) -> Matrix(R)`

Where: R : CommutativeRing UP : UnivariatePolynomialCategory(R) traceMatrix([v1, .., vn]) is the n-by-n matrix ( Tr(vi * vj) )

- **From**: `FiniteRankAlgebra(R,UP)`

##### `traceMatrix` : `() -> Matrix(WSReal)`

Operation defined in WSComplex.

##### `traceMatrix` : `Vector(%) -> Matrix(WSReal)`

Operation defined in WSComplex.

#### `unit?` <a id="unit"></a>

Where: R : OrderedAbelianSemiGroup unit?(x) tests whether x is a unit, is invertible.

- **Signature**: `% -> Boolean`
- **From**: `EntireRing`

#### `unitCanonical` <a id="unitcanonical"></a>

unitCanonical(x) returns unitNormal(x).canonical.

- **Signature**: `% -> %`
- **From**: `EntireRing`

#### `unitNormal` <a id="unitnormal"></a>

unitNormal(x) tries to choose a canonical element from the associate class of x. The attribute canonicalUnitNormal, if asserted, means that the "canonical" element is the same across all associates of x if unitNormal(x) = [u, c, a] then u*c = x, a*u = 1.

- **Signature**: `% -> Record(unit: %,canonical: %,associate: %)`
- **From**: `EntireRing`

#### `urand01` <a id="urand01"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1230)\]

urand01() returns a unit square random complex number.

- **Signature**: `() -> %`

#### `zero?` <a id="zero"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1356)\]

Where: F : Field Expon : OrderedAbelianMonoidSup VarSet : OrderedSet DPoly : PolynomialCategory(F,Expon,VarSet) zero?(x) tests if x is equal to 0.

- **Signature**: `% -> Boolean`
- **From**: `SetWithZero`

#### `~=` <a id="op-neq"></a>

Operation defined in WSComplex.

- **Signature**: `(%, %) -> Boolean`

---

[Back to Index](../index.md)
