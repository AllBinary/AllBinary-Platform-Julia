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
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.logic.communication.log.LogUtil
# java-interfaces OwnershipPaintable UpdateMyFontInterface

#J2SEForJ2ME
# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OwnershipPaintable <: JObject
    logUtil::Any
    displayInfo::Any
    myFontProcessor::Any
    COPYRIGHT::Any
    basicColor::Any
    color::Int32
    anchor::Int32
    COPYRIGHT_Y::Int32
    beginWidth::Int32
    OwnershipPaintable() = new(nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0))
end


function initFieldsOwnershipPaintable(this::OwnershipPaintable)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.COPYRIGHT = "AllBinary Copyright (c) 2011"
    this.basicColor = AllBinary.getInstance(BasicColorFactory).WHITE
    this.color = AllBinary.intValue(this.basicColor)
    this.anchor = staticGet_TOP_LEFT(Anchor)
    
    
    nothing
end


function getInstance(::Type{OwnershipPaintable})
        return AllBinary.newOwnershipPaintable()
end


function initOwnershipPaintable(this::OwnershipPaintable)
        jInitBase(:Paintable, this)
        initFieldsOwnershipPaintable(this)
        nothing
        nothing
end

function newOwnershipPaintable()
    initializeJavaClass(OwnershipPaintable)
    this = OwnershipPaintable()
    initOwnershipPaintable(this)
    this
end


function updateMeasurement(this::OwnershipPaintable, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.COPYRIGHT_Y = (2 % Int32) * AllBinary.getHeight(font)
        this.beginWidth = (AllBinary.stringWidth(font, this.COPYRIGHT) >> (1 % Int32))
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function setBasicColorP(this::OwnershipPaintable, basicColor::jOverloadType(:BasicColor))
        this.basicColor = basicColor
        this.color = AllBinary.intValue(basicColor)
        nothing
end


function getBasicColorP(this::OwnershipPaintable)
        return this.basicColor
end


function paint(this::OwnershipPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.setColor(graphics, this.color)
        local halfWidth::Int32 = AllBinary.getLastHalfWidth(this.displayInfo)
        local height::Int32 = AllBinary.getLastHeight(this.displayInfo)
        AllBinary.drawString(graphics, this.COPYRIGHT, halfWidth - this.beginWidth, height - this.COPYRIGHT_Y, this.anchor)
        nothing
end

