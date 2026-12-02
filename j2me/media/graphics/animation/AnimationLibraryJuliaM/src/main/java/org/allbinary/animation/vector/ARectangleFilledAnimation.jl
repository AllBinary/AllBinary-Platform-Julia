# Generated Code Do Not Modify
# package org.allbinary.animation.vector
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.color.BasicColorFactory

# extends RectangleFilledAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ARectangleFilledAnimation <: JObject
    x::Int32
    y::Int32
    ARectangleFilledAnimation() = new(Int32(0), Int32(0))
end


function initFieldsARectangleFilledAnimation(this::ARectangleFilledAnimation)
    
    
    nothing
end


function initARectangleFilledAnimation(this::ARectangleFilledAnimation)
        jInitBase(:RectangleFilledAnimation, this, (0 % Int32), (0 % Int32), AllBinary.getInstance(BasicColorFactory).BLACK)
        initFieldsARectangleFilledAnimation(this)
        nothing
end

function newARectangleFilledAnimation()
    initializeJavaClass(ARectangleFilledAnimation)
    this = ARectangleFilledAnimation()
    initARectangleFilledAnimation(this)
    this
end


function nextFrame(this::ARectangleFilledAnimation)
        nothing
        nothing
end


function paintXY(this::ARectangleFilledAnimation, graphics::jOverloadType(:Graphics), unusedX, unusedY)
        jSuperInvoke(AllBinary.paintXY, RectangleFilledAnimation, this, graphics, this.x, this.y)
        nothing
end

