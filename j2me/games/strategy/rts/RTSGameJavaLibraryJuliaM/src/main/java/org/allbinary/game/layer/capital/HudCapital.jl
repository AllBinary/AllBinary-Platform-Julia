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

# extends Capital: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HudCapital <: JObject
    capitalGraphic::Any
    HudCapital() = new()
end


function initFieldsHudCapital(this::HudCapital)
    this.capitalGraphic = nothing
    
    nothing
end


function initHudCapital(this::HudCapital, moneyGraphic)
        initCapital(this)
        initFieldsHudCapital(this)
        this.capitalGraphic = moneyGraphic
        nothing
end

function newHudCapital(moneyGraphic)
    this = HudCapital()
    initHudCapital(this, moneyGraphic)
    this
end


function removeMoney(this::HudCapital, points)
        AllBinary.removeMoney(this, points)
        AllBinary.reduce(this.capitalGraphic, points)
        nothing
end


function getTotalMoney(this::HudCapital)
        return AllBinary.get(this.capitalGraphic)
end


function addMoney(this::HudCapital, points)
        AllBinary.addMoney(this, points)
        AllBinary.add(this.capitalGraphic, points)
        nothing
end

