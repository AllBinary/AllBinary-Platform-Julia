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
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-interfaces SimpleTextPaintable UpdateMyFontInterface

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SimpleTextPaintable <: JObject
    displayInfoSingleton::Any
    updateMyFontProcessor::Any
    myFontProcessor::Any
    text::Any
    basicColor::Any
    topScoresWidth::Int32
    fontHeight::Int32
    anchor::Int32
    SimpleTextPaintable() = new(nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0))
end


function initFieldsSimpleTextPaintable(this::SimpleTextPaintable)
    this.displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
    this.updateMyFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.myFontProcessor = this.updateMyFontProcessor
    
    
    this.topScoresWidth = (0 % Int32)
    this.fontHeight = (0 % Int32)
    this.anchor = staticGet_TOP_LEFT(Anchor)
    nothing
end


function initSimpleTextPaintable(this::SimpleTextPaintable, text, basicColor::jOverloadType(:BasicColor))
        jInitBase(:Paintable, this)
        initFieldsSimpleTextPaintable(this)
        this.text = text
        this.basicColor = basicColor
        nothing
end

function newSimpleTextPaintable(text, basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(SimpleTextPaintable)
    this = SimpleTextPaintable()
    initSimpleTextPaintable(this, text, basicColor)
    this
end


function updateMeasurement(this::SimpleTextPaintable, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.topScoresWidth = (AllBinary.stringWidth(font, this.text) >> (1 % Int32))
        this.fontHeight = AllBinary.getHeight(font)
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function paint(this::SimpleTextPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        local width::Int32 = AllBinary.getLast(this.displayInfoSingleton)[this.displayInfoSingleton.WIDTH + 1]
        AllBinary.setColor(graphics, AllBinary.intValue(AllBinary.getBasicColorP(this)))
        AllBinary.drawString(graphics, this.text, (width >> (1 % Int32)) - this.topScoresWidth, this.fontHeight, this.anchor)
        nothing
end


function setBasicColorP(this::SimpleTextPaintable, basicColor::jOverloadType(:BasicColor))
        this.basicColor = basicColor
        nothing
end


function getBasicColorP(this::SimpleTextPaintable)
        return this.basicColor
end


function setText(this::SimpleTextPaintable, text)
        this.text = text
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function getText(this::SimpleTextPaintable)
        return this.text
end

