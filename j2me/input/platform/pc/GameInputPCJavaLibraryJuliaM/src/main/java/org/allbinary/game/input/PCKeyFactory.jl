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
    keyEventWrapper::Any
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
    PCKeyFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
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
    this.keyEventWrapper = AllBinary.getInstance(ABKeyEventWrapper)
    this.UNKNOWN = AllBinary.newPCGameKey(this.keyEventWrapper.VK_UNDEFINED, "UNKNOWN")
    this.ENTER = AllBinary.newPCGameKey((5 % Int32), "Enter")
    this._A = AllBinary.newPCGameKey(this.keyEventWrapper.VK_A, "A")
    this._B = AllBinary.newPCGameKey(this.keyEventWrapper.VK_B, "B")
    this._C = AllBinary.newPCGameKey(this.keyEventWrapper.VK_C, "C")
    this._D = AllBinary.newPCGameKey(this.keyEventWrapper.VK_D, "D")
    this._E = AllBinary.newPCGameKey(this.keyEventWrapper.VK_E, "E")
    this._F = AllBinary.newPCGameKey(this.keyEventWrapper.VK_F, "F")
    this._G = AllBinary.newPCGameKey(this.keyEventWrapper.VK_G, "G")
    this._H = AllBinary.newPCGameKey(this.keyEventWrapper.VK_H, "H")
    this._I = AllBinary.newPCGameKey(this.keyEventWrapper.VK_I, "I")
    this._J = AllBinary.newPCGameKey(this.keyEventWrapper.VK_J, "J")
    this._K = AllBinary.newPCGameKey(this.keyEventWrapper.VK_K, "K")
    this._L = AllBinary.newPCGameKey(this.keyEventWrapper.VK_L, "L")
    this._M = AllBinary.newPCGameKey(this.keyEventWrapper.VK_M, "M")
    this._N = AllBinary.newPCGameKey(this.keyEventWrapper.VK_N, "N")
    this._O = AllBinary.newPCGameKey(this.keyEventWrapper.VK_O, "O")
    this._P = AllBinary.newPCGameKey(this.keyEventWrapper.VK_P, "P")
    this._Q = AllBinary.newPCGameKey(this.keyEventWrapper.VK_Q, "Q")
    this._R = AllBinary.newPCGameKey(this.keyEventWrapper.VK_R, "R")
    this._S = AllBinary.newPCGameKey(this.keyEventWrapper.VK_S, "S")
    this._T = AllBinary.newPCGameKey(this.keyEventWrapper.VK_T, "T")
    this._U = AllBinary.newPCGameKey(this.keyEventWrapper.VK_U, "U")
    this._V = AllBinary.newPCGameKey(this.keyEventWrapper.VK_V, "V")
    this._W = AllBinary.newPCGameKey(this.keyEventWrapper.VK_W, "W")
    this._X = AllBinary.newPCGameKey(this.keyEventWrapper.VK_X, "X")
    this._Y = AllBinary.newPCGameKey(this.keyEventWrapper.VK_Y, "Y")
    this._Z = AllBinary.newPCGameKey(this.keyEventWrapper.VK_Z, "Z")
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
    this.ZERO = AllBinary.newPCGameKey(this.keyEventWrapper.VK_0, AllBinary.getInstance(CommonPhoneStrings).ZERO)
    this.ONE = AllBinary.newPCGameKey(this.keyEventWrapper.VK_1, AllBinary.getInstance(CommonPhoneStrings).ONE)
    this.TWO = AllBinary.newPCGameKey(this.keyEventWrapper.VK_2, AllBinary.getInstance(CommonPhoneStrings).TWO)
    this.THREE = AllBinary.newPCGameKey(this.keyEventWrapper.VK_3, AllBinary.getInstance(CommonPhoneStrings).THREE)
    this.FOUR = AllBinary.newPCGameKey(this.keyEventWrapper.VK_4, AllBinary.getInstance(CommonPhoneStrings).FOUR)
    this.FIVE = AllBinary.newPCGameKey(this.keyEventWrapper.VK_5, AllBinary.getInstance(CommonPhoneStrings).FIVE)
    this.SIX = AllBinary.newPCGameKey(this.keyEventWrapper.VK_6, AllBinary.getInstance(CommonPhoneStrings).SIX)
    this.SEVEN = AllBinary.newPCGameKey(this.keyEventWrapper.VK_7, AllBinary.getInstance(CommonPhoneStrings).SEVEN)
    this.EIGHT = AllBinary.newPCGameKey(this.keyEventWrapper.VK_8, AllBinary.getInstance(CommonPhoneStrings).EIGHT)
    this.NINE = AllBinary.newPCGameKey(this.keyEventWrapper.VK_9, AllBinary.getInstance(CommonPhoneStrings).NINE)
    this.DPAD_UP = AllBinary.newPCGameKey(this.keyEventWrapper.VK_UP, AllBinary.getInstance(CommonPhoneStrings).UP)
    this.DPAD_DOWN = AllBinary.newPCGameKey(this.keyEventWrapper.VK_DOWN, AllBinary.getInstance(CommonPhoneStrings).DOWN)
    this.DPAD_LEFT = AllBinary.newPCGameKey(this.keyEventWrapper.VK_LEFT, AllBinary.getInstance(CommonPhoneStrings).LEFT)
    this.DPAD_RIGHT = AllBinary.newPCGameKey(this.keyEventWrapper.VK_RIGHT, AllBinary.getInstance(CommonPhoneStrings).RIGHT)
    this.DPAD_UP2 = this.DPAD_UP
    this.DPAD_DOWN2 = this.DPAD_DOWN
    this.DPAD_LEFT2 = this.DPAD_LEFT
    this.DPAD_RIGHT2 = this.DPAD_RIGHT
    this.COMMA = AllBinary.newPCGameKey(this.keyEventWrapper.VK_COMMA, "COMMA")
    this.SPACE = AllBinary.newPCGameKey(this.keyEventWrapper.VK_SPACE, "SPACE")
    this.DEL = AllBinary.newPCGameKey(this.keyEventWrapper.VK_DELETE, "DEL")
    this.STAR = AllBinary.newPCGameKey((42 % Int32), AllBinary.getInstance(CommonPhoneStrings).STAR)
    this.QUESTION = AllBinary.newPCGameKey((47 % Int32), "?")
    this.PERIOD = AllBinary.newPCGameKey(this.keyEventWrapper.VK_PERIOD, AllBinary.getInstance(CommonSeps).PERIOD)
    this.ESCAPE = AllBinary.newPCGameKey(this.keyEventWrapper.VK_ESCAPE, "Esc")
    this.BACK_SPACE = AllBinary.newPCGameKey(this.keyEventWrapper.VK_BACK_SPACE, "Backspace")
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

