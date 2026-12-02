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
# java-import javax.microedition.lcdui.Canvas
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.NullCanvas
# java-import javax.microedition.lcdui.NullImage
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.graphics.displayable.MyCanvas
# java-import org.allbinary.graphics.paint.ProcessPaintable
# java-import org.allbinary.util.CircularIndexUtil

# extends ProcessPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BufferedGameCanvasPaintHelper <: JObject
    gameCanvas::Any
    offScreenImage::Any
    previousImage::Any
    circularIndexUtil::Any
    drawCircularIndexUtil::Any
    anchor::Int32
    BufferedGameCanvasPaintHelper() = new(nothing, nothing, nothing, nothing, nothing, Int32(0))
end

const BufferedGameCanvasPaintHelper_MAX_IMAGESValue = Ref{Any}(nothing)
const BufferedGameCanvasPaintHelper_MAX_IMAGESSet = Ref(false)
function staticGet_MAX_IMAGES(::Type{BufferedGameCanvasPaintHelper})
    if !BufferedGameCanvasPaintHelper_MAX_IMAGESSet[]
        BufferedGameCanvasPaintHelper_MAX_IMAGESSet[] = true
        BufferedGameCanvasPaintHelper_MAX_IMAGESValue[] = (4 % Int32)
    end
    BufferedGameCanvasPaintHelper_MAX_IMAGESValue[]
end
function staticSet_MAX_IMAGES(::Type{BufferedGameCanvasPaintHelper}, value)
    BufferedGameCanvasPaintHelper_MAX_IMAGESSet[] = true
    BufferedGameCanvasPaintHelper_MAX_IMAGESValue[] = value
end

function initFieldsBufferedGameCanvasPaintHelper(this::BufferedGameCanvasPaintHelper)
    this.gameCanvas = staticGet_NULL_CANVAS(NullCanvas)
    this.offScreenImage = jNewArray(Any, staticGet_MAX_IMAGES(BufferedGameCanvasPaintHelper), nothing)
    this.previousImage = staticGet_NULL_IMAGE(NullImage)
    this.circularIndexUtil = AllBinary.createInstance(CircularIndexUtil, staticGet_MAX_IMAGES(BufferedGameCanvasPaintHelper))
    this.drawCircularIndexUtil = AllBinary.createInstanceAt(CircularIndexUtil, staticGet_MAX_IMAGES(BufferedGameCanvasPaintHelper) - (1 % Int32), staticGet_MAX_IMAGES(BufferedGameCanvasPaintHelper))
    this.anchor = staticGet_TOP_LEFT(Anchor)
    nothing
end


function initBufferedGameCanvasPaintHelper(this::BufferedGameCanvasPaintHelper, gameCanvas::jOverloadType(:AllBinaryGameCanvas))
        jInitBase(:ProcessPaintable, this)
        initFieldsBufferedGameCanvasPaintHelper(this)
        throw(jNewException("Exception", "No Longer Used"))
        nothing
end

function newBufferedGameCanvasPaintHelper(gameCanvas::jOverloadType(:AllBinaryGameCanvas))
    initializeJavaClass(BufferedGameCanvasPaintHelper)
    this = BufferedGameCanvasPaintHelper()
    initBufferedGameCanvasPaintHelper(this, gameCanvas)
    this
end


function process(this::BufferedGameCanvasPaintHelper)
        local myCanvas = ((this.gameCanvas))
        AllBinary.draw(myCanvas, AllBinary.getGraphics(this.offScreenImage[AllBinary.getIndex(this.circularIndexUtil) + 1]))
        AllBinary.next(this.circularIndexUtil)
        AllBinary.next(this.drawCircularIndexUtil)
        nothing
end


function paint(this::BufferedGameCanvasPaintHelper, graphics::jOverloadType(:Graphics))
        this.previousImage = this.offScreenImage[AllBinary.getIndex(this.drawCircularIndexUtil) + 1]
        AllBinary.drawImage(graphics, this.previousImage, (0 % Int32), (0 % Int32), this.anchor)
        nothing
end

