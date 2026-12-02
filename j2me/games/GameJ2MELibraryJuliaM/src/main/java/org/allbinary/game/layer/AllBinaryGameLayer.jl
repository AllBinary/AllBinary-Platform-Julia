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
# java-import javax.microedition.khronos.opengles.GL
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.BasicColorSetUtil
# java-import org.allbinary.graphics.paint.NullPaintable
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.view.ViewPositionBase
# java-import org.allbinary.view.event.ViewPositionEvent
# java-import org.allbinary.view.event.ViewPositionEventListenerInterface
# java-interfaces AllBinaryGameLayer ViewPositionEventListenerInterface OpenGLSurfaceChangedInterface

# extends AllBinaryLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AllBinaryGameLayer <: JObject
    commonStrings::Any
    basicSetColorUtil::Any
    RED::Any
    paintable::Any
    gameKeyEventList::Any
    AllBinaryGameLayer() = new(nothing, nothing, nothing, nothing, nothing)
end


function initFieldsAllBinaryGameLayer(this::AllBinaryGameLayer)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.basicSetColorUtil = AllBinary.getInstance(BasicColorSetUtil)
    this.RED = AllBinary.getInstance(BasicColorFactory).RED
    this.paintable = AllBinary.createPaintable(AllBinaryGameLayer)
    this.gameKeyEventList = AllBinary.newBasicArrayListD()
    nothing
end


function createPaintable(::Type{AllBinaryGameLayer})
        if staticGet_isSWT(SWTUtil)
            return AllBinary.newSWTBlackPaintable()
        end
        return AllBinary.getInstance(NullPaintable)
end


function initAllBinaryGameLayer(this::AllBinaryGameLayer, name, layerInfo::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase))
        jInitBase(:AllBinaryLayer, this, name, layerInfo, viewPosition)
        initFieldsAllBinaryGameLayer(this)
        nothing
end

function newAllBinaryGameLayer(name, layerInfo::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase))
    initializeJavaClass(AllBinaryGameLayer)
    this = AllBinaryGameLayer()
    initAllBinaryGameLayer(this, name, layerInfo, viewPosition)
    this
end


function set(this::AllBinaryGameLayer, gl::jOverloadType(:GL))
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
        nothing
end


function move(this::AllBinaryGameLayer)
        nothing
        nothing
end


function getGameKeyEventList(this::AllBinaryGameLayer)
        return this.gameKeyEventList
end


function processInput(this::AllBinaryGameLayer, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
        nothing
end


function processTick(this::AllBinaryGameLayer, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
        nothing
end


function onEvent(this::AllBinaryGameLayer, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onViewPositionChangeEvent(this::AllBinaryGameLayer)
        AllBinary.onChangeEvent(this, this.viewPositionEvent)
        nothing
end


function onChangeEvent(this::AllBinaryGameLayer, layerManagerEvent::jOverloadType(:ViewPositionEvent))
        if AllBinary.isOnScreen(GameLayerUtil, this)
            AllBinary.setVisible(this, true)
        else
            AllBinary.setVisible(this, false)
        end
        nothing
end


function paintFirst(this::AllBinaryGameLayer, graphics::jOverloadType(:Graphics))
        AllBinary.paint(this.paintable, graphics)
        nothing
end


function paintDebug(this::AllBinaryGameLayer, graphics::jOverloadType(:Graphics))
        local viewPosition = AllBinary.getViewPosition(this)
        local viewX::Int32 = AllBinary.getX(viewPosition)
        local viewY::Int32 = AllBinary.getY(viewPosition)
        AllBinary.setBasicColorP(this.basicSetColorUtil, graphics, this.RED)
        AllBinary.drawRect(graphics, viewX, viewY, AllBinary.getWidth(this), AllBinary.getHeight(this))
        nothing
end


function setWidth(this::AllBinaryGameLayer, width)
        jSuperInvoke(AllBinary.setLayerWidth, AllBinaryLayer, this, width)
        AllBinary.setHalfWidth(this, width >> (1 % Int32))
        nothing
end


function setHeight(this::AllBinaryGameLayer, height)
        jSuperInvoke(AllBinary.setLayerHeight, AllBinaryLayer, this, height)
        AllBinary.setHalfHeight(this, height >> (1 % Int32))
        nothing
end

