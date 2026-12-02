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
# package org.allbinary.animation.caption
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.Animation

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CaptionAnimation <: JObject
    animationInterface::Any
    overlayAnimationInterface::Any
    captionDx::Int32
    captionDy::Int32
    dx::Int32
    dy::Int32
    CaptionAnimation() = new(nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0))
end


function initFieldsCaptionAnimation(this::CaptionAnimation)
    
    
    
    
    
    
    nothing
end


function initCaptionAnimation(this::CaptionAnimation, animationInterface::jOverloadType(:Animation), overlayAnimationInterface::jOverloadType(:Animation), captionDx, captionDy, dx, dy)
        jInitBase(:Animation, this)
        initFieldsCaptionAnimation(this)
        this.animationInterface = animationInterface
        this.overlayAnimationInterface = overlayAnimationInterface
        this.captionDx = captionDx
        this.captionDy = captionDy
        this.dx = dx
        this.dy = dy
        nothing
end

function newCaptionAnimation(animationInterface::jOverloadType(:Animation), overlayAnimationInterface::jOverloadType(:Animation), captionDx, captionDy, dx, dy)
    initializeJavaClass(CaptionAnimation)
    this = CaptionAnimation()
    initCaptionAnimation(this, animationInterface, overlayAnimationInterface, captionDx, captionDy, dx, dy)
    this
end


function nextFrame(this::CaptionAnimation)
        nothing
        nothing
end


function paintXY(this::CaptionAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.paintXY(this.animationInterface, graphics, x + this.captionDx, y + this.captionDy)
        AllBinary.paintXY(this.overlayAnimationInterface, graphics, x + this.captionDx + this.dx, y + this.captionDy + this.dy)
        nothing
end


function paintThreedXYZ(this::CaptionAnimation, graphics::jOverloadType(:Graphics), x, y, z)
        AllBinary.paintThreedXYZ(this.animationInterface, graphics, x + this.captionDx, y + this.captionDy, z)
        AllBinary.paintThreedXYZ(this.overlayAnimationInterface, graphics, x + this.captionDx + this.dx, y + this.captionDy + this.dy, z)
        nothing
end

