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
# package org.allbinary.animation
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.math.AngleInfo
# java-import org.allbinary.util.CircularIndexUtil
# java-interfaces VectorBaseRotationAnimation VectorAnimationInterface

# extends RotationAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct VectorBaseRotationAnimation <: JObject
    currentPoints::Any
    VectorBaseRotationAnimation() = new(nothing)
end


function initFieldsVectorBaseRotationAnimation(this::VectorBaseRotationAnimation)
    this.currentPoints = AllBinary.getInstance(NullUtil).NULL_INT_ARRAY_ARRAY_ARRAY
    nothing
end


function initVectorBaseRotationAnimation(this::VectorBaseRotationAnimation, angleInfo::jOverloadType(:AngleInfo), currentPoints, basicColor::jOverloadType(:BasicColor), animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:RotationAnimation, this, angleInfo, AllBinary.createInstance(CircularIndexUtil, jDivide((360 % Int32), AllBinary.getAngleIncrement(AllBinary.getAngleIncrementInfo(angleInfo)))), animationBehavior)
        initFieldsVectorBaseRotationAnimation(this)
        AllBinary.setPoints(this, currentPoints)
        AllBinary.setBasicColorP(this, basicColor)
        nothing
end

function newVectorBaseRotationAnimation(angleInfo::jOverloadType(:AngleInfo), currentPoints, basicColor::jOverloadType(:BasicColor), animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(VectorBaseRotationAnimation)
    this = VectorBaseRotationAnimation()
    initVectorBaseRotationAnimation(this, angleInfo, currentPoints, basicColor, animationBehavior)
    this
end


function getAnimationSize(this::VectorBaseRotationAnimation)
        return AllBinary.getSize(this)
end


function getFrame(this::VectorBaseRotationAnimation)
        return AllBinary.getIndex(this.circularIndexUtil)
end


function setFrame(this::VectorBaseRotationAnimation, index)
        AllBinary.setIndex(this.circularIndexUtil, index)
        nothing
end


function nextFrame(this::VectorBaseRotationAnimation)
        AllBinary.next(this.circularIndexUtil)
        nothing
end


function previousFrame(this::VectorBaseRotationAnimation)
        AllBinary.previous(this.circularIndexUtil)
        nothing
end


function getSize(this::VectorBaseRotationAnimation)
        return jArrayLength(this.currentPoints)
end


function setSequence(this::VectorBaseRotationAnimation, sequence)
        nothing
        nothing
end


function getSequence(this::VectorBaseRotationAnimation)
        return AllBinary.getArrayInstance(PrimitiveIntUtil)
end


function paintXY(this::VectorBaseRotationAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.setBasicColorP(this.basicSetColorUtil, graphics, this.basicColor)
        try
            local nextPointX::Int32 = (0 % Int32)
            local nextPointY::Int32 = (0 % Int32)
            local nextPoint = nothing
            local point = nothing
            local currentPointsFrame = this.currentPoints[AllBinary.getIndex(this.circularIndexUtil) + 1]
            local size::Int32 = jArrayLength(currentPointsFrame)
            local index::Int32 = size - (2 % Int32)
            while (index -= Int32(1)) >= (0 % Int32)
                nextPoint = currentPointsFrame[index + 1]
                point = currentPointsFrame[index + (1 % Int32) + 1]
                nextPointX = nextPoint[(0 % Int32) + 1]
                nextPointY = nextPoint[(1 % Int32) + 1]
                if nextPointX != (1000 % Int32)
                    AllBinary.drawLine(graphics, point[(0 % Int32) + 1] + x, point[(1 % Int32) + 1] + y, nextPointX + x, nextPointY + y)
                else
                    index -= Int32(1)
                end
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "paintVectors", e)
        end
        nothing
end


function getPoints(this::VectorBaseRotationAnimation, frame)
        return this.currentPoints[frame + 1]
end


function setPoints(this::VectorBaseRotationAnimation, currentPoints)
        this.currentPoints = currentPoints
        this.circularIndexUtil = AllBinary.createInstance(CircularIndexUtil, jArrayLength(this.currentPoints))
        nothing
end


function getBasicColorP(this::VectorBaseRotationAnimation)
        return jSuperInvoke(AllBinary.getBasicColorP, RotationAnimation, this)
end


function setBasicColorP(this::VectorBaseRotationAnimation, basicColor::jOverloadType(:BasicColor))
        jSuperInvoke(AllBinary.setBasicColorP, RotationAnimation, this, basicColor)
        nothing
end

