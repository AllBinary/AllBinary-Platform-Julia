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
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.BasicColorSetUtil
# java-import org.allbinary.graphics.paint.Paintable

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SWTBlackPaintable <: JObject
    basicSetColorUtil::Any
    BLACK::Any
    SWTBlackPaintable() = new(nothing, nothing)
end


function initFieldsSWTBlackPaintable(this::SWTBlackPaintable)
    this.basicSetColorUtil = AllBinary.getInstance(BasicColorSetUtil)
    this.BLACK = AllBinary.getInstance(BasicColorFactory).BLACK
    nothing
end

function initSWTBlackPaintable(this::SWTBlackPaintable)
    jInitBase(:Paintable, this)
    initFieldsSWTBlackPaintable(this)
end

function newSWTBlackPaintable()
    this = SWTBlackPaintable()
    initSWTBlackPaintable(this)
    this
end


function paint(this::SWTBlackPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.setBasicColorP(this.basicSetColorUtil, graphics, this.BLACK)
        nothing
end

