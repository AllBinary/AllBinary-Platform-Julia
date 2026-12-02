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

# extends VectorAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AdjustedVectorAnimation <: JObject
    dx::Int32
    dy::Int32
    AdjustedVectorAnimation() = new(Int32(0), Int32(0))
end


function initFieldsAdjustedVectorAnimation(this::AdjustedVectorAnimation)
    
    
    nothing
end


function initAdjustedVectorAnimation(this::AdjustedVectorAnimation, currentPoints, basicColor::jOverloadType(:BasicColor), dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:VectorAnimation, this, currentPoints, basicColor, animationBehavior)
        initFieldsAdjustedVectorAnimation(this)
        this.dx = dx
        this.dy = dy
        nothing
end

function newAdjustedVectorAnimation(currentPoints, basicColor::jOverloadType(:BasicColor), dx, dy, animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(AdjustedVectorAnimation)
    this = AdjustedVectorAnimation()
    initAdjustedVectorAnimation(this, currentPoints, basicColor, dx, dy, animationBehavior)
    this
end


function paintXY(this::AdjustedVectorAnimation, graphics::jOverloadType(:Graphics), x, y)
        jSuperInvoke(AllBinary.paintXY, VectorAnimation, this, graphics, x + this.dx, y + this.dy)
        nothing
end

