#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

# extends GameInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UnitGameInputProcessor <: JObject
    unitLayer::Any
    UnitGameInputProcessor() = new()
end


function initFieldsUnitGameInputProcessor(this::UnitGameInputProcessor)
    this.unitLayer = nothing
    
    nothing
end


function initUnitGameInputProcessor(this::UnitGameInputProcessor, unitLayer)
        initGameInputProcessor(this)
        initFieldsUnitGameInputProcessor(this)
        this.unitLayer = unitLayer
        nothing
end

function newUnitGameInputProcessor(unitLayer)
    this = UnitGameInputProcessor()
    initUnitGameInputProcessor(this, unitLayer)
    this
end

