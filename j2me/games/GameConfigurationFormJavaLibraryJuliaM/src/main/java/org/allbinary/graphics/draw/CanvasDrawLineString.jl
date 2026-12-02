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
# package org.allbinary.graphics.draw
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-interfaces CanvasDrawLineString UpdateMyFontInterface

mutable struct CanvasDrawLineString <: JObject
    drawStringUtil::Any
    myFontProcessor::Any
    x::Int32
    y::Int32
    fontHeight::Int32
    CanvasDrawLineString() = new(nothing, nothing, Int32(0), Int32(0), Int32(0))
end

const CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRINGValue = Ref{Any}(nothing)
const CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRINGSet = Ref(false)
function staticGet_NULL_CANVAS_DRAW_LINE_STRING(::Type{CanvasDrawLineString})
    if !CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRINGSet[]
        CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRINGSet[] = true
        CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRINGValue[] = AllBinary.newCanvasDrawLineString((0 % Int32), (0 % Int32))
    end
    CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRINGValue[]
end
function staticSet_NULL_CANVAS_DRAW_LINE_STRING(::Type{CanvasDrawLineString}, value)
    CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRINGSet[] = true
    CanvasDrawLineString_NULL_CANVAS_DRAW_LINE_STRINGValue[] = value
end

function initFieldsCanvasDrawLineString(this::CanvasDrawLineString)
    this.drawStringUtil = AllBinary.getInstance(DrawStringUtil)
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    
    
    this.fontHeight = (0 % Int32)
    nothing
end


function initCanvasDrawLineString(this::CanvasDrawLineString, x, y)
        initFieldsCanvasDrawLineString(this)
        this.x = x
        this.y = y
        nothing
end

function newCanvasDrawLineString(x, y)
    initializeJavaClass(CanvasDrawLineString)
    this = CanvasDrawLineString()
    initCanvasDrawLineString(this, x, y)
    this
end


function updateMeasurement(this::CanvasDrawLineString, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.fontHeight = AllBinary.getHeight(font)
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function paint(this::CanvasDrawLineString, graphics::jOverloadType(:Graphics), string, line)
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.drawCenterString(this.drawStringUtil, graphics, string, (0 % Int32), jLength(string), this.x, this.y + (line * this.fontHeight))
        nothing
end

