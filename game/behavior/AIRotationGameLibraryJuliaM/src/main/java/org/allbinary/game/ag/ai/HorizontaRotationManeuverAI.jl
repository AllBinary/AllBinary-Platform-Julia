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
# java-import org.allbinary.ai.ArtificialIntelligence
# java-import org.allbinary.ai.ArtificialIntelligenceTransitionInterface
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.RotationAnimationInterface
# java-import org.allbinary.animation.RotationAnimationInterfaceCompositeInterface
# java-import org.allbinary.game.ai.BasicAI
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.game.physics.velocity.BasicVelocityProperties
# java-import org.allbinary.game.physics.velocity.VelocityInterface
# java-import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.math.AngleIncrementInfo
# java-import org.allbinary.util.CircularIndexUtil
# java-interfaces HorizontaRotationManeuverAI ArtificialIntelligenceTransitionInterface

# extends BasicAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HorizontaRotationManeuverAI <: JObject
    circularIndexUtil::Any
    currentSpeedDivisor::Int32
    rotationAnimationInterface::Any
    baseVelocityInterface::Any
    velocityInterface::Any
    HorizontaRotationManeuverAI() = new(nothing, Int32(0), nothing, nothing, nothing)
end


function initFieldsHorizontaRotationManeuverAI(this::HorizontaRotationManeuverAI)
    this.circularIndexUtil = AllBinary.createInstanceAt(CircularIndexUtil, (10 % Int32), staticGet_MAX_VALUE(Integer))
    this.currentSpeedDivisor = (5 % Int32)
    
    
    
    nothing
end


function initHorizontaRotationManeuverAI(this::HorizontaRotationManeuverAI, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:BasicAI, this, ownerLayerInterface, gameInput)
        initFieldsHorizontaRotationManeuverAI(this)
        local rotationAnimationInterfaceCompositeInterface = (AllBinary.getOwnerLayerInterface(this))
        this.rotationAnimationInterface = AllBinary.getRotationAnimationInterface(rotationAnimationInterfaceCompositeInterface)
        local velocityInterfaceCompositeInterface = (AllBinary.getOwnerLayerInterface(this))
        this.baseVelocityInterface = AllBinary.getVelocityProperties(velocityInterfaceCompositeInterface)
        this.velocityInterface = (this.baseVelocityInterface)
        local rotationAnimationInterface = (this.rotationAnimationInterface)
        local angleIncrementInfo = AllBinary.getAngleIncrementInfo(AllBinary.getAngleInfoP(rotationAnimationInterface))
        AllBinary.setFrame(rotationAnimationInterfaceCompositeInterface, AllBinary.intValue(angleIncrementInfo.RIGHT_FRAME))
        nothing
end

