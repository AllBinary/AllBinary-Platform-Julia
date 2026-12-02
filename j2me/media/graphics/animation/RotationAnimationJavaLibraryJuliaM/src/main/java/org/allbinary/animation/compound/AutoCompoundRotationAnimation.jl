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
# package org.allbinary.animation.compound
# java-import javax.microedition.khronos.opengles.GL
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.RotationAnimation
# java-import org.allbinary.direction.Direction
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.math.Angle
# java-import org.allbinary.math.AngleFactory
# java-import org.allbinary.math.AngleInfo
# java-import org.allbinary.util.CircularIndexUtil
# java-interfaces AutoCompoundRotationAnimation CompoundAnimationInterface

# extends RotationAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AutoCompoundRotationAnimation <: JObject
    animationInterfaceArray::Any
    AutoCompoundRotationAnimation() = new(nothing)
end


function initFieldsAutoCompoundRotationAnimation(this::AutoCompoundRotationAnimation)
    
    nothing
end


function initAutoCompoundRotationAnimation(this::AutoCompoundRotationAnimation, animationInterfaceArray, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:RotationAnimation, this, AllBinary.getInstance(AngleInfo, AllBinary.getInstance(AngleFactory).QUARTER_TOTAL_ANGLE), AllBinary.createInstance(CircularIndexUtil, (4 % Int32)), animationBehavior)
        initFieldsAutoCompoundRotationAnimation(this)
        this.animationInterfaceArray = animationInterfaceArray
        this.circularIndexUtil = AllBinary.createInstance(CircularIndexUtil, jArrayLength(this.animationInterfaceArray))
        nothing
end

function newAutoCompoundRotationAnimation(animationInterfaceArray, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(AutoCompoundRotationAnimation)
    this = AutoCompoundRotationAnimation()
    initAutoCompoundRotationAnimation(this, animationInterfaceArray, animationBehavior)
    this
end


function setFrame(this::AutoCompoundRotationAnimation, index)
        AllBinary.setFrame(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1], index)
        nothing
end


function getFrame(this::AutoCompoundRotationAnimation)
        return AllBinary.getFrame(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1])
end


function getAnimationSize(this::AutoCompoundRotationAnimation)
        return AllBinary.getAnimationSize(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1])
end


function getSize(this::AutoCompoundRotationAnimation)
        return AllBinary.getSize(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1])
end


function previousFrame(this::AutoCompoundRotationAnimation)
        AllBinary.previous(this.circularIndexUtil)
        AllBinary.previousFrame(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1])
        nothing
end


function nextFrame(this::AutoCompoundRotationAnimation)
        AllBinary.next(this.circularIndexUtil)
        AllBinary.nextFrame(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1])
        nothing
end


function previousRotation(this::AutoCompoundRotationAnimation)
        AllBinary.previousRotation(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1])
        nothing
end


function nextRotation(this::AutoCompoundRotationAnimation)
        AllBinary.nextRotation(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1])
        nothing
end


function setSequence(this::AutoCompoundRotationAnimation, sequence)
        nothing
        nothing
end


function getSequence(this::AutoCompoundRotationAnimation)
        return AllBinary.getArrayInstance(PrimitiveIntUtil)
end


function paintXY(this::AutoCompoundRotationAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.paintXY(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1], graphics, x, y)
        nothing
end


function paintThreedXYZ(this::AutoCompoundRotationAnimation, graphics::jOverloadType(:Graphics), x, y, z)
        AllBinary.paintThreedXYZ(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1], graphics, x, y, z)
        nothing
end


function getCurrentAnimation(this::AutoCompoundRotationAnimation)
        return this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1]
end


function nextAnimation(this::AutoCompoundRotationAnimation)
        local frame::Int32 = AllBinary.getFrame(this)
        AllBinary.next(this.circularIndexUtil)
        AllBinary.setFrame(this, frame)
        nothing
end


function previousAnimation(this::AutoCompoundRotationAnimation)
        local frame::Int32 = AllBinary.getFrame(this)
        AllBinary.previous(this.circularIndexUtil)
        AllBinary.setFrame(this, frame)
        nothing
end


function setAnimation(this::AutoCompoundRotationAnimation, index)
        local frame::Int32 = AllBinary.getFrame(this)
        AllBinary.setIndex(this.circularIndexUtil, index)
        AllBinary.setFrame(this, frame)
        nothing
end


function setFrameByDirection(this::AutoCompoundRotationAnimation, direction::jOverloadType(:Direction))
        AllBinary.setFrameByDirection(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1], direction)
        nothing
end


function setFrameToAngle(this::AutoCompoundRotationAnimation, angle::jOverloadType(:Angle))
        AllBinary.setFrameToAngle(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1], angle)
        nothing
end


function adjustFrameToAngle(this::AutoCompoundRotationAnimation, newAngle::jOverloadType(:Angle))
        AllBinary.adjustFrame(this, AllBinary.getValue(newAngle))
        nothing
end


function adjustFrame(this::AutoCompoundRotationAnimation, angle)
        AllBinary.adjustFrame(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1], angle)
        nothing
end


function getAngleInfoP(this::AutoCompoundRotationAnimation)
        return AllBinary.getAngleInfoP(this.animationInterfaceArray[AllBinary.getIndex(this.circularIndexUtil) + 1])
end


function getAnimationInterfaceArray(this::AutoCompoundRotationAnimation)
        return this.animationInterfaceArray
end


function setAnimationInterfaceArray(this::AutoCompoundRotationAnimation, animationInterfaceArray)
        this.animationInterfaceArray = animationInterfaceArray
        nothing
end


function set(this::AutoCompoundRotationAnimation, gl::jOverloadType(:GL))
        let
            local index::Int32 = jArrayLength(this.animationInterfaceArray)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.set(this.animationInterfaceArray[index + 1], gl)
            finally
            end
            end
        end
        nothing
end

