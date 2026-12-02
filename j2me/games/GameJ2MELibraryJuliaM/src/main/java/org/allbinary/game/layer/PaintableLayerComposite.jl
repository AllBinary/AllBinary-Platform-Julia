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
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.graphics.paint.PaintableInterface
# java-import org.allbinary.layer.Layer

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PaintableLayerComposite <: JObject
    paintableArray::Any
    PaintableLayerComposite() = new(nothing)
end


function initFieldsPaintableLayerComposite(this::PaintableLayerComposite)
    
    nothing
end


function initPaintableLayerComposite(this::PaintableLayerComposite, paintableArray)
        jInitBase(:Paintable, this)
        initFieldsPaintableLayerComposite(this)
        this.paintableArray = paintableArray
        nothing
end

function newPaintableLayerComposite(paintableArray)
    initializeJavaClass(PaintableLayerComposite)
    this = PaintableLayerComposite()
    initPaintableLayerComposite(this, paintableArray)
    this
end


function paint(this::PaintableLayerComposite, graphics::jOverloadType(:Graphics))
        let
            local index::Int32 = jArrayLength(this.paintableArray)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.paint(this.paintableArray[index + 1], graphics)
            finally
            end
            end
        end
        nothing
end


function paintThreed(this::PaintableLayerComposite, graphics::jOverloadType(:Graphics))
        local paintableInterface = nothing
        let
            local index::Int32 = jArrayLength(this.paintableArray)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            paintableInterface = (this.paintableArray[index + 1])
            AllBinary.paintThreed(paintableInterface, graphics)
            finally
            end
            end
        end
        nothing
end

