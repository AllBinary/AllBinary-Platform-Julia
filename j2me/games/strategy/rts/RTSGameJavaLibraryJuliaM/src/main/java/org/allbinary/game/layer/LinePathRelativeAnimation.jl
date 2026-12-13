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
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.layer.Layer

# extends LinePathAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LinePathRelativeAnimation <: JObject
    LinePathRelativeAnimation() = new()
end

const LinePathRelativeAnimation_instanceCValue = Ref{Any}(nothing)
const LinePathRelativeAnimation_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{LinePathRelativeAnimation})
    if !LinePathRelativeAnimation_instanceCSet[]
        LinePathRelativeAnimation_instanceCSet[] = true
        LinePathRelativeAnimation_instanceCValue[] = AllBinary.newLinePathRelativeAnimation()
    end
    LinePathRelativeAnimation_instanceCValue[]
end
function staticSet_instanceC(::Type{LinePathRelativeAnimation}, value)
    LinePathRelativeAnimation_instanceCSet[] = true
    LinePathRelativeAnimation_instanceCValue[] = value
end

function initFieldsLinePathRelativeAnimation(this::LinePathRelativeAnimation)
    nothing
end

function initLinePathRelativeAnimation(this::LinePathRelativeAnimation)
    jInitBase(:LinePathAnimation, this)
    initFieldsLinePathRelativeAnimation(this)
end

function newLinePathRelativeAnimation()
    this = LinePathRelativeAnimation()
    initLinePathRelativeAnimation(this)
    this
end


function getInstance(::Type{LinePathRelativeAnimation})
        return staticGet_instanceC(LinePathRelativeAnimation)
end


function paint(this::LinePathRelativeAnimation, graphics::jOverloadType(:Graphics), point::jOverloadType(:GPoint), nextPoint::jOverloadType(:GPoint), tiledLayer::jOverloadType(:Layer))
        AllBinary.drawLine(graphics, AllBinary.getX(nextPoint) - AllBinary.getXP(tiledLayer), AllBinary.getY(nextPoint) - AllBinary.getYP(tiledLayer), AllBinary.getX(point) - AllBinary.getXP(tiledLayer), AllBinary.getY(point) - AllBinary.getYP(tiledLayer))
        nothing
end

