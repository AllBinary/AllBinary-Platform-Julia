#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital
# java-import org.allbinary.game.ag.layer.hud.basic.NumberStringHud

# extends Capital: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HudCapital <: JObject
    capitalGraphic_pHudCapital::Any
    HudCapital() = new(nothing)
end


function initFieldsHudCapital(this::HudCapital)
    
    nothing
end


function initHudCapital(this::HudCapital, moneyGraphic::jOverloadType(:NumberStringHud))
        jInitBase(:Capital, this)
        initFieldsHudCapital(this)
        this.capitalGraphic_pHudCapital = moneyGraphic
        nothing
end

function newHudCapital(moneyGraphic::jOverloadType(:NumberStringHud))
    initializeJavaClass(HudCapital)
    this = HudCapital()
    initHudCapital(this, moneyGraphic)
    this
end


function removeMoney(this::HudCapital, points)
        jSuperInvoke(AllBinary.removeMoney, Capital, this, points)
        AllBinary.reduce(this.capitalGraphic_pHudCapital, points)
        nothing
end


function getTotalMoney(this::HudCapital)
        return AllBinary.get(this.capitalGraphic_pHudCapital)
end


function addMoney(this::HudCapital, points)
        jSuperInvoke(AllBinary.addMoney, Capital, this, points)
        AllBinary.add(this.capitalGraphic_pHudCapital, points)
        nothing
end

