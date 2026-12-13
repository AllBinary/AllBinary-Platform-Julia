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

# extends GameInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSPlayerGameInputProcessor <: JObject
    rtsPlayerGameInput::Any
    RTSPlayerGameInputProcessor() = new(nothing)
end


function initFieldsRTSPlayerGameInputProcessor(this::RTSPlayerGameInputProcessor)
    
    nothing
end


function initRTSPlayerGameInputProcessor(this::RTSPlayerGameInputProcessor, rtsPlayerGameInput::jOverloadType(:RTSPlayerGameInput))
        jInitBase(:GameInputProcessor, this)
        initFieldsRTSPlayerGameInputProcessor(this)
        this.rtsPlayerGameInput = rtsPlayerGameInput
        nothing
end

function newRTSPlayerGameInputProcessor(rtsPlayerGameInput::jOverloadType(:RTSPlayerGameInput))
    initializeJavaClass(RTSPlayerGameInputProcessor)
    this = RTSPlayerGameInputProcessor()
    initRTSPlayerGameInputProcessor(this, rtsPlayerGameInput)
    this
end

