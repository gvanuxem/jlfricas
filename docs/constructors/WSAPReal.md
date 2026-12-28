# WSAPReal

> **Kind**: Domain &nbsp;|&nbsp; \[[Source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L833)\] &nbsp;|&nbsp; **Group**: WS — MathLink

## Description

Julia WS arbitrary precision real numbers using WS Transport Protocol.

**WSAPReal(prec: PositiveInteger) is a domain constructor.**  
**Abbreviation for WSAPReal is WSAPR**

## Signatures

```fricas
 ?*? : (Fraction(Integer), %) -> % if % has CHARZ    ?*? : (%, Fraction(Integer)) -> % if % has CHARZ
 ?*? : (PositiveInteger, %) -> %    ?*? : (%, %) -> %
 ?*? : (Integer, %) -> %    ?*? : (NonNegativeInteger, %) -> %
 ?*? : (NMInteger, %) -> JLObject    ?+? : (%, %) -> %
 ?-? : (%, %) -> %    -? : % -> %
 ?/? : (%, %) -> %    ?/? : (%, Integer) -> %
 0 : () -> %    1 : () -> %
 ?<? : (%, %) -> Boolean    ?<=? : (%, %) -> Boolean
 ?=? : (%, %) -> Boolean    ?>? : (%, %) -> Boolean
 ?>=? : (%, %) -> Boolean    Chi : % -> %
 Ci : % -> %    D : % -> %
 D : (%, NonNegativeInteger) -> %    Ei : % -> %
 Shi : % -> %    Si : % -> %
 ?^? : (%, %) -> %    ?^? : (%, Integer) -> %
 ?^? : (%, Fraction(Integer)) -> %    ?^? : (%, PositiveInteger) -> %
 ?^? : (%, NonNegativeInteger) -> %    abs : % -> % if % has ABELGRP
 acos : % -> %    acosh : % -> %
 acot : % -> %    acoth : % -> %
 acsc : % -> %    acsch : % -> %
 annihilate? : (%, %) -> Boolean    antiCommutator : (%, %) -> %
 asec : % -> %    asech : % -> %
 asin : % -> %    asinh : % -> %
 associates? : (%, %) -> Boolean    associator : (%, %, %) -> %
 atan : (%, %) -> %    atan : % -> %
 atanh : % -> %    base : () -> PositiveInteger
 bits : () -> PositiveInteger    bits : PositiveInteger -> PositiveInteger if % has ATARBPR
 ceiling : % -> %    characteristic : () -> NonNegativeInteger
 coerce : JLFloat -> %    coerce : Float -> %
 coerce : String -> %    coerce : % -> JLFloat
 coerce : % -> %    coerce : Fraction(Integer) -> %
 coerce : Integer -> %    coerce : % -> WSExpression
 coerce : % -> JLObject    coerce : % -> OutputForm
 commutator : (%, %) -> %    convert : % -> Float
 convert : % -> DoubleFloat    convert : % -> Pattern(Float)
 convert : % -> String    cos : % -> %
 cosh : % -> %    cot : % -> %
 coth : % -> %    csc : % -> %
 csch : % -> %    decreasePrecision : Integer -> PositiveInteger if % has ATARBPR
 differentiate : % -> %    differentiate : (%, NonNegativeInteger) -> %
 digits : () -> PositiveInteger    digits : PositiveInteger -> PositiveInteger if % has ATARBPR
 dilog : % -> %    divide : (%, %) -> Record(quotient: %,remainder: %)
 erf : (%, %) -> %    erf : % -> %
 erfc : % -> %    erfi : % -> %
 euclideanSize : % -> NonNegativeInteger    exp : () -> %
 exp : % -> %    exponent : % -> Integer
 expressIdealMember : (List(%), %) -> Union(List(%),"failed")    ?exquo? : (%, %) -> Union(%,"failed")
 extendedEuclidean : (%, %) -> Record(coef1: %,coef2: %,generator: %)    extendedEuclidean : (%, %, %) -> Union(Record(coef1: %,coef2: %),"failed")
 factor : % -> Factored(%)    float : (Integer, Integer) -> %
 float : (Integer, Integer, PositiveInteger) -> %    floor : % -> %
 fractionPart : % -> %    fresnelC : % -> %
 fresnelS : % -> %    gcd : (%, %) -> %
 gcd : List(%) -> %    gcdPolynomial : (SparseUnivariatePolynomial(%), SparseUnivariatePolynomial(%)) -> SparseUnivariatePolynomial(%)
 increasePrecision : Integer -> PositiveInteger if % has ATARBPR    integerPart : % -> WSInteger
 integral : (%, SegmentBinding(%)) -> %    integral : (%, Symbol) -> %
 inv : % -> %    jWSInterpret : (String, String, String) -> %
 jWSInterpret : (String, String) -> %    jWSInterpret : String -> %
 jWSReal : String -> %    jWSReal : JLFloat -> %
 jWSReal : Float -> %    jWSReal : JLFloat64 -> %
 jWSReal : DoubleFloat -> %    jWSReal : Integer -> %
 jlAbout : % -> Void    jlApply : (String, %, %, %, %, %) -> JLObject
 jlApply : (String, %, %, %, %) -> JLObject    jlApply : (String, %, %, %) -> JLObject
 jlApply : (String, %, %) -> JLObject    jlApply : (String, %) -> JLObject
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
 jlWSApply : (String, List(%)) -> WSExpression    jlWSApply : (String, %, %, %, %, %) -> WSExpression
 jlWSApply : (String, %, %, %, %) -> WSExpression    jlWSApply : (String, %, %, %) -> WSExpression
 jlWSApply : (String, %, %) -> WSExpression    jlWSApply : (String, %) -> WSExpression
 jlWSEval : (String, List(%)) -> WSExpression    jlWSEval : (String, %, %, %, %, %) -> WSExpression
 jlWSEval : (String, %, %, %, %) -> WSExpression    jlWSEval : (String, %, %, %) -> WSExpression
 jlWSEval : (String, %, %) -> WSExpression    jlWSEval : (String, %) -> WSExpression
 jlimref : String -> %    jlref : String -> %
 latex : % -> String    lcm : (%, %) -> %
 lcm : List(%) -> %    lcmCoef : (%, %) -> Record(llcm_res: %,coeff1: %,coeff2: %)
 leftPower : (%, PositiveInteger) -> %    leftPower : (%, NonNegativeInteger) -> %
 leftRecip : % -> Union(%,"failed")    li : % -> %
 log : % -> %    log10 : % -> %
 log2 : % -> %    mantissa : % -> Integer
 max : (%, %) -> %    max : () -> % if not % has ATARBEX and not % has ATARBPR
 min : (%, %) -> %    min : () -> % if not % has ATARBEX and not % has ATARBPR
 missing? : % -> Boolean    multiEuclidean : (List(%), %) -> Union(List(%),"failed")
 mutable? : % -> Boolean    negative? : % -> Boolean if % has SETCATZ
 norm : % -> %    nothing? : % -> Boolean
 nthRoot : (%, Integer) -> %    numeric : (%, PositiveInteger) -> WSExpression
 numeric : % -> WSExpression    numeric? : % -> Boolean
 one? : % -> Boolean    opposite? : (%, %) -> Boolean
 order : % -> Integer    patternMatch : (%, Pattern(Float), PatternMatchResult(Float,%)) -> PatternMatchResult(Float,%)
 pi : () -> %    plenaryPower : (%, PositiveInteger) -> %
 positive? : % -> Boolean if % has SETCATZ    precision : () -> PositiveInteger
 precision : PositiveInteger -> PositiveInteger if % has ATARBPR    prime? : % -> Boolean
 principalIdeal : List(%) -> Record(coef: List(%),generator: %)    ?quo? : (%, %) -> %
 rationalApproximation : (%, %) -> WSRational    rationalApproximation : % -> WSRational
 recip : % -> Union(%,"failed")    ?rem? : (%, %) -> %
 retract : % -> Integer    retract : % -> Fraction(Integer)
 retractIfCan : % -> Union(Integer,"failed")    retractIfCan : % -> Union(Fraction(Integer),"failed")
 rightPower : (%, PositiveInteger) -> %    rightPower : (%, NonNegativeInteger) -> %
 rightRecip : % -> Union(%,"failed")    round : % -> %
 sample : () -> %    sec : % -> %
 sech : % -> %    sign : % -> Integer if % has SETCATZ
 sin : % -> %    sinc : % -> %
 sinh : % -> %    sizeLess? : (%, %) -> Boolean
 smaller? : (%, %) -> Boolean    sqrt : % -> %
 squareFree : % -> Factored(%)    squareFreePart : % -> %
 string : % -> String    subtractIfCan : (%, %) -> Union(%,"failed")
 tan : % -> %    tanh : % -> %
 toString : (%, NonNegativeInteger) -> String    toString : % -> String
 truncate : % -> %    unit? : % -> Boolean
 unitCanonical : % -> %    unitNormal : % -> Record(unit: %,canonical: %,associate: %)
 urand01 : () -> %    wholePart : % -> Integer
 zero? : % -> Boolean    ?~=? : (%, %) -> Boolean
```

