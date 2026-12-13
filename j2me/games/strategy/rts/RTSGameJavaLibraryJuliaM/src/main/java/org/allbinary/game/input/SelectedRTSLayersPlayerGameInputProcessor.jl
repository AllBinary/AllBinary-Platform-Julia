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
mutable struct SelectedRTSLayersPlayerGameInputProcessor <: JObject
    selectedRTSLayersPlayerGameInput::Any
    SelectedRTSLayersPlayerGameInputProcessor() = new(nothing)
end


function initFieldsSelectedRTSLayersPlayerGameInputProcessor(this::SelectedRTSLayersPlayerGameInputProcessor)
    
    nothing
end


function initSelectedRTSLayersPlayerGameInputProcessor(this::SelectedRTSLayersPlayerGameInputProcessor, selectedRTSLayersPlayerGameInput::jOverloadType(:SelectedRTSLayersPlayerGameInput))
        jInitBase(:GameInputProcessor, this)
        initFieldsSelectedRTSLayersPlayerGameInputProcessor(this)
        this.selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput
        nothing
end

function newSelectedRTSLayersPlayerGameInputProcessor(selectedRTSLayersPlayerGameInput::jOverloadType(:SelectedRTSLayersPlayerGameInput))
    initializeJavaClass(SelectedRTSLayersPlayerGameInputProcessor)
    this = SelectedRTSLayersPlayerGameInputProcessor()
    initSelectedRTSLayersPlayerGameInputProcessor(this, selectedRTSLayersPlayerGameInput)
    this
end

