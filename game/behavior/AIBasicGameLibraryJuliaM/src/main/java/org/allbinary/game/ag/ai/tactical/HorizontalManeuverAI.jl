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
# package org.allbinary.game.ag.ai.tactical
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.game.ai.BasicAI
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends BasicAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HorizontalManeuverAI <: JObject
    currentRelativeAngle::Int32
    currentSpeed::Int32
    HorizontalManeuverAI() = new(Int32(0), Int32(0))
end


function initFieldsHorizontalManeuverAI(this::HorizontalManeuverAI)
    this.currentRelativeAngle = (0 % Int32)
    
    nothing
end


function initHorizontalManeuverAI(this::HorizontalManeuverAI, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:BasicAI, this, ownerLayerInterface, gameInput)
        initFieldsHorizontalManeuverAI(this)
        this.currentSpeed = (5 % Int32)
        nothing
end

function newHorizontalManeuverAI(ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(HorizontalManeuverAI)
    this = HorizontalManeuverAI()
    initHorizontalManeuverAI(this, ownerLayerInterface, gameInput)
    this
end


function processAI(this::HorizontalManeuverAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        local ownerLayerInterface = AllBinary.getOwnerLayerInterface(this)
        local x::Int32 = AllBinary.getXP(ownerLayerInterface)
        if AllBinary.getXP(ownerLayerInterface) - this.currentSpeed <= (0 % Int32)
            AllBinary.reverse(this)
            AllBinary.drop(this)
        end
        if jAdd(AllBinary.getX2(ownerLayerInterface), this.currentSpeed) > AllBinary.getLastWidth(AllBinary.getInstance(DisplayInfoSingleton))
            AllBinary.reverse(this)
            AllBinary.accelerate(this)
            AllBinary.drop(this)
        end
        if this.currentRelativeAngle == (0 % Int32)
            x += this.currentSpeed
        elseif this.currentRelativeAngle == (180 % Int32)
            x -= this.currentSpeed
        end
        AllBinary.setPosition(ownerLayerInterface, x, AllBinary.getYP(ownerLayerInterface), AllBinary.getZP(ownerLayerInterface))
        if this.currentRelativeAngle == (0 % Int32)
            jSuperInvoke(AllBinary.processKeyAI, BasicAI, this, staticGet_KEY_NUM0(Canvas))
        elseif this.currentRelativeAngle == (180 % Int32)
            jSuperInvoke(AllBinary.processKeyAI, BasicAI, this, staticGet_KEY_POUND(Canvas))
        end
        nothing
end


function reverse(this::HorizontalManeuverAI)
        if this.currentRelativeAngle == (180 % Int32)
            this.currentRelativeAngle = (0 % Int32)
        elseif this.currentRelativeAngle == (0 % Int32)
            this.currentRelativeAngle = (180 % Int32)
        end
        nothing
end


function accelerate(this::HorizontalManeuverAI)
        if this.currentSpeed < (20 % Int32)
            this.currentSpeed += Int32(1)
        end
        nothing
end


function drop(this::HorizontalManeuverAI)
        local ownerLayerInterface = AllBinary.getOwnerLayerInterface(this)
        local y::Int32 = AllBinary.getYP(ownerLayerInterface)
        if jAdd(AllBinary.getY2(ownerLayerInterface), AllBinary.getHeight(ownerLayerInterface)) > AllBinary.getLastHeight(AllBinary.getInstance(DisplayInfoSingleton))
            y = (0 % Int32)
        else
            y += jAdd(AllBinary.getHeight(ownerLayerInterface), (1 % Int32))
        end
        AllBinary.setPosition(ownerLayerInterface, AllBinary.getXP(ownerLayerInterface), y, AllBinary.getZP(ownerLayerInterface))
        nothing
end