## Operations

### Operations Overview

| Operation | Summary |
| :--- | :--- |
| [`*`](#op-mul) | Operation defined in WSAPReal |
| [`+`](#op-add) | Operation defined in WSAPReal |
| [`/`](#op-div) | Operation defined in WSAPReal |
| [`0`](#0) | Where: R : SetCategory 0 is a distinguished element, in AbelianMonoid it is the additive i... |
| [`1`](#1) | 1 returns the unit element, denoted by 1. |
| [`<`](#op-lt) | Operation defined in WSAPReal |
| [`<=`](#op-le) | Operation defined in WSAPReal |
| [`>`](#op-gt) | Operation defined in WSAPReal |
| [`>=`](#op-ge) | Operation defined in WSAPReal |
| [`Chi`](#chi) | Chi(x) returns the hyperbolic cosine integral of x, the integral of cosh(x) / x dx. |
| [`Ci`](#ci) | Ci(x) returns the cosine integral of x, the integral of cos(x) / x dx. |
| [`D`](#d) | Where: A : Ring D(x) returns the derivative of x. This function is a simple differential o... |
| [`Ei`](#ei) | Ei(x) returns the exponential integral of x, the integral of exp(x)/x dx. |
| [`Shi`](#shi) | Shi(x) returns the hyperbolic sine integral of x, the integral of sinh(x) / x dx. |
| [`Si`](#si) | Si(x) returns the sine integral of x, the integral of sin(x) / x dx. |
| [`^`](#op-pow) | Operation defined in WSAPReal |
| [`abs`](#abs) | abs(x) returns the absolute value of x. |
| [`acos`](#acos) | acos(x) returns the arc-cosine of x. When evaluated into some subset of the complex number... |
| [`acosh`](#acosh) | acosh(x) returns the hyperbolic arc-cosine of x. |
| [`acot`](#acot) | acot(x) returns the arc-cotangent of x. |
| [`acoth`](#acoth) | acoth(x) returns the hyperbolic arc-cotangent of x. |
| [`acsc`](#acsc) | acsc(x) returns the arc-cosecant of x. |
| [`acsch`](#acsch) | acsch(x) returns the hyperbolic arc-cosecant of x. |
| [`annihilate?`](#annihilate) | annihilate?(x,y) holds when the product of x and y is 0. |
| [`antiCommutator`](#anticommutator) | antiCommutator(a, b) returns a*b+b*a. |
| [`asec`](#asec) | asec(x) returns the arc-secant of x. |
| [`asech`](#asech) | asech(x) returns the hyperbolic arc-secant of x. |
| [`asin`](#asin) | asin(x) returns the arc-sine of x. When evaluated into some subset of the complex numbers,... |
| [`asinh`](#asinh) | asinh(x) returns the hyperbolic arc-sine of x. |
| [`associates?`](#associates) | associates?(x, y) tests whether x and y are associates, differ by a unit factor. |
| [`associator`](#associator) | associator(a, b, c) returns (a*b)*c-a*(b*c). |
| [`atan`](#atan) | atan(x,y) computes the arc tangent of y/x. |
| [`atanh`](#atanh) | atanh(x) returns the hyperbolic arc-tangent of x. |
| [`base`](#base) | Where: S : SetCategory base() returns the base of the exponent from FloatingPointSystem. |
| [`bits`](#bits) | bits() returns ceiling's precision in bits. |
| [`ceiling`](#ceiling) | ceiling x returns the small integer >= x. |
| [`characteristic`](#characteristic) | characteristic() returns the characteristic of the ring. |
| [`coerce`](#coerce) | coerce(x) converts x as a JLFloat. |
| [`commutator`](#commutator) | Where: JB : JetBundleCategory D : JetBundleFunctionCategory(JB) commutator(a, b) returns a... |
| [`convert`](#convert) | Where: R : Join(SemiRng,AbelianMonoid) convert(a) transforms a into an element of S. |
| [`cos`](#cos) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`cosh`](#cosh) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`cot`](#cot) | cot(x) returns the cotangent of x. |
| [`coth`](#coth) | coth(x) returns the hyperbolic cotangent of x. |
| [`csc`](#csc) | csc(x) returns the cosecant of x. |
| [`csch`](#csch) | csch(x) returns the hyperbolic cosecant of x. |
| [`decreasePrecision`](#decreaseprecision) | decreasePrecision(n) decreases the current precision from FloatingPointSystem precision by... |
| [`differentiate`](#differentiate) | differentiate(x) returns the derivative of x. This function is a simple differential opera... |
| [`digits`](#digits) | digits() returns ceiling's precision in decimal digits. |
| [`dilog`](#dilog) | dilog(x) returns the dilogarithm of x, the integral of log(x) / (1 - x) dx. |
| [`divide`](#divide) | divide(x, y) divides x by y producing a record containing a quotient and remainder, where ... |
| [`erf`](#erf) | erf(x) computes the error function of x. |
| [`erfc`](#erfc) | erfc(x) computes the complementary error function of x. |
| [`erfi`](#erfi) | erfi(x) denotes -%i*erf(%i*x) |
| [`euclideanSize`](#euclideansize) | euclideanSize(x) returns the euclidean size of the element x. Error: if x is zero. |
| [`exp`](#exp) | exp() returns the WSAPReal ℯ (%e or exp(1)). |
| [`exponent`](#exponent) | Where: n : PositiveInteger g : Symbol exponent(x) returns the exponent from FloatingPointS... |
| [`expressIdealMember`](#expressidealmember) | expressIdealMember([f1, ..., fn], h) returns a representation of h as a linear combination... |
| [`exquo`](#exquo) | exquo(a, b) either returns an element c such that c*b=a or "failed" if no such element can... |
| [`extendedEuclidean`](#extendedeuclidean) | extendedEuclidean(x, y) returns a record rec where rec.coef1*x+rec.coef2*y = rec.generator... |
| [`factor`](#factor) | Where: R : Join(NMRing,IntegralDomain) factor(x) returns the factorization of x into irred... |
| [`float`](#float) | float(a, e) returns a * base() ^ e. |
| [`floor`](#floor) | floor x returns the largest integer <= x. |
| [`fractionPart`](#fractionpart) | Where: S : IntegralDomain fractionPart x returns the fractional part of x. |
| [`fresnelC`](#fresnelc) | fresnelC(x) is the Fresnel integral C, defined by C(x) = integrate(cos(%pi*t^2/2), t=0..x) |
| [`fresnelS`](#fresnels) | fresnelS(x) is the Fresnel integral S, defined by S(x) = integrate(sin(%pi*t^2/2), t=0..x) |
| [`gcd`](#gcd) | gcd(x, y) returns the greatest common divisor of x and y. |
| [`gcdPolynomial`](#gcdpolynomial) | gcdPolynomial(p, q) returns the greatest common divisor (gcd) of univariate polynomials ov... |
| [`increasePrecision`](#increaseprecision) | increasePrecision(n) increases the current precision from FloatingPointSystem by n decimal... |
| [`integerPart`](#integerpart) | integerPart(x) returns the integer part of x. |
| [`integral`](#integral) | integral(f, x = a..b) returns the formal definite integral of f dx for x between a and b. |
| [`inv`](#inv) | Where: R : OrderedAbelianSemiGroup inv x returns the multiplicative inverse of x. Error: i... |
| [`jWSInterpret`](#jwsinterpret) | jWSInterpret(form) interprets form. |
| [`jWSReal`](#jwsreal) | jWSReal(i) coerces i to a WSAPReal. |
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
| [`log`](#log) | log(x) returns the natural logarithm of x. When evaluated into some subset of the complex ... |
| [`log10`](#log10) | log10(x) computes the logarithm of x in base 10. |
| [`log2`](#log2) | log2(x) computes the logarithm of x in base 2. |
| [`mantissa`](#mantissa) | mantissa(x) returns the mantissa part of x. |
| [`max`](#max) | max() returns the maximum floating point number. |
| [`min`](#min) | min() returns the minimum floating point number. |
| [`missing?`](#missing) | missing?(obj) checks whether or not obj is missing. |
| [`multiEuclidean`](#multieuclidean) | multiEuclidean([f1, ..., fn], z) returns a list of coefficients [a1, ..., an] such that z ... |
| [`mutable?`](#mutable) | Where: VAR : OrderedSet F : Field mutable?(obj) checks whether or not obj is mutable. |
| [`negative?`](#negative) | Where: R : OrderedAbelianSemiGroup negative?(x) tests whether x is strictly less than 0. |
| [`norm`](#norm) | Where: p : PositiveInteger norm x returns the same as absolute value. |
| [`nothing?`](#nothing) | nothing?(obj) checks whether or not obj is nothing. |
| [`nthRoot`](#nthroot) | nthRoot(x, n) returns the nth root of x. |
| [`numeric`](#numeric) | Where: S : ConvertibleTo(Float) numeric(expr) returns numerical expr if possible. |
| [`numeric?`](#numeric) | numeric?(x) checks whether or not x is or would yield a number. |
| [`one?`](#one) | one?(a) tests whether a is the unit 1. |
| [`opposite?`](#opposite) | opposite?(x,y) holds if the sum of x and y is 0. |
| [`order`](#order) | order x is the order of magnitude of x. Note: base ^ order x <= \|x\| < base ^ (1 + order x)... |
| [`patternMatch`](#patternmatch) | Where: R : SetCategory S : Join(PatternMatchable(R),CommutativeRing) CS : ComplexCategory(... |
| [`pi`](#pi) | pi() returns the constant pi. |
| [`plenaryPower`](#plenarypower) | plenaryPower(a, n) is recursively defined to be plenaryPower(a, n-1)*plenaryPower(a, n-1) ... |
| [`positive?`](#positive) | Where: R : OrderedAbelianSemiGroup positive?(x) tests whether x is strictly greater than 0... |
| [`precision`](#precision) | Where: p : Integer precision() returns the precision in digits base. |
| [`prime?`](#prime) | prime?(x) tests if x can never be written as the product of two non-units of the ring, x i... |
| [`principalIdeal`](#principalideal) | principalIdeal([f1, ..., fn]) returns a record whose generator component is a generator of... |
| [`quo`](#quo) | x quo y is the same as divide(x, y).quotient. See divide from EuclideanDomain. |
| [`rationalApproximation`](#rationalapproximation) | rationalApproximation(x) tries to find a rational approximation of x. |
| [`recip`](#recip) | Where: R : CommutativeRing recip(a) returns an element, which is both a left and a right i... |
| [`rem`](#rem) | x rem y is the same as divide(x, y).remainder. See divide from EuclideanDomain. |
| [`retract`](#retract) | retract(a) transforms a into an element of S if possible. Error: if a cannot be made into ... |
| [`retractIfCan`](#retractifcan) | retractIfCan(a) transforms a into an element of S if possible. Returns "failed" if a canno... |
| [`rightPower`](#rightpower) | rightPower(a, n) returns the n-th right power of a, rightPower(a, n) := rightPower(a, n-1)... |
| [`rightRecip`](#rightrecip) | Where: R : CommutativeRing rightRecip(a) returns an element, which is a right inverse of a... |
| [`round`](#round) | round x computes the integer closest to x. |
| [`sample`](#sample) | Where: minix : Integer dim : NonNegativeInteger R : CommutativeRing sample yields a value ... |
| [`sec`](#sec) | sec(x) returns the secant of x. |
| [`sech`](#sech) | sech(x) returns the hyperbolic secant of x. |
| [`sign`](#sign) | Where: R : WSNumber sign(x) is 1 if x is positive, -1 if x is negative, 0 if x equals 0. |
| [`sin`](#sin) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`sinc`](#sinc) | sinc(x) computes the unnormalized sinc of x, sin(x)/x and 0 if x = 0. |
| [`sinh`](#sinh) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`sizeLess?`](#sizeless) | sizeLess?(x, y) tests whether x is strictly smaller than y with respect to the euclideanSi... |
| [`smaller?`](#smaller) | smaller?(x, y) is a strict ordering on depending on representatives of elements of the set... |
| [`sqrt`](#sqrt) | Where: p : PositiveInteger sqrt(x) returns the square root of x. The branch cut lies along... |
| [`squareFree`](#squarefree) | Where: R : Join(SemiRng,AbelianMonoid) E : OrderedAbelianMonoidSup VarSet : OrderedSet squ... |
| [`squareFreePart`](#squarefreepart) | Where: R : Join(SemiRng,AbelianMonoid) E : OrderedAbelianMonoidSup VarSet : OrderedSet squ... |
| [`string`](#string) | Where: Str : SetCategory Sym : SetCategory Int : SetCategory Flt : SetCategory string(jt) ... |
| [`subtractIfCan`](#subtractifcan) | subtractIfCan(x, y) returns an element z such that z+y=x or "failed" if no such element ex... |
| [`tan`](#tan) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`tanh`](#tanh) | Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTyp... |
| [`toString`](#tostring) | toString(x) returns the string representation of x. |
| [`truncate`](#truncate) | truncate x returns the integer between x and 0 closest to x. |
| [`unit?`](#unit) | Where: R : OrderedAbelianSemiGroup unit?(x) tests whether x is a unit, is invertible. |
| [`unitCanonical`](#unitcanonical) | unitCanonical(x) returns unitNormal(x).canonical. |
| [`unitNormal`](#unitnormal) | unitNormal(x) tries to choose a canonical element from the associate class of x. The attri... |
| [`urand01`](#urand01) | urand01() returns a uniformly distributed random number in the range 0..1. |
| [`wholePart`](#wholepart) | Where: S : IntegralDomain wholePart x returns the integer part of x. |
| [`zero?`](#zero) | Where: F : Field Expon : OrderedAbelianMonoidSup VarSet : OrderedSet DPoly : PolynomialCat... |
| [`~=`](#op-neq) | Operation defined in WSAPReal |

### Detailed Documentation

#### `*` <a id="op-mul"></a>

##### `*` : `(Fraction(Integer), %) -> % if % has CHARZ`

Operation defined in WSAPReal.

##### `*` : `(%, Fraction(Integer)) -> % if % has CHARZ`

Operation defined in WSAPReal.

##### `*` : `(PositiveInteger, %) -> %`

Operation defined in WSAPReal.

##### `*` : `(%, %) -> %`

Operation defined in WSAPReal.

##### `*` : `(Integer, %) -> %`

Operation defined in WSAPReal.

##### `*` : `(NonNegativeInteger, %) -> %`

Operation defined in WSAPReal.

##### `*` : `(NMInteger, %) -> JLObject`

Operation defined in WSAPReal.

#### `+` <a id="op-add"></a>

Operation defined in WSAPReal.

- **Signature**: `(%, %) -> %`

#### `/` <a id="op-div"></a>

##### `/` : `(%, %) -> %`

Operation defined in WSAPReal.

##### `/` : `(%, Integer) -> %`

Operation defined in WSAPReal.

#### `0` <a id="0"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L913)\]

Where: R : SetCategory 0 is a distinguished element, in AbelianMonoid it is the additive identity element, in MagmaWithZero it is multiplicative zero.

- **Signature**: `() -> %`
- **From**: `SetWithZero`

#### `1` <a id="1"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L914)\]

1 returns the unit element, denoted by 1.

- **Signature**: `() -> %`
- **From**: `MagmaWithUnit`

#### `<` <a id="op-lt"></a>

Operation defined in WSAPReal.

- **Signature**: `(%, %) -> Boolean`

#### `<=` <a id="op-le"></a>

Operation defined in WSAPReal.

- **Signature**: `(%, %) -> Boolean`

#### `>` <a id="op-gt"></a>

Operation defined in WSAPReal.

- **Signature**: `(%, %) -> Boolean`

#### `>=` <a id="op-ge"></a>

Operation defined in WSAPReal.

- **Signature**: `(%, %) -> Boolean`

#### `Chi` <a id="chi"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1053)\]

Chi(x) returns the hyperbolic cosine integral of x, the integral of cosh(x) / x dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `Ci` <a id="ci"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1052)\]

Ci(x) returns the cosine integral of x, the integral of cos(x) / x dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `D` <a id="d"></a>

##### `D` : `% -> %`

Where: A : Ring D(x) returns the derivative of x. This function is a simple differential operator where no variable needs to be specified.

- **From**: `DifferentialRing`

##### `D` : `(%, NonNegativeInteger) -> %`

Where: R : Ring D(x, n) returns the n-th derivative of x.

- **From**: `DifferentialRing`

#### `Ei` <a id="ei"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1054)\]

Ei(x) returns the exponential integral of x, the integral of exp(x)/x dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `Shi` <a id="shi"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1051)\]

Shi(x) returns the hyperbolic sine integral of x, the integral of sinh(x) / x dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `Si` <a id="si"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1050)\]

Si(x) returns the sine integral of x, the integral of sin(x) / x dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `^` <a id="op-pow"></a>

##### `^` : `(%, %) -> %`

Operation defined in WSAPReal.

##### `^` : `(%, Integer) -> %`

Operation defined in WSAPReal.

##### `^` : `(%, Fraction(Integer)) -> %`

Operation defined in WSAPReal.

##### `^` : `(%, PositiveInteger) -> %`

Operation defined in WSAPReal.

##### `^` : `(%, NonNegativeInteger) -> %`

Operation defined in WSAPReal.

#### `abs` <a id="abs"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L958)\]

##### `abs` : `% -> %`

abs(x) returns the absolute value of x.

- **From**: `OrderedAbelianSemiGroup`

##### `abs` : `% -> % if % has ABELGRP`

Operation defined in WSAPReal.

#### `acos` <a id="acos"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1006)\]

acos(x) returns the arc-cosine of x. When evaluated into some subset of the complex numbers, one branch cut for acos lies along the negative real axis to the left of -1 (inclusive), continuous with the upper half plane, the other along the positive real axis to the right of 1 (inclusive), continuous with the lower half plane.

- **Signature**: `% -> %`
- **From**: `ArcTrigonometricFunctionCategory`

#### `acosh` <a id="acosh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1028)\]

acosh(x) returns the hyperbolic arc-cosine of x.

- **Signature**: `% -> %`
- **From**: `ArcHyperbolicFunctionCategory`

#### `acot` <a id="acot"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1018)\]

acot(x) returns the arc-cotangent of x.

- **Signature**: `% -> %`
- **From**: `ArcTrigonometricFunctionCategory`

#### `acoth` <a id="acoth"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1041)\]

acoth(x) returns the hyperbolic arc-cotangent of x.

- **Signature**: `% -> %`
- **From**: `ArcHyperbolicFunctionCategory`

#### `acsc` <a id="acsc"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1014)\]

acsc(x) returns the arc-cosecant of x.

- **Signature**: `% -> %`
- **From**: `ArcTrigonometricFunctionCategory`

#### `acsch` <a id="acsch"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1038)\]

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

#### `asec` <a id="asec"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1011)\]

asec(x) returns the arc-secant of x.

- **Signature**: `% -> %`
- **From**: `ArcTrigonometricFunctionCategory`

#### `asech` <a id="asech"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1034)\]

asech(x) returns the hyperbolic arc-secant of x.

- **Signature**: `% -> %`
- **From**: `ArcHyperbolicFunctionCategory`

#### `asin` <a id="asin"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1003)\]

asin(x) returns the arc-sine of x. When evaluated into some subset of the complex numbers, one branch cut for asin lies along the negative real axis to the left of -1 (inclusive), continuous with the upper half plane, the other along the positive real axis to the right of 1 (inclusive), continuous with the lower half plane.

- **Signature**: `% -> %`
- **From**: `ArcTrigonometricFunctionCategory`

#### `asinh` <a id="asinh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1027)\]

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

#### `atan` <a id="atan"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L866)\]

##### `atan` : `(%, %) -> %`

atan(x,y) computes the arc tangent of y/x.

##### `atan` : `% -> %`

atan(x) returns the arc-tangent of x. When evaluated into some subset of the complex numbers, one branch cut for atan lies along the positive imaginary axis above %i (exclusive), continuous with the left half plane, the other along the negative imaginary axis below -%i (exclusive) continuous with the right half plane. The domain does not contain %i and -%i.

- **From**: `ArcTrigonometricFunctionCategory`

#### `atanh` <a id="atanh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1031)\]

atanh(x) returns the hyperbolic arc-tangent of x.

- **Signature**: `% -> %`
- **From**: `ArcHyperbolicFunctionCategory`

#### `base` <a id="base"></a>

Where: S : SetCategory base() returns the base of the exponent from FloatingPointSystem.

- **Signature**: `() -> PositiveInteger`
- **From**: `FloatingPointSystem`

#### `bits` <a id="bits"></a>

##### `bits` : `() -> PositiveInteger`

bits() returns ceiling's precision in bits.

- **From**: `FloatingPointSystem`

##### `bits` : `PositiveInteger -> PositiveInteger`

bits(n) set the precision from FloatingPointSystem to n bits.

- **From**: `FloatingPointSystem`

##### `bits` : `PositiveInteger -> PositiveInteger if % has ATARBPR`

Operation defined in WSAPReal.

#### `ceiling` <a id="ceiling"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L956)\]

ceiling x returns the small integer >= x.

- **Signature**: `% -> %`
- **From**: `RealNumberSystem`

#### `characteristic` <a id="characteristic"></a>

characteristic() returns the characteristic of the ring.

- **Signature**: `() -> NonNegativeInteger`
- **From**: `NonAssociativeRing`

#### `coerce` <a id="coerce"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L878)\]

##### `coerce` : `% -> JLFloat`

coerce(x) converts x as a JLFloat.

##### `coerce` : `String -> %`

coerce(str) constructs str as a WSAPReal.

##### `coerce` : `Float -> %`

coerce(x) converts x as a WSAPReal.

##### `coerce` : `JLFloat -> %`

coerce(x) converts x as a WSAPReal.

##### `coerce` : `R -> %`

Where: R : Ring VarSet : OrderedSet E : OrderedAbelianMonoidSup P : PolynomialCategory(R,E,VarSet) vl : List(VarSet) wl : List(NonNegativeInteger) wtlevel : NonNegativeInteger coerce(r) maps the ring element r to a member of the algebra.

- **From**: `Algebra(R)`

##### `coerce` : `S -> %`

Where: R : Ring coerce(a) transforms a into an element of %.

- **From**: `CoercibleFrom(S)`

##### `coerce` : `Integer -> %`

Where: R : NMRing coerce(n) coerces the integer n to an element of the ring.

- **From**: `NonAssociativeRing`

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

Operation defined in WSAPReal.

##### `coerce` : `Fraction(Integer) -> %`

Operation defined in WSAPReal.

##### `coerce` : `% -> OutputForm`

Operation defined in WSAPReal.

#### `commutator` <a id="commutator"></a>

Where: JB : JetBundleCategory D : JetBundleFunctionCategory(JB) commutator(a, b) returns a*b-b*a.

- **Signature**: `(%, %) -> %`
- **From**: `NonAssociativeRng`

#### `convert` <a id="convert"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L974)\]

##### `convert` : `% -> S`

Where: R : Join(SemiRng,AbelianMonoid) convert(a) transforms a into an element of S.

- **From**: `ConvertibleTo(S)`

##### `convert` : `% -> Float`

Operation defined in WSAPReal.

##### `convert` : `% -> DoubleFloat`

Operation defined in WSAPReal.

##### `convert` : `% -> Pattern(Float)`

Operation defined in WSAPReal.

##### `convert` : `% -> String`

Operation defined in WSAPReal.

#### `cos` <a id="cos"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L996)\]

Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTypeCategory cos(x) returns the cosine of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `cosh` <a id="cosh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1021)\]

Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTypeCategory cosh(x) returns the hyperbolic cosine of x.

- **Signature**: `% -> %`
- **From**: `HyperbolicFunctionCategory`

#### `cot` <a id="cot"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1000)\]

cot(x) returns the cotangent of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `coth` <a id="coth"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1025)\]

coth(x) returns the hyperbolic cotangent of x.

- **Signature**: `% -> %`
- **From**: `HyperbolicFunctionCategory`

#### `csc` <a id="csc"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L999)\]

csc(x) returns the cosecant of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `csch` <a id="csch"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1024)\]

csch(x) returns the hyperbolic cosecant of x.

- **Signature**: `% -> %`
- **From**: `HyperbolicFunctionCategory`

#### `decreasePrecision` <a id="decreaseprecision"></a>

##### `decreasePrecision` : `Integer -> PositiveInteger`

decreasePrecision(n) decreases the current precision from FloatingPointSystem precision by n decimal digits.

- **From**: `FloatingPointSystem`

##### `decreasePrecision` : `Integer -> PositiveInteger if % has ATARBPR`

Operation defined in WSAPReal.

#### `differentiate` <a id="differentiate"></a>

##### `differentiate` : `% -> %`

differentiate(x) returns the derivative of x. This function is a simple differential operator where no variable needs to be specified.

- **From**: `DifferentialRing`

##### `differentiate` : `(%, NonNegativeInteger) -> %`

Where: R : Join(NMCommutativeRing,IntegralDomain) differentiate(x, n) returns the n-th derivative of x.

- **From**: `DifferentialRing`

#### `digits` <a id="digits"></a>

##### `digits` : `() -> PositiveInteger`

digits() returns ceiling's precision in decimal digits.

- **From**: `FloatingPointSystem`

##### `digits` : `PositiveInteger -> PositiveInteger`

digits(d) set the precision from FloatingPointSystem to d digits.

- **From**: `FloatingPointSystem`

##### `digits` : `PositiveInteger -> PositiveInteger if % has ATARBPR`

Operation defined in WSAPReal.

#### `dilog` <a id="dilog"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1058)\]

dilog(x) returns the dilogarithm of x, the integral of log(x) / (1 - x) dx.

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `divide` <a id="divide"></a>

divide(x, y) divides x by y producing a record containing a quotient and remainder, where the remainder is smaller (see sizeLess? from EuclideanDomain) than the divisor y.

- **Signature**: `(%, %) -> Record(quotient: %,remainder: %)`
- **From**: `EuclideanDomain`

#### `erf` <a id="erf"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L868)\]

##### `erf` : `(%, %) -> %`

erf(x) computes the error function of x.

##### `erf` : `% -> %`

erf(x) returns the error function of x, 2 / sqrt(%pi) times the integral of exp(-x^2) dx.

- **From**: `LiouvillianFunctionCategory`

#### `erfc` <a id="erfc"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L870)\]

erfc(x) computes the complementary error function of x.

- **Signature**: `% -> %`

#### `erfi` <a id="erfi"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1049)\]

erfi(x) denotes -%i*erf(%i*x)

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `euclideanSize` <a id="euclideansize"></a>

euclideanSize(x) returns the euclidean size of the element x. Error: if x is zero.

- **Signature**: `% -> NonNegativeInteger`
- **From**: `EuclideanDomain`

#### `exp` <a id="exp"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L858)\]

##### `exp` : `() -> %`

exp() returns the WSAPReal ℯ (%e or exp(1)).

##### `exp` : `% -> %`

exp(x) returns %e to the power x.

- **From**: `ElementaryFunctionCategory`

#### `exponent` <a id="exponent"></a>

Where: n : PositiveInteger g : Symbol exponent(x) returns the exponent from FloatingPointSystem part of x.

- **Signature**: `% -> Integer`
- **From**: `FloatingPointSystem`

#### `expressIdealMember` <a id="expressidealmember"></a>

expressIdealMember([f1, ..., fn], h) returns a representation of h as a linear combination of the fi or "failed" if h is not in the ideal generated by the fi.

- **Signature**: `(List(%), %) -> Union(List(%),"failed")`
- **From**: `PrincipalIdealDomain`

#### `exquo` <a id="exquo"></a>

exquo(a, b) either returns an element c such that c*b=a or "failed" if no such element can be found.

- **Signature**: `(%, %) -> Union(%,"failed")`
- **From**: `EntireRing`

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

#### `float` <a id="float"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L959)\]

##### `float` : `(Integer, Integer) -> %`

float(a, e) returns a * base() ^ e.

- **From**: `FloatingPointSystem`

##### `float` : `(Integer, Integer, PositiveInteger) -> %`

float(a, e, b) returns a * b ^ e.

- **From**: `FloatingPointSystem`

#### `floor` <a id="floor"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L957)\]

floor x returns the largest integer <= x.

- **Signature**: `% -> %`
- **From**: `RealNumberSystem`

#### `fractionPart` <a id="fractionpart"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L965)\]

Where: S : IntegralDomain fractionPart x returns the fractional part of x.

- **Signature**: `% -> %`
- **From**: `RealNumberSystem`

#### `fresnelC` <a id="fresnelc"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1055)\]

fresnelC(x) is the Fresnel integral C, defined by C(x) = integrate(cos(%pi*t^2/2), t=0..x)

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `fresnelS` <a id="fresnels"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1056)\]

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

#### `increasePrecision` <a id="increaseprecision"></a>

##### `increasePrecision` : `Integer -> PositiveInteger`

increasePrecision(n) increases the current precision from FloatingPointSystem by n decimal digits.

- **From**: `FloatingPointSystem`

##### `increasePrecision` : `Integer -> PositiveInteger if % has ATARBPR`

Operation defined in WSAPReal.

#### `integerPart` <a id="integerpart"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L853)\]

integerPart(x) returns the integer part of x.

- **Signature**: `% -> WSInteger`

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

#### `jWSReal` <a id="jwsreal"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L886)\]

##### `jWSReal` : `Integer -> %`

jWSReal(i) coerces i to a WSAPReal.

##### `jWSReal` : `DoubleFloat -> %`

jWSReal(f) coerces f to a WSAPReal.

##### `jWSReal` : `JLFloat64 -> %`

jWSReal(f) coerces f to a WSAPReal.

##### `jWSReal` : `Float -> %`

jWSReal(f) coerces f to a WSAPReal.

##### `jWSReal` : `JLFloat -> %`

jWSReal(f) coerces f to a WSAPReal.

##### `jWSReal` : `String -> %`

jWSReal(str) constructs str as a WSAPReal.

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

#### `jlApprox?` <a id="jlapprox"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L855)\]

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

#### `jlref` <a id="jlref"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1078)\]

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

#### `li` <a id="li"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1057)\]

li(x) returns the logarithmic integral of x, the integral of dx / log(x).

- **Signature**: `% -> %`
- **From**: `LiouvillianFunctionCategory`

#### `log` <a id="log"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L982)\]

log(x) returns the natural logarithm of x. When evaluated into some subset of the complex numbers, the branch cut lies along the negative real axis, continuous with quadrant II. The domain does not contain the origin.

- **Signature**: `% -> %`
- **From**: `ElementaryFunctionCategory`

#### `log10` <a id="log10"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L864)\]

log10(x) computes the logarithm of x in base 10.

- **Signature**: `% -> %`

#### `log2` <a id="log2"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L862)\]

log2(x) computes the logarithm of x in base 2.

- **Signature**: `% -> %`

#### `mantissa` <a id="mantissa"></a>

mantissa(x) returns the mantissa part of x.

- **Signature**: `% -> Integer`
- **From**: `FloatingPointSystem`

#### `max` <a id="max"></a>

##### `max` : `() -> %`

max() returns the maximum floating point number.

- **From**: `FloatingPointSystem`

##### `max` : `(%, %) -> %`

max(x,y) returns the maximum of x and y relative to "<".

- **From**: `OrderedSet`

##### `max` : `() -> % if not % has ATARBEX and not % has ATARBPR`

Operation defined in WSAPReal.

#### `min` <a id="min"></a>

##### `min` : `() -> %`

min() returns the minimum floating point number.

- **From**: `FloatingPointSystem`

##### `min` : `(%, %) -> %`

min(x,y) returns the minimum of x and y relative to "<".

- **From**: `OrderedSet`

##### `min` : `() -> % if not % has ATARBEX and not % has ATARBPR`

Operation defined in WSAPReal.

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

#### `negative?` <a id="negative"></a>

##### `negative?` : `% -> Boolean`

Where: R : OrderedAbelianSemiGroup negative?(x) tests whether x is strictly less than 0.

- **From**: `OrderedSet`

##### `negative?` : `% -> Boolean if % has SETCATZ`

Operation defined in WSAPReal.

#### `norm` <a id="norm"></a>

Where: p : PositiveInteger norm x returns the same as absolute value.

- **Signature**: `% -> %`
- **From**: `RealNumberSystem`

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

#### `order` <a id="order"></a>

order x is the order of magnitude of x. Note: base ^ order x <= |x| < base ^ (1 + order x).

- **Signature**: `% -> Integer`
- **From**: `FloatingPointSystem`

#### `patternMatch` <a id="patternmatch"></a>

##### `patternMatch` : `(%, Pattern(S), PatternMatchResult(S,%)) -> PatternMatchResult(S,%)`

Where: R : SetCategory S : Join(PatternMatchable(R),CommutativeRing) CS : ComplexCategory(S) patternMatch(expr, pat, res) matches the pattern pat to the expression expr. res contains the variables of pat which are already matched and their matches (necessary for recursion). Initially, res is just the result of new which is an empty list of matches.

- **From**: `PatternMatchable(S)`

##### `patternMatch` : `(%, Pattern(Float), PatternMatchResult(Float,%)) -> PatternMatchResult(Float,%)`

Operation defined in WSAPReal.

#### `pi` <a id="pi"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L917)\]

pi() returns the constant pi.

- **Signature**: `() -> %`
- **From**: `TranscendentalFunctionCategory`

#### `plenaryPower` <a id="plenarypower"></a>

plenaryPower(a, n) is recursively defined to be plenaryPower(a, n-1)*plenaryPower(a, n-1) for n>1 and a for n=1.

- **Signature**: `(%, PositiveInteger) -> %`
- **From**: `NonAssociativeAlgebra(R)`

#### `positive?` <a id="positive"></a>

##### `positive?` : `% -> Boolean`

Where: R : OrderedAbelianSemiGroup positive?(x) tests whether x is strictly greater than 0.

- **From**: `OrderedSet`

##### `positive?` : `% -> Boolean if % has SETCATZ`

Operation defined in WSAPReal.

#### `precision` <a id="precision"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L939)\]

##### `precision` : `() -> PositiveInteger`

Where: p : Integer precision() returns the precision in digits base.

- **From**: `FloatingPointSystem`

##### `precision` : `PositiveInteger -> PositiveInteger`

precision(n) set the precision in the base to n decimal digits.

- **From**: `FloatingPointSystem`

##### `precision` : `PositiveInteger -> PositiveInteger if % has ATARBPR`

Operation defined in WSAPReal.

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

#### `rationalApproximation` <a id="rationalapproximation"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L872)\]

##### `rationalApproximation` : `% -> WSRational`

rationalApproximation(x) tries to find a rational approximation of x.

##### `rationalApproximation` : `(%, %) -> WSRational`

rationalApproximation(x, dx) tries to find a rational approximation of x within tolerance dx.

#### `recip` <a id="recip"></a>

Where: R : CommutativeRing recip(a) returns an element, which is both a left and a right inverse of a, or "failed" if such an element doesn't exist or cannot be determined (see unitsKnown).

- **Signature**: `% -> Union(%,"failed")`
- **From**: `MagmaWithUnit`

#### `rem` <a id="rem"></a>

x rem y is the same as divide(x, y).remainder. See divide from EuclideanDomain.

- **Signature**: `(%, %) -> %`
- **From**: `EuclideanDomain`

#### `retract` <a id="retract"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L970)\]

##### `retract` : `% -> S`

retract(a) transforms a into an element of S if possible. Error: if a cannot be made into an element of S.

- **From**: `RetractableTo(S)`

##### `retract` : `% -> Integer`

Operation defined in WSAPReal.

##### `retract` : `% -> Fraction(Integer)`

Operation defined in WSAPReal.

#### `retractIfCan` <a id="retractifcan"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L967)\]

##### `retractIfCan` : `% -> Union(S,"failed")`

retractIfCan(a) transforms a into an element of S if possible. Returns "failed" if a cannot be made into an element of S.

- **From**: `RetractableTo(S)`

##### `retractIfCan` : `% -> Union(Integer,"failed")`

Operation defined in WSAPReal.

##### `retractIfCan` : `% -> Union(Fraction(Integer),"failed")`

Operation defined in WSAPReal.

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

#### `round` <a id="round"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L955)\]

round x computes the integer closest to x.

- **Signature**: `% -> %`
- **From**: `RealNumberSystem`

#### `sample` <a id="sample"></a>

Where: minix : Integer dim : NonNegativeInteger R : CommutativeRing sample yields a value of type %

- **Signature**: `() -> %`
- **From**: `MagmaWithUnit`

#### `sec` <a id="sec"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L998)\]

sec(x) returns the secant of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `sech` <a id="sech"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1023)\]

sech(x) returns the hyperbolic secant of x.

- **Signature**: `% -> %`
- **From**: `HyperbolicFunctionCategory`

#### `sign` <a id="sign"></a>

##### `sign` : `% -> Integer`

Where: R : WSNumber sign(x) is 1 if x is positive, -1 if x is negative, 0 if x equals 0.

- **From**: `OrderedSet`

##### `sign` : `% -> Integer if % has SETCATZ`

Operation defined in WSAPReal.

#### `sin` <a id="sin"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L995)\]

Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTypeCategory sin(x) returns the sine of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `sinc` <a id="sinc"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L860)\]

sinc(x) computes the unnormalized sinc of x, sin(x)/x and 0 if x = 0.

- **Signature**: `% -> %`

#### `sinh` <a id="sinh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1020)\]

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

#### `sqrt` <a id="sqrt"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L979)\]

Where: p : PositiveInteger sqrt(x) returns the square root of x. The branch cut lies along the negative real axis, continuous with quadrant II.

- **Signature**: `% -> %`
- **From**: `RadicalCategory`

#### `squareFree` <a id="squarefree"></a>

Where: R : Join(SemiRng,AbelianMonoid) E : OrderedAbelianMonoidSup VarSet : OrderedSet squareFree(x) returns the square-free factorization of x such that the factors are pairwise relatively prime and each has multiple prime factors.

- **Signature**: `% -> Factored(%)`
- **From**: `UniqueFactorizationDomain`

#### `squareFreePart` <a id="squarefreepart"></a>

Where: R : Join(SemiRng,AbelianMonoid) E : OrderedAbelianMonoidSup VarSet : OrderedSet squareFreePart(x) returns a product of prime factors of x each taken with multiplicity one.

- **Signature**: `% -> %`
- **From**: `UniqueFactorizationDomain`

#### `string` <a id="string"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1063)\]

Where: Str : SetCategory Sym : SetCategory Int : SetCategory Flt : SetCategory string(jt) returns the string representation of jt.

- **Signature**: `% -> String`
- **From**: [`JLType`](JLType.md)

#### `subtractIfCan` <a id="subtractifcan"></a>

subtractIfCan(x, y) returns an element z such that z+y=x or "failed" if no such element exists.

- **Signature**: `(%, %) -> Union(%,"failed")`
- **From**: `CancellationAbelianMonoid`

#### `tan` <a id="tan"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L997)\]

Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTypeCategory tan(x) returns the tangent of x.

- **Signature**: `% -> %`
- **From**: `TrigonometricFunctionCategory`

#### `tanh` <a id="tanh"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1022)\]

Where: basicSymbols : List(Symbol) subscriptedSymbols : List(Symbol) R : FortranMachineTypeCategory tanh(x) returns the hyperbolic tangent of x.

- **Signature**: `% -> %`
- **From**: `HyperbolicFunctionCategory`

#### `toString` <a id="tostring"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L1065)\]

##### `toString` : `% -> String`

toString(x) returns the string representation of x.

- **From**: `FloatingPointSystem`

##### `toString` : `(%, NonNegativeInteger) -> String`

toString(x, n) returns a string representation of x truncated to n decimal digits.

- **From**: `FloatingPointSystem`

#### `truncate` <a id="truncate"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L966)\]

truncate x returns the integer between x and 0 closest to x.

- **Signature**: `% -> %`
- **From**: `RealNumberSystem`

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

#### `urand01` <a id="urand01"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L851)\]

urand01() returns a uniformly distributed random number in the range 0..1.

- **Signature**: `() -> %`

#### `wholePart` <a id="wholepart"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L964)\]

Where: S : IntegralDomain wholePart x returns the integer part of x.

- **Signature**: `% -> Integer`
- **From**: `RealNumberSystem`

#### `zero?` <a id="zero"></a> &nbsp; \[[source](https://github.com/gvanuxem/jlfricas/blob/master/src/algebra/jws.spad#L983)\]

Where: F : Field Expon : OrderedAbelianMonoidSup VarSet : OrderedSet DPoly : PolynomialCategory(F,Expon,VarSet) zero?(x) tests if x is equal to 0.

- **Signature**: `% -> Boolean`
- **From**: `SetWithZero`

#### `~=` <a id="op-neq"></a>

Operation defined in WSAPReal.

- **Signature**: `(%, %) -> Boolean`

---

[Back to Index](../index.md)
