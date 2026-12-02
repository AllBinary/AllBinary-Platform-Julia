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
# java-interfaces RectangleFilledAnimation ColorCompositeInterface

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RectangleFilledAnimation <: JObject
    widthP::Int32
    heightP::Int32
    RectangleFilledAnimation() = new(Int32(0), Int32(0))
end


function initFieldsRectangleFilledAnimation(this::RectangleFilledAnimation)
    
    
    nothing
end


function initRectangleFilledAnimation(this::RectangleFilledAnimation, width, height, basicColor::jOverloadType(:BasicColor))
        jInitBase(:Animation, this)
        initFieldsRectangleFilledAnimation(this)
        this.widthP = width
        this.heightP = height
        AllBinary.setBasicColorP(this, basicColor)
        nothing
end

function newRectangleFilledAnimation(width, height, basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(RectangleFilledAnimation)
    this = RectangleFilledAnimation()
    initRectangleFilledAnimation(this, width, height, basicColor)
    this
end


function nextFrame(this::RectangleFilledAnimation)
        nothing
        nothing
end


function paintXY(this::RectangleFilledAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this), AllBinary.getColor(this))
        AllBinary.fillRect(graphics, x, y, this.widthP, this.heightP)
        nothing
end


function setWidth(this::RectangleFilledAnimation, width)
        this.widthP = width
        nothing
end


function setHeight(this::RectangleFilledAnimation, height)
        this.heightP = height
        nothing
end


function getBasicColorP(this::RectangleFilledAnimation)
        return jSuperInvoke(AllBinary.getBasicColorP, Animation, this)
end


function setBasicColorP(this::RectangleFilledAnimation, basicColor::jOverloadType(:BasicColor))
        jSuperInvoke(AllBinary.setBasicColorP, Animation, this, basicColor)
        nothing
end

