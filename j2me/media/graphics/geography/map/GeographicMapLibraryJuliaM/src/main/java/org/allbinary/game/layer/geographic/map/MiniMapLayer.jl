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
# package org.allbinary.game.layer.geographic.map
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.animation.vector.CircleFilledAnimation
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.ColorCompositeInterface
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent
# java-import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler
# java-import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventListenerInterface
# java-import org.allbinary.view.ViewPositionBase
# java-interfaces MiniMapLayer GeographicMapCellPositionEventListenerInterface

# extends AllBinaryLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MiniMapLayer <: JObject
    allBinaryTiledLayer::Any
    geographicMapCellPositionFactory_pMiniMapLayer::Any
    list_pMiniMapLayer::Any
    basicColorList_pMiniMapLayer::Any
    positionList_pMiniMapLayer::Any
    animationInterface_pMiniMapLayer::Any
    MiniMapLayer() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsMiniMapLayer(this::MiniMapLayer)
    
    
    
    
    
    
    nothing
end


function initMiniMapLayer(this::MiniMapLayer, geographicMapInterface::jOverloadType(:BasicGeographicMap), viewPosition::jOverloadType(:ViewPositionBase))
        jInitBase(:AllBinaryLayer, this, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.newRectangle(AllBinary.createXY(AllBinary.getInstance(PointFactory), (0 % Int32), AllBinary.getY(viewPosition)), AllBinary.getWidth(AllBinary.getAllBinaryTiledLayer(geographicMapInterface)), AllBinary.getHeight(AllBinary.getAllBinaryTiledLayer(geographicMapInterface))), viewPosition)
        initFieldsMiniMapLayer(this)
        this.allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        this.geographicMapCellPositionFactory_pMiniMapLayer = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        this.animationInterface_pMiniMapLayer = AllBinary.newCircleFilledAnimation(AllBinary.getCellWidth(this.allBinaryTiledLayer), AllBinary.getCellHeight(this.allBinaryTiledLayer), AllBinary.getInstance(BasicColorFactory).WHITE)
        this.list_pMiniMapLayer = AllBinary.newBasicArrayListD()
        this.basicColorList_pMiniMapLayer = AllBinary.newBasicArrayListD()
        this.positionList_pMiniMapLayer = AllBinary.newBasicArrayListD()
        AllBinary.addListener(AllBinary.getInstance(GeographicMapCellPositionEventHandler), this)
        AllBinary.init(this)
        nothing
end

function newMiniMapLayer(geographicMapInterface::jOverloadType(:BasicGeographicMap), viewPosition::jOverloadType(:ViewPositionBase))
    initializeJavaClass(MiniMapLayer)
    this = MiniMapLayer()
    initMiniMapLayer(this, geographicMapInterface, viewPosition)
    this
end


function init(this::MiniMapLayer)
        AllBinary.setPosition(this.allBinaryTiledLayer, this.x, this.y, this.z)
        nothing
end


function onEvent(this::MiniMapLayer, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onRemoveGeographicMapCellPositionEvent(this::MiniMapLayer, geographicMapCellPositionEvent::jOverloadType(:GeographicMapCellPositionEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local colorCompositeInterface = (AllBinary.getSource(geographicMapCellPositionEvent))
        local index::Int32 = AllBinary.indexOf(this.list_pMiniMapLayer, colorCompositeInterface)
        if index >= (0 % Int32)
            AllBinary.removeAt(this.list_pMiniMapLayer, index)
            AllBinary.removeAt(this.basicColorList_pMiniMapLayer, index)
            AllBinary.removeAt(this.positionList_pMiniMapLayer, index)
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onGeographicMapCellPositionEvent(this::MiniMapLayer, geographicMapCellPositionEvent::jOverloadType(:GeographicMapCellPositionEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local colorCompositeInterface = (AllBinary.getSource(geographicMapCellPositionEvent))
        local layerIndex::Int32 = -(1 % Int32)
        local size::Int32 = AllBinary.size(this.list_pMiniMapLayer)
        local nextColorCompositeInterface = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            nextColorCompositeInterface = (AllBinary.get(this.list_pMiniMapLayer, index))
            if nextColorCompositeInterface === colorCompositeInterface
                layerIndex = index
                break
            end
            finally
                index += Int32(1)
            end
            end
        end
        local geographicMapCellPosition = AllBinary.getInstance(this.geographicMapCellPositionFactory_pMiniMapLayer, AllBinary.getGeographicMapCellPosition(geographicMapCellPositionEvent))
        local point = AllBinary.getPoint(geographicMapCellPosition)
        if layerIndex == -(1 % Int32)
            AllBinary.add(this.list_pMiniMapLayer, colorCompositeInterface)
            local basicColor = AllBinary.getBasicColorP(colorCompositeInterface)
            AllBinary.add(this.basicColorList_pMiniMapLayer, basicColor)
            AllBinary.add(this.positionList_pMiniMapLayer, point)
            layerIndex = AllBinary.size(this.basicColorList_pMiniMapLayer) - (1 % Int32)
        else
            AllBinary.set(this.positionList_pMiniMapLayer, layerIndex, point)
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function paintDots(this::MiniMapLayer, graphics::jOverloadType(:Graphics))
        local localPositionList = this.positionList_pMiniMapLayer
        local localBasicColorList = this.basicColorList_pMiniMapLayer
        local length::Int32 = AllBinary.size(localPositionList)
        local point = nothing
        local basicColor = nothing
        let
            local index::Int32 = length
            while (index -= Int32(1)) >= (0 % Int32)
            try
            point = (AllBinary.get(localPositionList, index))
            basicColor = (AllBinary.get(localBasicColorList, index))
            AllBinary.setColor(graphics, AllBinary.intValue(basicColor))
            AllBinary.setBasicColorP(this.animationInterface_pMiniMapLayer, basicColor)
            AllBinary.paintXY(this.animationInterface_pMiniMapLayer, graphics, jAdd(AllBinary.getX(point), this.x), jAdd(AllBinary.getY(point), this.y))
            finally
            end
            end
        end
        nothing
end


function paint(this::MiniMapLayer, graphics::jOverloadType(:Graphics))
        AllBinary.paint(this.allBinaryTiledLayer, graphics)
        AllBinary.paintDots(this, graphics)
        nothing
end

