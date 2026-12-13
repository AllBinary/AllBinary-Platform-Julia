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
mutable struct RTSPlayerRightGameInputProcessor <: JObject
    RTSPlayerRightGameInputProcessor() = new()
end


function initFieldsRTSPlayerRightGameInputProcessor(this::RTSPlayerRightGameInputProcessor)
    nothing
end


function initRTSPlayerRightGameInputProcessor(this::RTSPlayerRightGameInputProcessor, rtsPlayerGameInput::jOverloadType(:RTSPlayerGameInput))
        jInitBase(:RTSPlayerGameInputProcessor, this, rtsPlayerGameInput)
        nothing
end

function newRTSPlayerRightGameInputProcessor(rtsPlayerGameInput::jOverloadType(:RTSPlayerGameInput))
    initializeJavaClass(RTSPlayerRightGameInputProcessor)
    this = RTSPlayerRightGameInputProcessor()
    initRTSPlayerRightGameInputProcessor(this, rtsPlayerGameInput)
    this
end


function processEvent(this::RTSPlayerRightGameInputProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        AllBinary.right(this.rtsPlayerGameInput)
        nothing
end

