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
# package org.allbinary.graphics.paint
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.Animation

# extends InitUpdatePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AnimationCompositePaintable <: JObject
    animationInterface::Any
    AnimationCompositePaintable() = new(nothing)
end


function initFieldsAnimationCompositePaintable(this::AnimationCompositePaintable)
    
    nothing
end


function initAnimationCompositePaintable(this::AnimationCompositePaintable, animationInterface::jOverloadType(:Animation))
        jInitBase(:InitUpdatePaintable, this)
        initFieldsAnimationCompositePaintable(this)
        this.animationInterface = animationInterface
        nothing
end

function newAnimationCompositePaintable(animationInterface::jOverloadType(:Animation))
    initializeJavaClass(AnimationCompositePaintable)
    this = AnimationCompositePaintable()
    initAnimationCompositePaintable(this, animationInterface)
    this
end


function paint(this::AnimationCompositePaintable, graphics::jOverloadType(:Graphics))
        AllBinary.paintXY(this.animationInterface, graphics, (0 % Int32), (0 % Int32))
        nothing
end


function paintThreed(this::AnimationCompositePaintable, graphics::jOverloadType(:Graphics))
        AllBinary.paintThreedXYZ(this.animationInterface, graphics, (0 % Int32), (0 % Int32), (0 % Int32))
        nothing
end

