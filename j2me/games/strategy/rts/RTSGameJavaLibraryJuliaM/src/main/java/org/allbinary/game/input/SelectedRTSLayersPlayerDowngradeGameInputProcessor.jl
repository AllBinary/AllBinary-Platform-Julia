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

# extends SelectedRTSLayersPlayerGameInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SelectedRTSLayersPlayerDowngradeGameInputProcessor <: JObject
    SelectedRTSLayersPlayerDowngradeGameInputProcessor() = new()
end


function initFieldsSelectedRTSLayersPlayerDowngradeGameInputProcessor(this::SelectedRTSLayersPlayerDowngradeGameInputProcessor)
    nothing
end


function initSelectedRTSLayersPlayerDowngradeGameInputProcessor(this::SelectedRTSLayersPlayerDowngradeGameInputProcessor, selectedRTSLayersPlayerGameInput::jOverloadType(:SelectedRTSLayersPlayerGameInput))
        jInitBase(:SelectedRTSLayersPlayerGameInputProcessor, this, selectedRTSLayersPlayerGameInput)
        nothing
end

function newSelectedRTSLayersPlayerDowngradeGameInputProcessor(selectedRTSLayersPlayerGameInput::jOverloadType(:SelectedRTSLayersPlayerGameInput))
    initializeJavaClass(SelectedRTSLayersPlayerDowngradeGameInputProcessor)
    this = SelectedRTSLayersPlayerDowngradeGameInputProcessor()
    initSelectedRTSLayersPlayerDowngradeGameInputProcessor(this, selectedRTSLayersPlayerGameInput)
    this
end


function processEvent(this::SelectedRTSLayersPlayerDowngradeGameInputProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        AllBinary.downgrade(this.selectedRTSLayersPlayerGameInput)
        nothing
end

