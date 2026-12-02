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
# package org.allbinary.animation.image
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.math.AngleInfo

# extends ImageBaseRotationAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AdjustedImageBaseRotationAnimation <: JObject
    dx::Int32
    dy::Int32
    AdjustedImageBaseRotationAnimation() = new(Int32(0), Int32(0))
end


function initFieldsAdjustedImageBaseRotationAnimation(this::AdjustedImageBaseRotationAnimation)
    
    
    nothing
end


function initAdjustedImageBaseRotationAnimation(this::AdjustedImageBaseRotationAnimation, image::jOverloadType(:Image), angleInfo::jOverloadType(:AngleInfo), totalAngle, dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:ImageBaseRotationAnimation, this, image, angleInfo, totalAngle, animationBehavior)
        initFieldsAdjustedImageBaseRotationAnimation(this)
        AllBinary.init(this, dx, dy)
        nothing
end

function newAdjustedImageBaseRotationAnimation(image::jOverloadType(:Image), angleInfo::jOverloadType(:AngleInfo), totalAngle, dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(AdjustedImageBaseRotationAnimation)
    this = AdjustedImageBaseRotationAnimation()
    initAdjustedImageBaseRotationAnimation(this, image, angleInfo, totalAngle, dx, dy, animationBehavior)
    this
end


function init(this::AdjustedImageBaseRotationAnimation, dx, dy)
        this.dx = dx
        this.dy = dy
        nothing
end


function paintXY(this::AdjustedImageBaseRotationAnimation, graphics::jOverloadType(:Graphics), x, y)
        jSuperInvoke(AllBinary.paintXY, ImageBaseRotationAnimation, this, graphics, x + this.dx, y + this.dy)
        nothing
end

