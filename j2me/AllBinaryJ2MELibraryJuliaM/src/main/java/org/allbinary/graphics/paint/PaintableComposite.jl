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

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PaintableComposite <: JObject
    paintableArray::Any
    PaintableComposite() = new(nothing)
end


function initFieldsPaintableComposite(this::PaintableComposite)
    
    nothing
end


function initPaintableComposite(this::PaintableComposite, paintableArray)
        jInitBase(:Paintable, this)
        initFieldsPaintableComposite(this)
        this.paintableArray = paintableArray
        nothing
end

function newPaintableComposite(paintableArray)
    initializeJavaClass(PaintableComposite)
    this = PaintableComposite()
    initPaintableComposite(this, paintableArray)
    this
end


function paint(this::PaintableComposite, graphics::jOverloadType(:Graphics))
        let
            local index::Int32 = jArrayLength(this.paintableArray) - (1 % Int32)
            while index >= (0 % Int32)
            try
            AllBinary.paint(this.paintableArray[index + 1], graphics)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function paintThreed(this::PaintableComposite, graphics::jOverloadType(:Graphics))
        let
            local index::Int32 = jArrayLength(this.paintableArray) - (1 % Int32)
            while index >= (0 % Int32)
            try
            AllBinary.paintThreed(this.paintableArray[index + 1], graphics)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end

