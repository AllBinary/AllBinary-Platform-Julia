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
# java-import org.allbinary.layer.PositionInterface
# java-import org.allbinary.logic.NullUtil
# java-interfaces LineAnimation ColorCompositeInterface PositionInterface

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LineAnimation <: JObject
    newLine::Any
    tempLine::Any
    line::Any
    LineAnimation() = new(nothing, nothing, nothing)
end


function initFieldsLineAnimation(this::LineAnimation)
    this.newLine = jNewArrayOf(Vector{Int32}, (2 % Int32), () -> jNewArray(Int32, (2 % Int32), Int32(0)))
    this.tempLine = AllBinary.getInstance(NullUtil).NULL_INT_ARRAY_ARRAY
    this.line = jNewArrayOf(Vector{Int32}, (2 % Int32), () -> jNewArray(Int32, (2 % Int32), Int32(0)))
    nothing
end


function initLineAnimation(this::LineAnimation, basicColor::jOverloadType(:BasicColor))
        jInitBase(:Animation, this)
        initFieldsLineAnimation(this)
        AllBinary.setBasicColorP(this, basicColor)
        nothing
end

function newLineAnimation(basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(LineAnimation)
    this = LineAnimation()
    initLineAnimation(this, basicColor)
    this
end


function init(this::LineAnimation, x, y)
        this.newLine[(0 % Int32) + 1][(0 % Int32) + 1] = x
        this.newLine[(0 % Int32) + 1][(1 % Int32) + 1] = y
        this.newLine[(1 % Int32) + 1][(0 % Int32) + 1] = x
        this.newLine[(1 % Int32) + 1][(1 % Int32) + 1] = y
        this.tempLine = this.line
        this.line = this.newLine
        this.newLine = this.tempLine
        nothing
end


function setPosition(this::LineAnimation, x, y, z)
        this.newLine[(0 % Int32) + 1][(0 % Int32) + 1] = this.line[(1 % Int32) + 1][(0 % Int32) + 1]
        this.newLine[(0 % Int32) + 1][(1 % Int32) + 1] = this.line[(1 % Int32) + 1][(1 % Int32) + 1]
        this.newLine[(1 % Int32) + 1][(0 % Int32) + 1] = x
        this.newLine[(1 % Int32) + 1][(1 % Int32) + 1] = y
        this.tempLine = this.line
        this.line = this.newLine
        this.newLine = this.tempLine
        nothing
end


function paintXY(this::LineAnimation, graphics::jOverloadType(:Graphics), x, y)
        local currentLine = this.line
        AllBinary.setBasicColorP3(this.basicSetColorUtil, graphics, AllBinary.getBasicColorP(this), AllBinary.getColor(this))
        AllBinary.drawLine(graphics, currentLine[(0 % Int32) + 1][(0 % Int32) + 1], currentLine[(0 % Int32) + 1][(1 % Int32) + 1], currentLine[(1 % Int32) + 1][(0 % Int32) + 1], currentLine[(1 % Int32) + 1][(1 % Int32) + 1])
        nothing
end


function nextFrame(this::LineAnimation)
        nothing
        nothing
end


function getBasicColorP(this::LineAnimation)
        return jSuperInvoke(AllBinary.getBasicColorP, Animation, this)
end


function setBasicColorP(this::LineAnimation, basicColor::jOverloadType(:BasicColor))
        jSuperInvoke(AllBinary.setBasicColorP, Animation, this, basicColor)
        nothing
end

