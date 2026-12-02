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
# java-import org.allbinary.game.input.analog.AnalogLocationInputFactory
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends AnalogControllerVisitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SingleAnalogControllerVisitor <: JObject
    playerInputId::Int32
    SingleAnalogControllerVisitor() = new(Int32(0))
end


function initFieldsSingleAnalogControllerVisitor(this::SingleAnalogControllerVisitor)
    
    nothing
end


function initSingleAnalogControllerVisitor(this::SingleAnalogControllerVisitor, playerInputId)
        jInitBase(:AnalogControllerVisitor, this)
        initFieldsSingleAnalogControllerVisitor(this)
        this.playerInputId = playerInputId
        nothing
end

function newSingleAnalogControllerVisitor(playerInputId)
    initializeJavaClass(SingleAnalogControllerVisitor)
    this = SingleAnalogControllerVisitor()
    initSingleAnalogControllerVisitor(this, playerInputId)
    this
end


function process(this::SingleAnalogControllerVisitor, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), analogLocationInputProcessor::jOverloadType(:AnalogLocationInputProcessor))
        local analogLocationInput = AllBinary.getInstanceForPlayer(AllBinary.getInstance(AnalogLocationInputFactory), this.playerInputId)
        AllBinary.process(analogLocationInputProcessor, allbinaryLayerManager, analogLocationInput)
        nothing
end

