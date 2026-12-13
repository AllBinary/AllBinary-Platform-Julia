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
mutable struct SelectedRTSLayersPlayerUpgradeGameInputProcessor <: JObject
    SelectedRTSLayersPlayerUpgradeGameInputProcessor() = new()
end


function initFieldsSelectedRTSLayersPlayerUpgradeGameInputProcessor(this::SelectedRTSLayersPlayerUpgradeGameInputProcessor)
    nothing
end


function initSelectedRTSLayersPlayerUpgradeGameInputProcessor(this::SelectedRTSLayersPlayerUpgradeGameInputProcessor, selectedRTSLayersPlayerGameInput::jOverloadType(:SelectedRTSLayersPlayerGameInput))
        jInitBase(:SelectedRTSLayersPlayerGameInputProcessor, this, selectedRTSLayersPlayerGameInput)
        nothing
end

function newSelectedRTSLayersPlayerUpgradeGameInputProcessor(selectedRTSLayersPlayerGameInput::jOverloadType(:SelectedRTSLayersPlayerGameInput))
    initializeJavaClass(SelectedRTSLayersPlayerUpgradeGameInputProcessor)
    this = SelectedRTSLayersPlayerUpgradeGameInputProcessor()
    initSelectedRTSLayersPlayerUpgradeGameInputProcessor(this, selectedRTSLayersPlayerGameInput)
    this
end


function processEvent(this::SelectedRTSLayersPlayerUpgradeGameInputProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
        AllBinary.upgrade(this.selectedRTSLayersPlayerGameInput)
        nothing
end

