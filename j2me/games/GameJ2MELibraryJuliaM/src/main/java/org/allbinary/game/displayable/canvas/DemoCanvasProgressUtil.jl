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
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.graphics.paint.PaintableComposite
# java-import org.allbinary.graphics.paint.PaintableInterface

mutable struct DemoCanvasProgressUtil <: JObject
    DemoCanvasProgressUtil() = new()
end


function initFieldsDemoCanvasProgressUtil(this::DemoCanvasProgressUtil)
    nothing
end

function initDemoCanvasProgressUtil(this::DemoCanvasProgressUtil)
    initFieldsDemoCanvasProgressUtil(this)
end

function newDemoCanvasProgressUtil()
    this = DemoCanvasProgressUtil()
    initDemoCanvasProgressUtil(this)
    this
end


function showProgress(::Type{DemoCanvasProgressUtil}, demoCanvas::jOverloadType(:DemoCanvas))
        AllBinary.showProgressOptionallyInTheBackground(DemoCanvasProgressUtil, demoCanvas, false)
        nothing
end


function showProgressOptionallyInTheBackground(::Type{DemoCanvasProgressUtil}, demoCanvas::jOverloadType(:DemoCanvas), background)
        local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
        AllBinary.startBackground(progressCanvas, background)
        local paintableArray = jNewArray(Any, (2 % Int32), nothing)
        paintableArray[(0 % Int32) + 1] = progressCanvas
        paintableArray[(1 % Int32) + 1] = AllBinary.getDefaultPaintableInterface(demoCanvas)
        AllBinary.setDefaultPaintableInterface(demoCanvas, AllBinary.newPaintableComposite(paintableArray))
        AllBinary.setPaintableInterface(demoCanvas, AllBinary.getDefaultPaintableInterface(demoCanvas))
        nothing
end

