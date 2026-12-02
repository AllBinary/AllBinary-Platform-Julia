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
# java-import javax.microedition.lcdui.Graphics

# extends LocationPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct StringLocationPaintable <: JObject
    value::Any
    StringLocationPaintable() = new(nothing)
end


function initFieldsStringLocationPaintable(this::StringLocationPaintable)
    
    nothing
end


function initStringLocationPaintable(this::StringLocationPaintable, value)
        jInitBase(:LocationPaintable, this)
        initFieldsStringLocationPaintable(this)
        this.value = value
        nothing
end

function newStringLocationPaintable(value)
    initializeJavaClass(StringLocationPaintable)
    this = StringLocationPaintable()
    initStringLocationPaintable(this, value)
    this
end


function paintXY(this::StringLocationPaintable, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.drawString(graphics, this.value, x, y, (0 % Int32))
        nothing
end

