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
# package org.allbinary.game.paint.help
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.string.StringUtil
# java-interfaces HelpPaintable UpdateMyFontInterface

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HelpPaintable <: JObject
    displayInfo::Any
    updateMyFontProcessor::Any
    myFontProcessor::Any
    anchor::Int32
    title::Any
    inputInfo::Any
    basicColor::Any
    titleBeginWidth::Int32
    beginWidthArray::Any
    charHeight::Int32
    HelpPaintable() = new(nothing, nothing, nothing, Int32(0), nothing, nothing, nothing, Int32(0), nothing, Int32(0))
end


function initFieldsHelpPaintable(this::HelpPaintable)
    this.displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
    this.updateMyFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.myFontProcessor = this.updateMyFontProcessor
    this.anchor = staticGet_TOP_LEFT(Anchor)
    
    this.inputInfo = AllBinary.getArrayInstance(AllBinary.getInstance(StringUtil))
    
    
    this.beginWidthArray = AllBinary.getInstance(NullUtil).NULL_INT_ARRAY
    
    nothing
end


function initHelpPaintable(this::HelpPaintable, title, backgroundBasicColor::jOverloadType(:BasicColor), basicColor::jOverloadType(:BasicColor))
        jInitBase(:Paintable, this)
        initFieldsHelpPaintable(this)
        this.title = title
        this.basicColor = basicColor
        nothing
end

function newHelpPaintable(title, backgroundBasicColor::jOverloadType(:BasicColor), basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(HelpPaintable)
    this = HelpPaintable()
    initHelpPaintable(this, title, backgroundBasicColor, basicColor)
    this
end


function updateMeasurement(this::HelpPaintable, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.titleBeginWidth = (AllBinary.stringWidth(font, this.title) >> (1 % Int32))
        this.charHeight = AllBinary.getHeight(font)
        local size::Int32 = jArrayLength(this.inputInfo)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            this.beginWidthArray[index + 1] = (AllBinary.stringWidth(font, this.inputInfo[index + 1]) >> (1 % Int32))
            finally
                index += Int32(1)
            end
            end
        end
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function setInputInfoP(this::HelpPaintable, inputInfo)
        this.inputInfo = inputInfo
        this.beginWidthArray = jNewArray(Int32, jArrayLength(this.inputInfo), Int32(0))
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function paint(this::HelpPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        local halfWidth::Int32 = AllBinary.getLastHalfWidth(this.displayInfo)
        AllBinary.setColor(graphics, AllBinary.intValue(this.basicColor))
        AllBinary.drawString(graphics, this.title, halfWidth - this.titleBeginWidth, this.charHeight, this.anchor)
        local size::Int32 = jArrayLength(this.inputInfo)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.drawString(graphics, this.inputInfo[index + 1], halfWidth - this.beginWidthArray[index + 1], (index + (3 % Int32)) * this.charHeight, this.anchor)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

