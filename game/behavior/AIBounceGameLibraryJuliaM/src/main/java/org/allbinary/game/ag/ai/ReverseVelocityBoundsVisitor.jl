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
# java-import org.allbinary.bounds.BoundsVisitorInterface
# java-import org.allbinary.game.physics.velocity.VelocityInterface
# java-import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
# java-import org.allbinary.layer.LayerInterface
# java-import org.allbinary.logic.communication.log.LogUtil
# java-interfaces ReverseVelocityBoundsVisitor BoundsVisitorInterface

mutable struct ReverseVelocityBoundsVisitor <: JObject
    logUtil::Any
    velocityInterface::Any
    layerInterface_pReverseVelocityBoundsVisitor::Any
    ReverseVelocityBoundsVisitor() = new(nothing, nothing, nothing)
end


function initFieldsReverseVelocityBoundsVisitor(this::ReverseVelocityBoundsVisitor)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    nothing
end


function initReverseVelocityBoundsVisitor(this::ReverseVelocityBoundsVisitor, layerInterface::jOverloadType(:LayerInterface))
        initFieldsReverseVelocityBoundsVisitor(this)
        this.layerInterface_pReverseVelocityBoundsVisitor = layerInterface
        local velocityInterfaceCompositeInterface = (layerInterface)
        this.velocityInterface = (AllBinary.getVelocityProperties(velocityInterfaceCompositeInterface))
        nothing
end

function newReverseVelocityBoundsVisitor(layerInterface::jOverloadType(:LayerInterface))
    initializeJavaClass(ReverseVelocityBoundsVisitor)
    this = ReverseVelocityBoundsVisitor()
    initReverseVelocityBoundsVisitor(this, layerInterface)
    this
end


function getX(this::ReverseVelocityBoundsVisitor)
        return AllBinary.getXP(this.layerInterface_pReverseVelocityBoundsVisitor)
end


function getY(this::ReverseVelocityBoundsVisitor)
        return AllBinary.getYP(this.layerInterface_pReverseVelocityBoundsVisitor)
end


function minX(this::ReverseVelocityBoundsVisitor)
        if AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(this.velocityInterface)) < (0 % Int32)
            AllBinary.multiplyint(AllBinary.getVelocityXBasicDecimalP(this.velocityInterface), -(1 % Int32))
        end
        nothing
end


function maxX(this::ReverseVelocityBoundsVisitor)
        if AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(this.velocityInterface)) > (0 % Int32)
            AllBinary.multiplyint(AllBinary.getVelocityXBasicDecimalP(this.velocityInterface), -(1 % Int32))
        end
        nothing
end


function minY(this::ReverseVelocityBoundsVisitor)
        if AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(this.velocityInterface)) < (0 % Int32)
            AllBinary.multiplyint(AllBinary.getVelocityYBasicDecimalP(this.velocityInterface), -(1 % Int32))
        end
        nothing
end


function maxY(this::ReverseVelocityBoundsVisitor)
        if AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(this.velocityInterface)) > (0 % Int32)
            AllBinary.multiplyint(AllBinary.getVelocityYBasicDecimalP(this.velocityInterface), -(1 % Int32))
        end
        nothing
end

