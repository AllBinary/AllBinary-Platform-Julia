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
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.string.CommonPhoneStrings

mutable struct GameKeyFactory <: JObject
    NONE::Any
    UP::Any
    DOWN::Any
    LEFT::Any
    RIGHT::Any
    KEY_POUND::Any
    KEY_STAR::Any
    KEY_NUM0::Any
    KEY_NUM1::Any
    KEY_NUM2::Any
    KEY_NUM3::Any
    KEY_NUM4::Any
    KEY_NUM5::Any
    KEY_NUM6::Any
    KEY_NUM7::Any
    KEY_NUM8::Any
    KEY_NUM9::Any
    GAME_A::Any
    GAME_B::Any
    GAME_C::Any
    GAME_D::Any
    FIRE::Any
    LEVEL_DOWN::Any
    LEVEL_UP::Any
    GameKeyFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const GameKeyFactory_instanceValue = Ref{Any}(nothing)
const GameKeyFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GameKeyFactory})
    if !GameKeyFactory_instanceSet[]
        GameKeyFactory_instanceSet[] = true
        GameKeyFactory_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    GameKeyFactory_instanceValue[]
end
function staticSet_instance(::Type{GameKeyFactory}, value)
    GameKeyFactory_instanceSet[] = true
    GameKeyFactory_instanceValue[] = value
end

function initFieldsGameKeyFactory(this::GameKeyFactory)
    this.NONE = AllBinary.newGameKey(AllBinary.getInstance(InputFactory).MAX - (1 % Int32), "None")
    this.UP = AllBinary.newGameKey(staticGet_UP(Canvas), AllBinary.getInstance(CommonPhoneStrings).UP)
    this.DOWN = AllBinary.newGameKey(staticGet_DOWN(Canvas), AllBinary.getInstance(CommonPhoneStrings).DOWN)
    this.LEFT = AllBinary.newGameKey(staticGet_LEFT(Canvas), AllBinary.getInstance(CommonPhoneStrings).LEFT)
    this.RIGHT = AllBinary.newGameKey(staticGet_RIGHT(Canvas), AllBinary.getInstance(CommonPhoneStrings).RIGHT)
    this.KEY_POUND = AllBinary.newGameKey(staticGet_KEY_POUND(Canvas), "POUND")
    this.KEY_STAR = AllBinary.newGameKey(staticGet_KEY_STAR(Canvas), "STAR")
    this.KEY_NUM0 = AllBinary.newGameKey(staticGet_KEY_NUM0(Canvas), AllBinary.getInstance(CommonPhoneStrings).ZERO)
    this.KEY_NUM1 = AllBinary.newGameKey(staticGet_KEY_NUM1(Canvas), AllBinary.getInstance(CommonPhoneStrings).ONE)
    this.KEY_NUM2 = AllBinary.newGameKey(staticGet_KEY_NUM2(Canvas), AllBinary.getInstance(CommonPhoneStrings).TWO)
    this.KEY_NUM3 = AllBinary.newGameKey(staticGet_KEY_NUM3(Canvas), AllBinary.getInstance(CommonPhoneStrings).THREE)
    this.KEY_NUM4 = AllBinary.newGameKey(staticGet_KEY_NUM4(Canvas), AllBinary.getInstance(CommonPhoneStrings).FOUR)
    this.KEY_NUM5 = AllBinary.newGameKey(staticGet_KEY_NUM5(Canvas), AllBinary.getInstance(CommonPhoneStrings).FIVE)
    this.KEY_NUM6 = AllBinary.newGameKey(staticGet_KEY_NUM6(Canvas), AllBinary.getInstance(CommonPhoneStrings).SIX)
    this.KEY_NUM7 = AllBinary.newGameKey(staticGet_KEY_NUM7(Canvas), AllBinary.getInstance(CommonPhoneStrings).SEVEN)
    this.KEY_NUM8 = AllBinary.newGameKey(staticGet_KEY_NUM8(Canvas), AllBinary.getInstance(CommonPhoneStrings).EIGHT)
    this.KEY_NUM9 = AllBinary.newGameKey(staticGet_KEY_NUM9(Canvas), AllBinary.getInstance(CommonPhoneStrings).NINE)
    this.GAME_A = AllBinary.newGameKey(staticGet_GAME_A(Canvas), "Game A")
    this.GAME_B = AllBinary.newGameKey(staticGet_GAME_B(Canvas), "Game B")
    this.GAME_C = AllBinary.newGameKey(staticGet_GAME_C(Canvas), "Game C")
    this.GAME_D = AllBinary.newGameKey(staticGet_GAME_D(Canvas), "Game D")
    this.FIRE = AllBinary.newGameKey(staticGet_FIRE(Canvas), AllBinary.getInstance(CommonPhoneStrings).FIRE)
    this.LEVEL_DOWN = AllBinary.newGameKey(jAdd(staticGet_KEY_NUM9(Canvas), (1 % Int32)), "Cheat Level Up")
    this.LEVEL_UP = AllBinary.newGameKey(jAdd(staticGet_KEY_NUM9(Canvas), (2 % Int32)), "Cheat Level Down")
    nothing
end

function initGameKeyFactory(this::GameKeyFactory)
    initFieldsGameKeyFactory(this)
end

function newGameKeyFactory()
    this = GameKeyFactory()
    initGameKeyFactory(this)
    this
end


function getInstance(::Type{GameKeyFactory})
        if staticGet_instance(GameKeyFactory) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(GameKeyFactory, AllBinary.newGameKeyFactory())
        end
        return (staticGet_instance(GameKeyFactory))
end

