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
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.RotationAnimationInterface
# java-import org.allbinary.animation.RotationAnimationInterfaceCompositeInterface
# java-import org.allbinary.game.ag.ai.tactical.LurchAI
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.math.AngleIncrementInfo

# extends LurchAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LurchRotationAI <: JObject
    rotationAnimationInterface::Any
    LurchRotationAI() = new(nothing)
end


function initFieldsLurchRotationAI(this::LurchRotationAI)
    
    nothing
end


function initLurchRotationAI(this::LurchRotationAI, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:LurchAI, this, ownerLayerInterface, gameInput)
        initFieldsLurchRotationAI(this)
        local rotationAnimationInterfaceCompositeInterface = (AllBinary.getOwnerLayerInterface(this))
        this.rotationAnimationInterface = AllBinary.getRotationAnimationInterface(rotationAnimationInterfaceCompositeInterface)
        AllBinary.update(this)
        nothing
end

function newLurchRotationAI(ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(LurchRotationAI)
    this = LurchRotationAI()
    initLurchRotationAI(this, ownerLayerInterface, gameInput)
    this
end


function reverse(this::LurchRotationAI)
        jSuperInvoke(AllBinary.reverse, LurchAI, this)
        AllBinary.update(this)
        nothing
end


function update(this::LurchRotationAI)
        if this.currentRelativeAngle == (0 % Int32)
            rotationAnimationInterface = (this.rotationAnimationInterface)
            angleIncrementInfo = AllBinary.getAngleIncrementInfo(AllBinary.getAngleInfoP(rotationAnimationInterface))
            rotationAnimationInterfaceCompositeInterface = (AllBinary.getOwnerLayerInterface(this))
            AllBinary.setFrame(rotationAnimationInterfaceCompositeInterface, AllBinary.intValue(angleIncrementInfo.RIGHT_FRAME))
        elseif this.currentRelativeAngle == (180 % Int32)
            local rotationAnimationInterface = (this.rotationAnimationInterface)
            local angleIncrementInfo = AllBinary.getAngleIncrementInfo(AllBinary.getAngleInfoP(rotationAnimationInterface))
            local rotationAnimationInterfaceCompositeInterface = (AllBinary.getOwnerLayerInterface(this))
            AllBinary.setFrame(rotationAnimationInterfaceCompositeInterface, AllBinary.intValue(angleIncrementInfo.LEFT_FRAME))
        end
        nothing
end

