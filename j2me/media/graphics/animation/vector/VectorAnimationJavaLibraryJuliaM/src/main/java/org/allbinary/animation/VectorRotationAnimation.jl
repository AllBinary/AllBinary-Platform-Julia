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
# java-import org.allbinary.direction.Direction
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.math.Angle
# java-import org.allbinary.math.AngleFactory
# java-import org.allbinary.math.AngleInfo

# extends VectorBaseRotationAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct VectorRotationAnimation <: JObject
    VectorRotationAnimation() = new()
end


function initFieldsVectorRotationAnimation(this::VectorRotationAnimation)
    nothing
end


function initVectorRotationAnimation(this::VectorRotationAnimation, currentPoints, basicColor::jOverloadType(:BasicColor), animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:VectorBaseRotationAnimation, this, AllBinary.getInstance(AngleInfo, jNarrow(Int16, (jDivide(AllBinary.getInstance(AngleFactory).TOTAL_ANGLE, jArrayLength(currentPoints))))), currentPoints, basicColor, animationBehavior)
        AllBinary.adjustAngle(this.angleInfo, AllBinary.getFrame(this))
        nothing
end

function newVectorRotationAnimation(currentPoints, basicColor::jOverloadType(:BasicColor), animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(VectorRotationAnimation)
    this = VectorRotationAnimation()
    initVectorRotationAnimation(this, currentPoints, basicColor, animationBehavior)
    this
end


function setFrameByDirection(this::VectorRotationAnimation, direction::jOverloadType(:Direction))
        local angle = AllBinary.getFrameAngle(this.directionUtil, direction)
        AllBinary.adjustFrameToAngle(this, angle)
        nothing
end


function setFrameToAngle(this::VectorRotationAnimation, angle::jOverloadType(:Angle))
        AllBinary.adjustFrameToAngle(this, angle)
        nothing
end


function setFrame(this::VectorRotationAnimation, index)
        jSuperInvoke(AllBinary.setFrame, VectorBaseRotationAnimation, this, index)
        AllBinary.adjustAngle(this.angleInfo, AllBinary.getFrame(this))
        nothing
end


function adjustFrame(this::VectorRotationAnimation, newAngle)
        AllBinary.setFrame(this, AllBinary.getFrameForAngle(this.frameUtil, newAngle, jNarrow(Int32, AllBinary.getAngleIncrement(AllBinary.getAngleIncrementInfo(this.angleInfo)))))
        nothing
end


function adjustFrameToAngle(this::VectorRotationAnimation, newAngle::jOverloadType(:Angle))
        AllBinary.adjustFrame(this, AllBinary.getValue(newAngle))
        nothing
end

