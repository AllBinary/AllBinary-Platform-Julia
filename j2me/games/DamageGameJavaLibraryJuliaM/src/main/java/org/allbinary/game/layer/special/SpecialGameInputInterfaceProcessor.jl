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
# package org.allbinary.game.layer.special
# java-import org.allbinary.game.input.GameInputProcessor

# extends GameInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SpecialGameInputInterfaceProcessor <: JObject
    specialGameInputInterface::Any
    SpecialGameInputInterfaceProcessor() = new(nothing)
end


function initFieldsSpecialGameInputInterfaceProcessor(this::SpecialGameInputInterfaceProcessor)
    
    nothing
end


function initSpecialGameInputInterfaceProcessor(this::SpecialGameInputInterfaceProcessor, collidableDestroyableDamageableLayer::jOverloadType(:SpecialGameInputInterface))
        jInitBase(:GameInputProcessor, this)
        initFieldsSpecialGameInputInterfaceProcessor(this)
        this.specialGameInputInterface = collidableDestroyableDamageableLayer
        nothing
end

function newSpecialGameInputInterfaceProcessor(collidableDestroyableDamageableLayer::jOverloadType(:SpecialGameInputInterface))
    initializeJavaClass(SpecialGameInputInterfaceProcessor)
    this = SpecialGameInputInterfaceProcessor()
    initSpecialGameInputInterfaceProcessor(this, collidableDestroyableDamageableLayer)
    this
end

