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

#SwtToJ2ME
# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct FullScreenPaintable <: JObject
    displayInfo::Any
    myFontProcessor::Any
    FULLSCREEN_TEXT::Any
    anchor::Int32
    Y::Int32
    beginWidth::Int32
    FullScreenPaintable() = new()
end


function initFieldsFullScreenPaintable(this::FullScreenPaintable)
    this.displayInfo = nothing
    this.myFontProcessor = nothing
    this.FULLSCREEN_TEXT = nothing
    this.anchor = Int32(0)
    this.Y = Int32(0)
    this.beginWidth = Int32(0)
    this.displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
    this.myFontProcessor = newUpdateMyFontProcessor(this)
    this.FULLSCREEN_TEXT = "F11 - Toggle Fullscreen"
    this.anchor = staticGet_TOP_LEFT(Anchor)
    this.Y = Int32(0)
    this.beginWidth = Int32(0)
    nothing
end


function getInstance(::Type{FullScreenPaintable})
        return newFullScreenPaintable()
end


function initFullScreenPaintable(this::FullScreenPaintable)
        initPaintable(this)
        initFieldsFullScreenPaintable(this)
        nothing
        nothing
end

function newFullScreenPaintable()
    this = FullScreenPaintable()
    initFullScreenPaintable(this)
    this
end


function updateMeasurement(this::FullScreenPaintable, graphics)
        local font = AllBinary.getFont(graphics)
        this.Y = Int32(4) * AllBinary.getHeight(font)
        this.beginWidth = (AllBinary.stringWidth(font, this.FULLSCREEN_TEXT) >> Int32(1))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function paint(this::FullScreenPaintable, graphics)
        AllBinary.process(this.myFontProcessor, graphics)
        local halfWidth::Int32 = AllBinary.getLastHalfWidth(this.displayInfo)
        local height::Int32 = AllBinary.getLastHeight(this.displayInfo)
        AllBinary.drawString(graphics, this.FULLSCREEN_TEXT, halfWidth - this.beginWidth, height - this.Y, this.anchor)
        nothing
end

