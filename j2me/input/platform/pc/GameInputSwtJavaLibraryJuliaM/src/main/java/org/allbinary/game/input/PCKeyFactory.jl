#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.input
# java-import org.allbinary.math.PositionStrings
# java-import org.allbinary.string.CommonPhoneStrings
# java-import org.allbinary.string.CommonSeps

mutable struct PCKeyFactory <: JObject
    UNKNOWN::Any
    ENTER::Any
    _A::Any
    _B::Any
    _C::Any
    _D::Any
    _E::Any
    _F::Any
    _G::Any
    _H::Any
    _I::Any
    _J::Any
    _K::Any
    _L::Any
    _M::Any
    _N::Any
    _O::Any
    _P::Any
    _Q::Any
    _R::Any
    _S::Any
    _T::Any
    _U::Any
    _V::Any
    _W::Any
    _X::Any
    _Y::Any
    _Z::Any
    a::Any
    b::Any
    c::Any
    d::Any
    e::Any
    f::Any
    g::Any
    h::Any
    i::Any
    j::Any
    k::Any
    l::Any
    m::Any
    n::Any
    o::Any
    p::Any
    q::Any
    r::Any
    s::Any
    t::Any
    u::Any
    v::Any
    w::Any
    x::Any
    y::Any
    z::Any
    ZERO::Any
    ONE::Any
    TWO::Any
    THREE::Any
    FOUR::Any
    FIVE::Any
    SIX::Any
    SEVEN::Any
    EIGHT::Any
    NINE::Any
    DPAD_UP::Any
    DPAD_DOWN::Any
    DPAD_LEFT::Any
    DPAD_RIGHT::Any
    DPAD_UP2::Any
    DPAD_DOWN2::Any
    DPAD_LEFT2::Any
    DPAD_RIGHT2::Any
    COMMA::Any
    SPACE::Any
    DEL::Any
    STAR::Any
    QUESTION::Any
    PERIOD::Any
    ESCAPE::Any
    BACK_SPACE::Any
    PCKeyFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const PCKeyFactory_SINGLETONValue = Ref{Any}(nothing)
const PCKeyFactory_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{PCKeyFactory})
    if !PCKeyFactory_SINGLETONSet[]
        PCKeyFactory_SINGLETONSet[] = true
        PCKeyFactory_SINGLETONValue[] = AllBinary.newPCKeyFactory()
    end
    PCKeyFactory_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{PCKeyFactory}, value)
    PCKeyFactory_SINGLETONSet[] = true
    PCKeyFactory_SINGLETONValue[] = value
end

