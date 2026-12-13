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

mutable struct LinePathAnimation <: JObject
    LinePathAnimation() = new()
end

const LinePathAnimation_instanceValue = Ref{Any}(nothing)
const LinePathAnimation_instanceSet = Ref(false)
function staticGet_instance(::Type{LinePathAnimation})
    if !LinePathAnimation_instanceSet[]
        LinePathAnimation_instanceSet[] = true
        LinePathAnimation_instanceValue[] = AllBinary.newLinePathAnimation()
    end
    LinePathAnimation_instanceValue[]
end
function staticSet_instance(::Type{LinePathAnimation}, value)
    LinePathAnimation_instanceSet[] = true
    LinePathAnimation_instanceValue[] = value
end

function initFieldsLinePathAnimation(this::LinePathAnimation)
    nothing
end

function initLinePathAnimation(this::LinePathAnimation)
    initFieldsLinePathAnimation(this)
end

function newLinePathAnimation()
    this = LinePathAnimation()
    initLinePathAnimation(this)
    this
end


function getInstance(::Type{LinePathAnimation})
        return staticGet_instance(LinePathAnimation)
end


function paint(this::LinePathAnimation, graphics::jOverloadType(:Graphics), point::jOverloadType(:GPoint), nextPoint::jOverloadType(:GPoint), tiledLayer::jOverloadType(:Layer))
        AllBinary.drawLine(graphics, AllBinary.getX(nextPoint), AllBinary.getY(nextPoint), AllBinary.getX(point), AllBinary.getY(point))
        nothing
end

