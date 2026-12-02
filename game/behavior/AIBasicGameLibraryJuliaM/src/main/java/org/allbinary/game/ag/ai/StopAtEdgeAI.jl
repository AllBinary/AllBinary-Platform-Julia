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
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends BasicAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct StopAtEdgeAI <: JObject
    StopAtEdgeAI() = new()
end


function initFieldsStopAtEdgeAI(this::StopAtEdgeAI)
    nothing
end


function initStopAtEdgeAI(this::StopAtEdgeAI, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:BasicAI, this, ownerLayerInterface, gameInput)
        nothing
end

function newStopAtEdgeAI(ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(StopAtEdgeAI)
    this = StopAtEdgeAI()
    initStopAtEdgeAI(this, ownerLayerInterface, gameInput)
    this
end


function processAI(this::StopAtEdgeAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        local ownerLayerInterface = AllBinary.getOwnerLayerInterface(this)
        local velocityInterfaceCompositeInterface = ((ownerLayerInterface))
        local velocityProperties = AllBinary.getVelocityProperties(velocityInterfaceCompositeInterface)
        local x::Int32 = AllBinary.getXP(ownerLayerInterface)
        local y::Int32 = AllBinary.getYP(ownerLayerInterface)
        local x2::Int32 = AllBinary.getX2(ownerLayerInterface)
        local y2::Int32 = AllBinary.getY2(ownerLayerInterface)
        local width::Int32 = AllBinary.getWidth(ownerLayerInterface)
        local height::Int32 = AllBinary.getHeight(ownerLayerInterface)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        if jAdd(x2, AllBinary.getScaled(AllBinary.getVelocityXBasicDecimalP(velocityProperties))) > AllBinary.getLastWidth(displayInfo)
            AllBinary.setPosition(ownerLayerInterface, AllBinary.getLastWidth(displayInfo) - width, y, AllBinary.getZP(ownerLayerInterface))
            AllBinary.setint(AllBinary.getVelocityYBasicDecimalP(velocityProperties), (0 % Int32))
        end
        if jAdd(y2, AllBinary.getScaled(AllBinary.getVelocityYBasicDecimalP(velocityProperties))) > AllBinary.getLastHeight(displayInfo)
            AllBinary.setPosition(ownerLayerInterface, x, AllBinary.getLastHeight(displayInfo) - height, AllBinary.getZP(ownerLayerInterface))
            AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(velocityProperties), (0 % Int32))
        end
        if jAdd(x, AllBinary.getScaled(AllBinary.getVelocityXBasicDecimalP(velocityProperties))) < (0 % Int32)
            AllBinary.setPosition(ownerLayerInterface, (0 % Int32), y, AllBinary.getZP(ownerLayerInterface))
            AllBinary.setint(AllBinary.getVelocityYBasicDecimalP(velocityProperties), (0 % Int32))
        end
        if jAdd(y, AllBinary.getScaled(AllBinary.getVelocityYBasicDecimalP(velocityProperties))) < (0 % Int32)
            AllBinary.setPosition(ownerLayerInterface, x, (0 % Int32), AllBinary.getZP(ownerLayerInterface))
            AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(velocityProperties), (0 % Int32))
        end
        nothing
end

