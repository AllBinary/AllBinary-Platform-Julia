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

# extends LeftToRightImageAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AdjustedLeftToRightImageAnimation <: JObject
    dx::Int32
    dy::Int32
    AdjustedLeftToRightImageAnimation() = new(Int32(0), Int32(0))
end


function initFieldsAdjustedLeftToRightImageAnimation(this::AdjustedLeftToRightImageAnimation)
    
    
    nothing
end


function initAdjustedLeftToRightImageAnimation(this::AdjustedLeftToRightImageAnimation, image::jOverloadType(:Image), sequenceArray, dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:LeftToRightImageAnimation, this, image, sequenceArray, animationBehavior)
        initFieldsAdjustedLeftToRightImageAnimation(this)
        AllBinary.init(this, dx, dy)
        nothing
end

function newAdjustedLeftToRightImageAnimation(image::jOverloadType(:Image), sequenceArray, dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(AdjustedLeftToRightImageAnimation)
    this = AdjustedLeftToRightImageAnimation()
    initAdjustedLeftToRightImageAnimation(this, image, sequenceArray, dx, dy, animationBehavior)
    this
end


function init(this::AdjustedLeftToRightImageAnimation, dx, dy)
        this.dx = dx
        this.dy = dy
        nothing
end


function paintXY(this::AdjustedLeftToRightImageAnimation, graphics::jOverloadType(:Graphics), x, y)
        jSuperInvoke(AllBinary.paintXY, LeftToRightImageAnimation, this, graphics, x + this.dx, y + this.dy)
        nothing
end