function initFieldsPCKeyFactory(this::PCKeyFactory)
    this.UNKNOWN = AllBinary.newPCGameKey((254 % Int32), "UNKNOWN")
    this.ENTER = AllBinary.newPCGameKey((13 % Int32), "Enter")
    this._A = AllBinary.newPCGameKey((65 % Int32), "A")
    this._B = AllBinary.newPCGameKey((66 % Int32), "B")
    this._C = AllBinary.newPCGameKey((67 % Int32), "C")
    this._D = AllBinary.newPCGameKey((68 % Int32), "D")
    this._E = AllBinary.newPCGameKey((69 % Int32), "E")
    this._F = AllBinary.newPCGameKey((70 % Int32), "F")
    this._G = AllBinary.newPCGameKey((71 % Int32), "G")
    this._H = AllBinary.newPCGameKey((72 % Int32), "H")
    this._I = AllBinary.newPCGameKey((73 % Int32), "I")
    this._J = AllBinary.newPCGameKey((74 % Int32), "J")
    this._K = AllBinary.newPCGameKey((75 % Int32), "K")
    this._L = AllBinary.newPCGameKey((76 % Int32), "L")
    this._M = AllBinary.newPCGameKey((77 % Int32), "M")
    this._N = AllBinary.newPCGameKey((78 % Int32), "N")
    this._O = AllBinary.newPCGameKey((79 % Int32), "O")
    this._P = AllBinary.newPCGameKey((80 % Int32), "P")
    this._Q = AllBinary.newPCGameKey((81 % Int32), "Q")
    this._R = AllBinary.newPCGameKey((82 % Int32), "R")
    this._S = AllBinary.newPCGameKey((83 % Int32), "S")
    this._T = AllBinary.newPCGameKey((84 % Int32), "T")
    this._U = AllBinary.newPCGameKey((85 % Int32), "U")
    this._V = AllBinary.newPCGameKey((86 % Int32), "V")
    this._W = AllBinary.newPCGameKey((87 % Int32), "W")
    this._X = AllBinary.newPCGameKey((88 % Int32), "X")
    this._Y = AllBinary.newPCGameKey((89 % Int32), "Y")
    this._Z = AllBinary.newPCGameKey((90 % Int32), "Z")
    this.a = AllBinary.newPCGameKey((97 % Int32), "a")
    this.b = AllBinary.newPCGameKey((98 % Int32), "b")
    this.c = AllBinary.newPCGameKey((99 % Int32), "c")
    this.d = AllBinary.newPCGameKey((100 % Int32), "d")
    this.e = AllBinary.newPCGameKey((101 % Int32), "e")
    this.f = AllBinary.newPCGameKey((102 % Int32), "f")
    this.g = AllBinary.newPCGameKey((103 % Int32), "g")
    this.h = AllBinary.newPCGameKey((104 % Int32), "h")
    this.i = AllBinary.newPCGameKey((105 % Int32), "i")
    this.j = AllBinary.newPCGameKey((106 % Int32), "j")
    this.k = AllBinary.newPCGameKey((107 % Int32), "k")
    this.l = AllBinary.newPCGameKey((108 % Int32), "l")
    this.m = AllBinary.newPCGameKey((109 % Int32), "m")
    this.n = AllBinary.newPCGameKey((110 % Int32), "n")
    this.o = AllBinary.newPCGameKey((111 % Int32), "o")
    this.p = AllBinary.newPCGameKey((112 % Int32), "p")
    this.q = AllBinary.newPCGameKey((113 % Int32), "q")
    this.r = AllBinary.newPCGameKey((114 % Int32), "r")
    this.s = AllBinary.newPCGameKey((115 % Int32), "s")
    this.t = AllBinary.newPCGameKey((116 % Int32), "t")
    this.u = AllBinary.newPCGameKey((117 % Int32), "u")
    this.v = AllBinary.newPCGameKey((118 % Int32), "v")
    this.w = AllBinary.newPCGameKey((119 % Int32), "w")
    this.x = AllBinary.newPCGameKey((120 % Int32), AllBinary.getInstance(PositionStrings).X)
    this.y = AllBinary.newPCGameKey((121 % Int32), AllBinary.getInstance(PositionStrings).Y)
    this.z = AllBinary.newPCGameKey((122 % Int32), "z")
    this.ZERO = AllBinary.newPCGameKey((48 % Int32), AllBinary.getInstance(CommonPhoneStrings).ZERO)
    this.ONE = AllBinary.newPCGameKey((49 % Int32), AllBinary.getInstance(CommonPhoneStrings).ONE)
    this.TWO = AllBinary.newPCGameKey((50 % Int32), AllBinary.getInstance(CommonPhoneStrings).TWO)
    this.THREE = AllBinary.newPCGameKey((51 % Int32), AllBinary.getInstance(CommonPhoneStrings).THREE)
    this.FOUR = AllBinary.newPCGameKey((52 % Int32), AllBinary.getInstance(CommonPhoneStrings).FOUR)
    this.FIVE = AllBinary.newPCGameKey((53 % Int32), AllBinary.getInstance(CommonPhoneStrings).FIVE)
    this.SIX = AllBinary.newPCGameKey((54 % Int32), AllBinary.getInstance(CommonPhoneStrings).SIX)
    this.SEVEN = AllBinary.newPCGameKey((55 % Int32), AllBinary.getInstance(CommonPhoneStrings).SEVEN)
    this.EIGHT = AllBinary.newPCGameKey((56 % Int32), AllBinary.getInstance(CommonPhoneStrings).EIGHT)
    this.NINE = AllBinary.newPCGameKey((57 % Int32), AllBinary.getInstance(CommonPhoneStrings).NINE)
    this.DPAD_UP = AllBinary.newPCGameKey((38 % Int32), AllBinary.getInstance(CommonPhoneStrings).UP)
    this.DPAD_DOWN = AllBinary.newPCGameKey((40 % Int32), AllBinary.getInstance(CommonPhoneStrings).DOWN)
    this.DPAD_LEFT = AllBinary.newPCGameKey((37 % Int32), AllBinary.getInstance(CommonPhoneStrings).LEFT)
    this.DPAD_RIGHT = AllBinary.newPCGameKey((39 % Int32), AllBinary.getInstance(CommonPhoneStrings).RIGHT)
    this.DPAD_UP2 = this.DPAD_UP
    this.DPAD_DOWN2 = this.DPAD_DOWN
    this.DPAD_LEFT2 = this.DPAD_LEFT
    this.DPAD_RIGHT2 = this.DPAD_RIGHT
    this.COMMA = AllBinary.newPCGameKey((44 % Int32), "COMMA")
    this.SPACE = AllBinary.newPCGameKey((32 % Int32), "SPACE")
    this.DEL = AllBinary.newPCGameKey((46 % Int32), "DEL")
    this.STAR = AllBinary.newPCGameKey((42 % Int32), AllBinary.getInstance(CommonPhoneStrings).STAR)
    this.QUESTION = AllBinary.newPCGameKey((47 % Int32), "?")
    this.PERIOD = AllBinary.newPCGameKey((46 % Int32), AllBinary.getInstance(CommonSeps).PERIOD)
    this.ESCAPE = AllBinary.newPCGameKey((27 % Int32), "Esc")
    this.BACK_SPACE = AllBinary.newPCGameKey((8 % Int32), "Backspace")
    nothing