function newHorizontaRotationManeuverAI(ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(HorizontaRotationManeuverAI)
    this = HorizontaRotationManeuverAI()
    initHorizontaRotationManeuverAI(this, ownerLayerInterface, gameInput)
    this
end


function transition(this::HorizontaRotationManeuverAI)
        local rotationAnimationInterface = (this.rotationAnimationInterface)
        local angleIncrementInfo = AllBinary.getAngleIncrementInfo(AllBinary.getAngleInfoP(rotationAnimationInterface))
        local rotationAnimationInterfaceCompositeInterface = (AllBinary.getOwnerLayerInterface(this))
        AllBinary.setFrame(rotationAnimationInterfaceCompositeInterface, AllBinary.intValue(angleIncrementInfo.RIGHT_FRAME))
        local allbinaryLayer = AllBinary.getOwnerLayerInterface(this)
        AllBinary.setPosition(allbinaryLayer, AllBinary.getXP(allbinaryLayer), (1 % Int32), AllBinary.getZP(allbinaryLayer))
        nothing
end


function processAI(this::HorizontaRotationManeuverAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        local rotationAnimationInterface = ((this.rotationAnimationInterface))
        local angleIncrementInfo = AllBinary.getAngleIncrementInfo(AllBinary.getAngleInfoP(rotationAnimationInterface))
        local frame::Int32 = AllBinary.getFrame(this.rotationAnimationInterface)
        local ownerLayerInterface = AllBinary.getOwnerLayerInterface(this)
        if AllBinary.getXP(ownerLayerInterface) - AllBinary.getWidth(ownerLayerInterface) <= (0 % Int32) && frame == AllBinary.intValue(angleIncrementInfo.LEFT_FRAME)
            AllBinary.reverse(this)
            AllBinary.drop(this)
        end
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        if jAdd(AllBinary.getX2(ownerLayerInterface), AllBinary.getWidth(ownerLayerInterface)) > AllBinary.getLastWidth(displayInfo) && frame == AllBinary.intValue(angleIncrementInfo.RIGHT_FRAME)
            AllBinary.reverse(this)
            AllBinary.accelerate(this)
            AllBinary.drop(this)
        end
        local index::Int32 = AllBinary.getIndex(this.circularIndexUtil)
        if index % this.currentSpeedDivisor == (0 % Int32) && index % (2 % Int32) == (0 % Int32)
            jSuperInvoke(AllBinary.processKeyAI, BasicAI, this, staticGet_UP(Canvas))
            AllBinary.limitMaxXYVelocity(this.velocityInterface, jDivide(AllBinary.getMaxForwardVelocity(this.velocityInterface), this.currentSpeedDivisor))
        end
        AllBinary.next(this.circularIndexUtil)
        if frame == AllBinary.intValue(angleIncrementInfo.LEFT_FRAME)
            jSuperInvoke(AllBinary.processKeyAI, BasicAI, this, staticGet_KEY_NUM0(Canvas))
        elseif frame == AllBinary.intValue(angleIncrementInfo.RIGHT_FRAME)
            jSuperInvoke(AllBinary.processKeyAI, BasicAI, this, staticGet_KEY_POUND(Canvas))
        end
        nothing
end


function reverse(this::HorizontaRotationManeuverAI)
        local rotationAnimationInterface = (this.rotationAnimationInterface)
        local angleIncrementInfo = AllBinary.getAngleIncrementInfo(AllBinary.getAngleInfoP(rotationAnimationInterface))
        local frame::Int32 = AllBinary.getFrame(this.rotationAnimationInterface)
        if frame == AllBinary.intValue(angleIncrementInfo.LEFT_FRAME)
            rotationAnimationInterfaceCompositeInterface = (AllBinary.getOwnerLayerInterface(this))
            AllBinary.setFrame(rotationAnimationInterfaceCompositeInterface, AllBinary.intValue(angleIncrementInfo.RIGHT_FRAME))
            AllBinary.zero(this.baseVelocityInterface)
        elseif frame == AllBinary.intValue(angleIncrementInfo.RIGHT_FRAME)
            local rotationAnimationInterfaceCompositeInterface = (AllBinary.getOwnerLayerInterface(this))
            AllBinary.setFrame(rotationAnimationInterfaceCompositeInterface, AllBinary.intValue(angleIncrementInfo.LEFT_FRAME))
            AllBinary.zero(this.baseVelocityInterface)
        end
        nothing
end


function accelerate(this::HorizontaRotationManeuverAI)
        if this.currentSpeedDivisor > (1 % Int32)
            this.currentSpeedDivisor -= Int32(1)
        end
        nothing
end


function drop(this::HorizontaRotationManeuverAI)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        local ownerLayerInterface = AllBinary.getOwnerLayerInterface(this)
        local y::Int32 = AllBinary.getYP(ownerLayerInterface)
        if jAdd(AllBinary.getY2(ownerLayerInterface), AllBinary.getHeight(ownerLayerInterface)) > AllBinary.getLastHeight(displayInfo)
            y = (0 % Int32)
        else
            y += jAdd(AllBinary.getHeight(ownerLayerInterface), (1 % Int32))
        end
        AllBinary.setPosition(ownerLayerInterface, AllBinary.getXP(ownerLayerInterface), y, AllBinary.getZP(ownerLayerInterface))
        nothing
end


function getId(this::HorizontaRotationManeuverAI)
        return staticGet_AI_ID(ArtificialIntelligence)
end

