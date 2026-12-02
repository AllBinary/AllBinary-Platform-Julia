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
# java-import org.allbinary.game.ai.BasicAI
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.game.physics.velocity.BasicVelocityProperties
# java-import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.math.BasicDecimal

# extends BasicAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UpDownVectorAI <: JObject
    velocityInterface::Any
    index::Int32
    UpDownVectorAI() = new(nothing, Int32(0))
end


function initFieldsUpDownVectorAI(this::UpDownVectorAI)
    
    this.index = (0 % Int32)
    nothing
end


function initUpDownVectorAI(this::UpDownVectorAI, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:BasicAI, this, ownerLayerInterface, gameInput)
        initFieldsUpDownVectorAI(this)
        local velocityInterfaceCompositeInterface = (AllBinary.getOwnerLayerInterface(this))
        this.velocityInterface = AllBinary.getVelocityProperties(velocityInterfaceCompositeInterface)
        AllBinary.setint(AllBinary.getVelocityYBasicDecimalP(this.velocityInterface), (0 % Int32))
        nothing
end

function newUpDownVectorAI(ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(UpDownVectorAI)
    this = UpDownVectorAI()
    initUpDownVectorAI(this, ownerLayerInterface, gameInput)
    this
end


function processAI(this::UpDownVectorAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        local y::Int32 = AllBinary.getHeight(AllBinary.getOwnerLayerInterface(this)) * (270 % Int32)
        if this.index < (5 % Int32)
            basicDecimal = AllBinary.getVelocityYBasicDecimalP(this.velocityInterface)
            AllBinary.setint(basicDecimal, (0 % Int32))
            AllBinary.addint(basicDecimal, y)
            this.index += Int32(1)
        elseif this.index < (10 % Int32)
            local basicDecimal = AllBinary.getVelocityYBasicDecimalP(this.velocityInterface)
            AllBinary.setint(basicDecimal, (0 % Int32))
            AllBinary.subtractint(basicDecimal, y)
            this.index += Int32(1)
        else
            this.index = (0 % Int32)
            AllBinary.processAI(this, allBinaryLayerManager)
        end
        nothing
end

