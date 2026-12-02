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

# extends RightToLeftImageAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AdjustedRightToLeftImageAnimation <: JObject
    dx::Int32
    dy::Int32
    AdjustedRightToLeftImageAnimation() = new(Int32(0), Int32(0))
end


function initFieldsAdjustedRightToLeftImageAnimation(this::AdjustedRightToLeftImageAnimation)
    
    
    nothing
end


function initAdjustedRightToLeftImageAnimation(this::AdjustedRightToLeftImageAnimation, image::jOverloadType(:Image), dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:RightToLeftImageAnimation, this, image, animationBehavior)
        initFieldsAdjustedRightToLeftImageAnimation(this)
        AllBinary.init(this, dx, dy)
        nothing
end

function newAdjustedRightToLeftImageAnimation(image::jOverloadType(:Image), dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(AdjustedRightToLeftImageAnimation)
    this = AdjustedRightToLeftImageAnimation()
    initAdjustedRightToLeftImageAnimation(this, image, dx, dy, animationBehavior)
    this
end


function init(this::AdjustedRightToLeftImageAnimation, dx, dy)
        this.dx = dx
        this.dy = dy
        nothing
end


function paintXY(this::AdjustedRightToLeftImageAnimation, graphics::jOverloadType(:Graphics), x, y)
        jSuperInvoke(AllBinary.paintXY, RightToLeftImageAnimation, this, graphics, x + this.dx, y + this.dy)
        nothing
end

