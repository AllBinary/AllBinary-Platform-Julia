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
# package org.allbinary.game.paint
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.graphics.displayable.CanvasStrings
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.paint.Paintable
# java-interfaces AboutPaintable UpdateMyFontInterface

#J2SEForJ2ME
# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AboutPaintable <: JObject
    displayInfoSingleton::Any
    ABOUT::Any
    info::Any
    developers::Any
    paintableArray::Any
    myFontProcessor::Any
    charHeight::Int32
    aboutBeginWidth::Int32
    infoBeginWidth::Any
    developersBeginWidth::Any
    anchor::Int32
    AboutPaintable() = new(nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), nothing, nothing, Int32(0))
end


function initFieldsAboutPaintable(this::AboutPaintable)
    this.displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
    this.ABOUT = AllBinary.getInstance(CanvasStrings).ABOUT
    
    
    this.paintableArray = Any[this]
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    
    
    
    
    this.anchor = staticGet_TOP_LEFT(Anchor)
    nothing
end


function getInstance(::Type{AboutPaintable}, info, developers)
        return AllBinary.newAboutPaintable(info, developers)
end


function initAboutPaintable(this::AboutPaintable, info, developers)
        jInitBase(:Paintable, this)
        initFieldsAboutPaintable(this)
        this.info = info
        this.infoBeginWidth = jNewArray(Int32, jArrayLength(this.info), Int32(0))
        this.developers = developers
        this.developersBeginWidth = jNewArray(Int32, jArrayLength(this.developers), Int32(0))
        nothing
end

function newAboutPaintable(info, developers)
    initializeJavaClass(AboutPaintable)
    this = AboutPaintable()
    initAboutPaintable(this, info, developers)
    this
end


function updateMeasurement(this::AboutPaintable, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.charHeight = AllBinary.getHeight(font)
        this.aboutBeginWidth = (AllBinary.stringWidth(font, this.ABOUT) >> (1 % Int32))
        local infoSize::Int32 = jArrayLength(this.info)
        let
            local index::Int32 = (0 % Int32)
            while index < infoSize
            try
            this.infoBeginWidth[index + 1] = (AllBinary.stringWidth(font, this.info[index + 1]) >> (1 % Int32))
            finally
                index += Int32(1)
            end
            end
        end
        local size::Int32 = jArrayLength(this.developers)
        let
            index = (0 % Int32)
            while index < size
            try
            this.developersBeginWidth[index + 1] = (AllBinary.stringWidth(font, this.developers[index + 1]) >> (1 % Int32))
            finally
                index += Int32(1)
            end
            end
        end
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function getPaintableArrayInstance(this::AboutPaintable)
        return this.paintableArray
end


function paint(this::AboutPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        local halfWidth::Int32 = AllBinary.getLastHalfWidth(this.displayInfoSingleton)
        AllBinary.drawString(graphics, this.ABOUT, halfWidth - this.aboutBeginWidth, (2 % Int32) * this.charHeight, this.anchor)
        local infoSize::Int32 = jArrayLength(this.info)
        let
            local index::Int32 = (0 % Int32)
            while index < infoSize
            try
            AllBinary.drawString(graphics, this.info[index + 1], halfWidth - this.infoBeginWidth[index + 1], ((4 % Int32) + index) * this.charHeight, this.anchor)
            finally
                index += Int32(1)
            end
            end
        end
        local size::Int32 = jArrayLength(this.developers)
        let
            index = (0 % Int32)
            while index < size
            try
            AllBinary.drawString(graphics, this.developers[index + 1], halfWidth - this.developersBeginWidth[index + 1], ((5 % Int32) + infoSize + index) * this.charHeight, this.anchor)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

