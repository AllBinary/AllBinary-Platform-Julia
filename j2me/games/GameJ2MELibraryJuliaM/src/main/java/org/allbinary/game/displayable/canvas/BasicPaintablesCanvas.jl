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
# package org.allbinary.game.displayable.canvas
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.paint.ColorFillBasePaintable
# java-import org.allbinary.game.paint.ColorFillPaintableFactory
# java-import org.allbinary.graphics.paint.Paintable

# extends GameCommandCanvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicPaintablesCanvas <: JObject
    paintableArray::Any
    colorFillPaintable::Any
    BasicPaintablesCanvas() = new(nothing, nothing)
end


function initFieldsBasicPaintablesCanvas(this::BasicPaintablesCanvas)
    
    
    nothing
end


function initBasicPaintablesCanvas(this::BasicPaintablesCanvas, cmdListener::jOverloadType(:CommandListener), name, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager), paintableArray)
        jInitBase(:GameCommandCanvas, this, cmdListener, name, AllBinary.getBackgroundBasicColor(allBinaryGameLayerManager), AllBinary.getForegroundBasicColor(allBinaryGameLayerManager))
        initFieldsBasicPaintablesCanvas(this)
        this.paintableArray = paintableArray
        this.colorFillPaintable = AllBinary.getInstance(AllBinary.getInstance(ColorFillPaintableFactory), AllBinary.getBackgroundBasicColor(allBinaryGameLayerManager), false)
        nothing
end

function newBasicPaintablesCanvas(cmdListener::jOverloadType(:CommandListener), name, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager), paintableArray)
    initializeJavaClass(BasicPaintablesCanvas)
    this = BasicPaintablesCanvas()
    initBasicPaintablesCanvas(this, cmdListener, name, allBinaryGameLayerManager, paintableArray)
    this
end


function paint(this::BasicPaintablesCanvas, graphics::jOverloadType(:Graphics))
        AllBinary.paint(this.colorFillPaintable, graphics)
        AllBinary.setColor(graphics, this.foregroundColor)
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
        jSuperInvoke(AllBinary.paint, GameCommandCanvas, this, graphics)
        nothing
end

