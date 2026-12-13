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
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.paint.Paintable
# java-interfaces FullScreenPaintable UpdateMyFontInterface

#SwtToJ2ME
# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct FullScreenPaintable <: JObject
    displayInfo_pFullScreenPaintable::Any
    myFontProcessor_pFullScreenPaintable::Any
    FULLSCREEN_TEXT_pFullScreenPaintable::Any
    anchor_pFullScreenPaintable::Int32
    Y_pFullScreenPaintable::Int32
    beginWidth_pFullScreenPaintable::Int32
    FullScreenPaintable() = new(nothing, nothing, nothing, Int32(0), Int32(0), Int32(0))
end


function initFieldsFullScreenPaintable(this::FullScreenPaintable)
    this.displayInfo_pFullScreenPaintable = AllBinary.getInstance(DisplayInfoSingleton)
    this.myFontProcessor_pFullScreenPaintable = AllBinary.newUpdateMyFontProcessor(this)
    this.FULLSCREEN_TEXT_pFullScreenPaintable = "F11 - Toggle Fullscreen"
    this.anchor_pFullScreenPaintable = staticGet_TOP_LEFT(Anchor)
    
    
    nothing
end


function getInstance(::Type{FullScreenPaintable})
        return AllBinary.newFullScreenPaintable()
end


function initFullScreenPaintable(this::FullScreenPaintable)
        jInitBase(:Paintable, this)
        initFieldsFullScreenPaintable(this)
        nothing
        nothing
end

function newFullScreenPaintable()
    initializeJavaClass(FullScreenPaintable)
    this = FullScreenPaintable()
    initFullScreenPaintable(this)
    this
end


function updateMeasurement(this::FullScreenPaintable, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.Y_pFullScreenPaintable = (4 % Int32) * AllBinary.getHeight(font)
        this.beginWidth_pFullScreenPaintable = (AllBinary.stringWidth(font, this.FULLSCREEN_TEXT_pFullScreenPaintable) >> (1 % Int32))
        this.myFontProcessor_pFullScreenPaintable = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function paint(this::FullScreenPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor_pFullScreenPaintable, graphics)
        local halfWidth::Int32 = AllBinary.getLastHalfWidth(this.displayInfo_pFullScreenPaintable)
        local height::Int32 = AllBinary.getLastHeight(this.displayInfo_pFullScreenPaintable)
        AllBinary.drawString(graphics, this.FULLSCREEN_TEXT_pFullScreenPaintable, halfWidth - this.beginWidth_pFullScreenPaintable, height - this.Y_pFullScreenPaintable, this.anchor_pFullScreenPaintable)
        nothing
end

