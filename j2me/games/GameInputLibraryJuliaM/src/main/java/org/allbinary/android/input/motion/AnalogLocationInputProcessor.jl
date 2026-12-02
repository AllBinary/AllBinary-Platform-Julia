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
# package org.allbinary.android.input.motion
# java-import org.allbinary.game.input.analog.AnalogLocationInput
# java-import org.allbinary.layer.AllBinaryLayerManager

mutable struct AnalogLocationInputProcessor <: JObject
    AnalogLocationInputProcessor() = new()
end


function initFieldsAnalogLocationInputProcessor(this::AnalogLocationInputProcessor)
    nothing
end

function initAnalogLocationInputProcessor(this::AnalogLocationInputProcessor)
    initFieldsAnalogLocationInputProcessor(this)
end

function newAnalogLocationInputProcessor()
    this = AnalogLocationInputProcessor()
    initAnalogLocationInputProcessor(this)
    this
end


function process(this::AnalogLocationInputProcessor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), analogLocationInput::jOverloadType(:AnalogLocationInput))
        nothing
        nothing
end

