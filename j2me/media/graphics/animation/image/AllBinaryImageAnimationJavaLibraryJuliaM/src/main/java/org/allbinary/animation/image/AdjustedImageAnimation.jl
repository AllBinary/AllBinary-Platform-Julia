#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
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

# extends ImageAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AdjustedImageAnimation <: JObject
    dx::Int32
    dy::Int32
    AdjustedImageAnimation() = new(Int32(0), Int32(0))
end


function initFieldsAdjustedImageAnimation(this::AdjustedImageAnimation)
    
    
    nothing
end


function initAdjustedImageAnimation(this::AdjustedImageAnimation, image::jOverloadType(:Image), dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:ImageAnimation, this, image, animationBehavior)
        initFieldsAdjustedImageAnimation(this)
        AllBinary.init(this, dx, dy)
        nothing
end

function newAdjustedImageAnimation(image::jOverloadType(:Image), dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(AdjustedImageAnimation)
    this = AdjustedImageAnimation()
    initAdjustedImageAnimation(this, image, dx, dy, animationBehavior)
    this
end


function init(this::AdjustedImageAnimation, dx, dy)
        AllBinary.setDx(this, dx)
        AllBinary.setDy(this, dy)
        nothing
end


function paintXY(this::AdjustedImageAnimation, graphics::jOverloadType(:Graphics), x, y)
        jSuperInvoke(AllBinary.paintXY, ImageAnimation, this, graphics, x + this.dx, y + this.dy)
        nothing
end


function setDx(this::AdjustedImageAnimation, dx)
        this.dx = dx
        nothing
end


function getDx(this::AdjustedImageAnimation)
        return this.dx
end


function setDy(this::AdjustedImageAnimation, dy)
        this.dy = dy
        nothing
end


function getDy(this::AdjustedImageAnimation)
        return this.dy
end