end

function initPCKeyFactory(this::PCKeyFactory)
    initFieldsPCKeyFactory(this)
end

function newPCKeyFactory()
    this = PCKeyFactory()
    initPCKeyFactory(this)
    this
end


function getInstance(::Type{PCKeyFactory})
        return staticGet_SINGLETON(PCKeyFactory)
end


function isSubmission(this::PCKeyFactory, input::jOverloadType(:Input))
        if input === this.ENTER
            return true
        end
        return false
end


function isDelete(this::PCKeyFactory, input::jOverloadType(:Input))
        if input === this.DEL
            return true
        end
        return false
end


function isBackSpace(this::PCKeyFactory, input::jOverloadType(:Input))
        if input === this.BACK_SPACE
            return true
        end
        return false
end


function isUp(this::PCKeyFactory, input::jOverloadType(:Input))
        if input === this.DPAD_UP || input === this.DPAD_UP2
            return true
        end
        return false
end


function isDown(this::PCKeyFactory, input::jOverloadType(:Input))
        if input === this.DPAD_DOWN || input === this.DPAD_DOWN2
            return true
        end
        return false
end


function isLeft(this::PCKeyFactory, input::jOverloadType(:Input))
        if input === this.DPAD_LEFT || input === this.DPAD_LEFT2
            return true
        end
        return false
end


function isRight(this::PCKeyFactory, input::jOverloadType(:Input))
        if input === this.DPAD_RIGHT || input === this.DPAD_RIGHT2
            return true
        end
        return false
end


function isEnter(this::PCKeyFactory, input::jOverloadType(:Input))
        if input === this.ENTER
            return true
        end
        return false
end

