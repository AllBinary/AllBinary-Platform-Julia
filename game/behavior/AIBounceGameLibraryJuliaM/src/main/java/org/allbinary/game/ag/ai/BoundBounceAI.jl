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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.bounds.BoundsVisitorInterface
# java-import org.allbinary.bounds.LayerBounds
# java-import org.allbinary.game.ai.BasicAI
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends BasicAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BoundBounceAI <: JObject
    currentRelativeAngle::Int32
    layerBounds_pBoundBounceAI::Any
    boundsVisitorInterface_pBoundBounceAI::Any
    BoundBounceAI() = new(Int32(0), nothing, nothing)
end


function initFieldsBoundBounceAI(this::BoundBounceAI)
    this.currentRelativeAngle = (0 % Int32)
    
    
    nothing
end


function initBoundBounceAI(this::BoundBounceAI, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput), layerBounds::jOverloadType(:LayerBounds), boundsVisitorInterface::jOverloadType(:BoundsVisitorInterface))
        jInitBase(:BasicAI, this, ownerLayerInterface, gameInput)
        initFieldsBoundBounceAI(this)
        this.layerBounds_pBoundBounceAI = layerBounds
        this.boundsVisitorInterface_pBoundBounceAI = boundsVisitorInterface
        nothing
end

function newBoundBounceAI(ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput), layerBounds::jOverloadType(:LayerBounds), boundsVisitorInterface::jOverloadType(:BoundsVisitorInterface))
    initializeJavaClass(BoundBounceAI)
    this = BoundBounceAI()
    initBoundBounceAI(this, ownerLayerInterface, gameInput, layerBounds, boundsVisitorInterface)
    this
end


function paint(this::BoundBounceAI, graphics::jOverloadType(:Graphics))
        local rectange = AllBinary.getRectangleP(this.layerBounds_pBoundBounceAI)
        AllBinary.drawRect(graphics, AllBinary.getX(AllBinary.getPoint(rectange)), AllBinary.getY(AllBinary.getPoint(rectange)), AllBinary.getWidth(rectange), AllBinary.getHeight(rectange))
        nothing
end


function processAI(this::BoundBounceAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        AllBinary.visit(this.layerBounds_pBoundBounceAI, this.boundsVisitorInterface_pBoundBounceAI)
        nothing
end

