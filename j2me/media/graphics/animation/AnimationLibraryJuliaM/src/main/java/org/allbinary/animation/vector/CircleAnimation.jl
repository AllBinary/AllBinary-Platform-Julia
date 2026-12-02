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
# package org.allbinary.animation.vector
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.ColorCompositeInterface
# java-import org.allbinary.math.AngleFactory
# java-interfaces CircleAnimation ColorCompositeInterface

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CircleAnimation <: JObject
    TOTAL_ANGLE::Int32
    width::Int32
    height::Int32
    CircleAnimation() = new(Int32(0), Int32(0), Int32(0))
end


function initFieldsCircleAnimation(this::CircleAnimation)
    this.TOTAL_ANGLE = jNarrow(Int32, AllBinary.getInstance(AngleFactory).TOTAL_ANGLE)
    
    
    nothing
end


function initCircleAnimation(this::CircleAnimation, width, height, basicColor::jOverloadType(:BasicColor))
        jInitBase(:Animation, this)
        initFieldsCircleAnimation(this)
        this.width = width
        this.height = height
        AllBinary.setBasicColorP(this, basicColor)
        nothing
end

function newCircleAnimation(width, height, basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(CircleAnimation)
    this = CircleAnimation()
    initCircleAnimation(this, width, height, basicColor)
    this
end


function nextFrame(this::CircleAnimation)
        nothing
        nothing
end


function paintXY(this::CircleAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this), AllBinary.getColor(this))
        AllBinary.drawArc(graphics, x, y, this.width, this.height, (0 % Int32), this.TOTAL_ANGLE)
        nothing
end


function getBasicColorP(this::CircleAnimation)
        return jSuperInvoke(AllBinary.getBasicColorP, Animation, this)
end


function setBasicColorP(this::CircleAnimation, basicColor::jOverloadType(:BasicColor))
        jSuperInvoke(AllBinary.setBasicColorP, Animation, this, basicColor)
        nothing
end

