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
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.layer.LayerProcessor

# extends LayerProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GameInputLayerProcessor <: JObject
    GameInputLayerProcessor() = new()
end


function initFieldsGameInputLayerProcessor(this::GameInputLayerProcessor)
    nothing
end


function initGameInputLayerProcessor(this::GameInputLayerProcessor)
        jInitBase(:LayerProcessor, this, AllBinary.newGameInputLayerManager())
        nothing
end

function newGameInputLayerProcessor()
    initializeJavaClass(GameInputLayerProcessor)
    this = GameInputLayerProcessor()
    initGameInputLayerProcessor(this)
    this
end


function processAt(this::GameInputLayerProcessor, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager), layerInterface::jOverloadType(:AllBinaryLayer), index)
        local gameInputInterface = (layerInterface)
        AllBinary.processInput(gameInputInterface, allBinaryLayerManager)
        nothing
end


function isProcessorLayer(this::GameInputLayerProcessor, layerInterface::jOverloadType(:AllBinaryLayer))
        if AllBinary.implmentsGameInputInterface(layerInterface)
            return true
        else
            return false
        end
end

