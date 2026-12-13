#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.input
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends RTSPlayerGameInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSPlayerLeftGameInputProcessor <: JObject
    RTSPlayerLeftGameInputProcessor() = new()
end


function initFieldsRTSPlayerLeftGameInputProcessor(this::RTSPlayerLeftGameInputProcessor)
    nothing
end


function initRTSPlayerLeftGameInputProcessor(this::RTSPlayerLeftGameInputProcessor, rtsPlayerGameInput::jOverloadType(:RTSPlayerGameInput))
        jInitBase(:RTSPlayerGameInputProcessor, this, rtsPlayerGameInput)
        nothing
end

function newRTSPlayerLeftGameInputProcessor(rtsPlayerGameInput::jOverloadType(:RTSPlayerGameInput))
    initializeJavaClass(RTSPlayerLeftGameInputProcessor)
    this = RTSPlayerLeftGameInputProcessor()
    initRTSPlayerLeftGameInputProcessor(this, rtsPlayerGameInput)
    this
end


function processEvent(this::RTSPlayerLeftGameInputProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        AllBinary.left(this.rtsPlayerGameInput)
        nothing
end

