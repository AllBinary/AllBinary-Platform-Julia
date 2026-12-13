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
# java-import org.allbinary.ai.ArtificialIntelligenceInterface
# java-import org.allbinary.bounds.TopULayerBounds
# java-import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.game.physics.velocity.VelocityInterface
# java-import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.util.ABHashtable
# java-interfaces TopUBoundBounceAIFactory ArtificialIntelligenceInterfaceFactoryInterface

mutable struct TopUBoundBounceAIFactory <: JObject
    TopUBoundBounceAIFactory() = new()
end


function initFieldsTopUBoundBounceAIFactory(this::TopUBoundBounceAIFactory)
    nothing
end

function initTopUBoundBounceAIFactory(this::TopUBoundBounceAIFactory)
    initFieldsTopUBoundBounceAIFactory(this)
end

function newTopUBoundBounceAIFactory()
    this = TopUBoundBounceAIFactory()
    initTopUBoundBounceAIFactory(this)
    this
end


function getInstance(this::TopUBoundBounceAIFactory, hashtable::jOverloadType(:ABHashtable), ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        local velocityInterfaceCompositeInterface = (ownerLayerInterface)
        local velocityInterface = (AllBinary.getVelocityProperties(velocityInterfaceCompositeInterface))
        local maxDistancePerTick::Int32 = (AllBinary.getMaxForwardVelocity(velocityInterface) >> AllBinary.getScaledFactor(AllBinary.getVelocityXBasicDecimalP(velocityInterface)))
        local halfWidth::Int32 = jAdd(jAdd(AllBinary.getWidth(ownerLayerInterface) * (2 % Int32), maxDistancePerTick), (1 % Int32))
        local halfHeight::Int32 = jAdd(jAdd(AllBinary.getHeight(ownerLayerInterface) * (2 % Int32), maxDistancePerTick), (1 % Int32))
        local point = AllBinary.createXY(AllBinary.getInstance(PointFactory), halfWidth, halfHeight + (60 % Int32))
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        local rectangle = AllBinary.newRectangle(point, (AllBinary.getLastWidth(displayInfo) - halfWidth - AllBinary.getX(point)), (AllBinary.getLastHeight(displayInfo) - halfHeight - AllBinary.getY(point)))
        return AllBinary.newBoundBounceAI(ownerLayerInterface, gameInput, AllBinary.newTopULayerBounds(rectangle), AllBinary.newReverseVelocityBoundsVisitor(ownerLayerInterface))
end

