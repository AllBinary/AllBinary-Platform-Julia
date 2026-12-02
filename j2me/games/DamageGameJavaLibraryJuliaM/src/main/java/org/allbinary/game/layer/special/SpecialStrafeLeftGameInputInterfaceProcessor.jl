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
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends SpecialGameInputInterfaceProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SpecialStrafeLeftGameInputInterfaceProcessor <: JObject
    SpecialStrafeLeftGameInputInterfaceProcessor() = new()
end


function initFieldsSpecialStrafeLeftGameInputInterfaceProcessor(this::SpecialStrafeLeftGameInputInterfaceProcessor)
    nothing
end


function initSpecialStrafeLeftGameInputInterfaceProcessor(this::SpecialStrafeLeftGameInputInterfaceProcessor, collidableDestroyableDamageableLayer::jOverloadType(:SpecialGameInputInterface))
        jInitBase(:SpecialGameInputInterfaceProcessor, this, collidableDestroyableDamageableLayer)
        nothing
end

function newSpecialStrafeLeftGameInputInterfaceProcessor(collidableDestroyableDamageableLayer::jOverloadType(:SpecialGameInputInterface))
    initializeJavaClass(SpecialStrafeLeftGameInputInterfaceProcessor)
    this = SpecialStrafeLeftGameInputInterfaceProcessor()
    initSpecialStrafeLeftGameInputInterfaceProcessor(this, collidableDestroyableDamageableLayer)
    this
end


function processEvent(this::SpecialStrafeLeftGameInputInterfaceProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        AllBinary.strafeLeft(this.specialGameInputInterface)
        nothing
end

