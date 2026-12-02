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
# package org.allbinary.game.ag.ai
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.game.ai.BasicAI
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends BasicAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SpinnerAI <: JObject
    isEven::Bool
    direction::Any
    SpinnerAI() = new(false, nothing)
end


function initFieldsSpinnerAI(this::SpinnerAI)
    
    
    nothing
end


function initSpinnerAI(this::SpinnerAI, direction, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:BasicAI, this, ownerLayerInterface, gameInput)
        initFieldsSpinnerAI(this)
        this.direction = direction
        nothing
end

function newSpinnerAI(direction, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(SpinnerAI)
    this = SpinnerAI()
    initSpinnerAI(this, direction, ownerLayerInterface, gameInput)
    this
end


function processAI(this::SpinnerAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        if this.isEven
            jSuperInvoke(AllBinary.processKeyAI, BasicAI, this, this.direction[(0 % Int32) + 1])
            this.isEven = false
        else
            jSuperInvoke(AllBinary.processKeyAI, BasicAI, this, staticGet_KEY_NUM1(Canvas))
            this.isEven = true
        end
        nothing
end

