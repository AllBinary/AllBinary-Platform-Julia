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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.ColorCompositeInterface
# java-import org.allbinary.graphics.paint.Paintable
# java-interfaces ColorFillBasePaintable ColorCompositeInterface

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ColorFillBasePaintable <: JObject
    basicColor::Any
    colorP::Int32
    ColorFillBasePaintable() = new(nothing, Int32(0))
end


function initFieldsColorFillBasePaintable(this::ColorFillBasePaintable)
    this.basicColor = AllBinary.getInstance(BasicColorFactory).WHITE
    
    nothing
end


function initColorFillBasePaintable(this::ColorFillBasePaintable, basicColor::jOverloadType(:BasicColor))
        jInitBase(:Paintable, this)
        initFieldsColorFillBasePaintable(this)
        AllBinary.setBasicColorP(this, basicColor)
        nothing
end

function newColorFillBasePaintable(basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(ColorFillBasePaintable)
    this = ColorFillBasePaintable()
    initColorFillBasePaintable(this, basicColor)
    this
end


function setBasicColorP(this::ColorFillBasePaintable, basicColor::jOverloadType(:BasicColor))
        this.basicColor = basicColor
        AllBinary.setColor(this, AllBinary.intValue(AllBinary.getBasicColorP(this)))
        nothing
end


function getBasicColorP(this::ColorFillBasePaintable)
        return this.basicColor
end


function getColor(this::ColorFillBasePaintable)
        return this.colorP
end


function setColor(this::ColorFillBasePaintable, color)
        this.colorP = color
        nothing
end


function paint(this::ColorFillBasePaintable, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end

