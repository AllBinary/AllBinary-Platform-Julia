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

#SWTToJ2ME
# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AboutPaintable <: JObject
    displayInfoSingleton_pAboutPaintable::Any
    ABOUT_pAboutPaintable::Any
    info_pAboutPaintable::Any
    developers_pAboutPaintable::Any
    paintableArray_pAboutPaintable::Any
    myFontProcessor_pAboutPaintable::Any
    charHeight_pAboutPaintable::Int32
    aboutBeginWidth_pAboutPaintable::Int32
    infoBeginWidth_pAboutPaintable::Any
    developersBeginWidth_pAboutPaintable::Any
    anchor_pAboutPaintable::Int32
    AboutPaintable() = new(nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), nothing, nothing, Int32(0))
end


function initFieldsAboutPaintable(this::AboutPaintable)
    this.displayInfoSingleton_pAboutPaintable = AllBinary.getInstance(DisplayInfoSingleton)
    this.ABOUT_pAboutPaintable = AllBinary.getInstance(CanvasStrings).ABOUT
    
    
    this.paintableArray_pAboutPaintable = Any[this]
    this.myFontProcessor_pAboutPaintable = AllBinary.newUpdateMyFontProcessor(this)
    
    
    
    
    this.anchor_pAboutPaintable = staticGet_TOP_LEFT(Anchor)
    nothing
end


function getInstance(::Type{AboutPaintable}, info, developers)
        return AllBinary.newAboutPaintable(info, developers)
end


function initAboutPaintable(this::AboutPaintable, info, developers)
        jInitBase(:Paintable, this)
        initFieldsAboutPaintable(this)
        this.info_pAboutPaintable = info
        this.infoBeginWidth_pAboutPaintable = jNewArray(Int32, jArrayLength(this.info_pAboutPaintable), Int32(0))
        this.developers_pAboutPaintable = developers
        this.developersBeginWidth_pAboutPaintable = jNewArray(Int32, jArrayLength(this.developers_pAboutPaintable), Int32(0))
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
        this.charHeight_pAboutPaintable = AllBinary.getHeight(font)
        this.aboutBeginWidth_pAboutPaintable = (AllBinary.stringWidth(font, this.ABOUT_pAboutPaintable) >> (1 % Int32))
        local infoSize::Int32 = jArrayLength(this.info_pAboutPaintable)
        let
            local index::Int32 = (0 % Int32)
            while index < infoSize
            try
            this.infoBeginWidth_pAboutPaintable[index + 1] = (AllBinary.stringWidth(font, this.info_pAboutPaintable[index + 1]) >> (1 % Int32))
            finally
                index += Int32(1)
            end
            end
        end
        local size::Int32 = jArrayLength(this.developers_pAboutPaintable)
        let
            index = (0 % Int32)
            while index < size
            try
            this.developersBeginWidth_pAboutPaintable[index + 1] = (AllBinary.stringWidth(font, this.developers_pAboutPaintable[index + 1]) >> (1 % Int32))
            finally
                index += Int32(1)
            end
            end
        end
        this.myFontProcessor_pAboutPaintable = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function getPaintableArrayInstance(this::AboutPaintable)
        return this.paintableArray_pAboutPaintable
end


function paint(this::AboutPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor_pAboutPaintable, graphics)
        local halfWidth::Int32 = AllBinary.getLastHalfWidth(this.displayInfoSingleton_pAboutPaintable)
        AllBinary.drawString(graphics, this.ABOUT_pAboutPaintable, halfWidth - this.aboutBeginWidth_pAboutPaintable, (2 % Int32) * this.charHeight_pAboutPaintable, this.anchor_pAboutPaintable)
        local infoSize::Int32 = jArrayLength(this.info_pAboutPaintable)
        let
            local index::Int32 = (0 % Int32)
            while index < infoSize
            try
            AllBinary.drawString(graphics, this.info_pAboutPaintable[index + 1], halfWidth - this.infoBeginWidth_pAboutPaintable[index + 1], ((4 % Int32) + index) * this.charHeight_pAboutPaintable, this.anchor_pAboutPaintable)
            finally
                index += Int32(1)
            end
            end
        end
        local size::Int32 = jArrayLength(this.developers_pAboutPaintable)
        let
            index = (0 % Int32)
            while index < size
            try
            AllBinary.drawString(graphics, this.developers_pAboutPaintable[index + 1], halfWidth - this.developersBeginWidth_pAboutPaintable[index + 1], ((5 % Int32) + infoSize + index) * this.charHeight_pAboutPaintable, this.anchor_pAboutPaintable)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

