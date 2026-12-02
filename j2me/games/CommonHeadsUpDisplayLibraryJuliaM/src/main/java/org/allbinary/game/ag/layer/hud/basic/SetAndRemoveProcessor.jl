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
# package org.allbinary.game.ag.layer.hud.basic
# java-import org.allbinary.canvas.Processor

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SetAndRemoveProcessor <: JObject
    updateMeasurementProcessor::Any
    SetAndRemoveProcessor() = new(nothing)
end


function initFieldsSetAndRemoveProcessor(this::SetAndRemoveProcessor)
    
    nothing
end


function initSetAndRemoveProcessor(this::SetAndRemoveProcessor, updateMeasurementProcessor::jOverloadType(:PlayerGameNotificationHud))
        jInitBase(:Processor, this)
        initFieldsSetAndRemoveProcessor(this)
        this.updateMeasurementProcessor = updateMeasurementProcessor
        nothing
end

function newSetAndRemoveProcessor(updateMeasurementProcessor::jOverloadType(:PlayerGameNotificationHud))
    initializeJavaClass(SetAndRemoveProcessor)
    this = SetAndRemoveProcessor()
    initSetAndRemoveProcessor(this, updateMeasurementProcessor)
    this
end


function process(this::SetAndRemoveProcessor)
        AllBinary.setAndRemoveProcess(this.updateMeasurementProcessor)
        nothing
end

