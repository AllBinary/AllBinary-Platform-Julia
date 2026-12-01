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

# extends AllBinaryLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MiniMapLayer <: JObject
    allBinaryTiledLayer::Any
    geographicMapCellPositionFactory::Any
    list::Any
    basicColorList::Any
    positionList::Any
    animationInterface::Any
    MiniMapLayer() = new()
end


function initFieldsMiniMapLayer(this::MiniMapLayer)
    this.allBinaryTiledLayer = nothing
    this.geographicMapCellPositionFactory = nothing
    this.list = nothing
    this.basicColorList = nothing
    this.positionList = nothing
    this.animationInterface = nothing
    
    
    
    
    
    
    nothing
end


function initMiniMapLayer(this::MiniMapLayer, geographicMapInterface, viewPosition)
        initAllBinaryLayer(this, AllBinary.getInstance(StringUtil).EMPTY_STRING, newRectangle(AllBinary.createXY(AllBinary.getInstance(PointFactory), Int32(0), AllBinary.getY(viewPosition)), AllBinary.getWidth(AllBinary.getAllBinaryTiledLayer(geographicMapInterface)), AllBinary.getHeight(AllBinary.getAllBinaryTiledLayer(geographicMapInterface))), viewPosition)
        initFieldsMiniMapLayer(this)
        this.allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        this.geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        this.animationInterface = newCircleFilledAnimation(AllBinary.getCellWidth(this.allBinaryTiledLayer), AllBinary.getCellHeight(this.allBinaryTiledLayer), AllBinary.getInstance(BasicColorFactory).WHITE)
        this.list = newBasicArrayListD()
        this.basicColorList = newBasicArrayListD()
        this.positionList = newBasicArrayListD()
        AllBinary.addListener(AllBinary.getInstance(GeographicMapCellPositionEventHandler), this)
        AllBinary.init(this)
        nothing
end

function newMiniMapLayer(geographicMapInterface, viewPosition)
    this = MiniMapLayer()
    initMiniMapLayer(this, geographicMapInterface, viewPosition)
    this
end


function init(this::MiniMapLayer)
        AllBinary.setPosition(this.allBinaryTiledLayer, this.x, this.y, this.z)
        nothing
end


function onEvent(this::MiniMapLayer, eventObject)
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onRemoveGeographicMapCellPositionEvent(this::MiniMapLayer, geographicMapCellPositionEvent)
        local colorCompositeInterface = (AllBinary.getSource(geographicMapCellPositionEvent))
        local index::Int32 = AllBinary.indexOf(this.list, colorCompositeInterface)
        if index >= Int32(0)
            AllBinary.removeAt(this.list, index)
            AllBinary.removeAt(this.basicColorList, index)
            AllBinary.removeAt(this.positionList, index)
        end
        nothing
end


function onGeographicMapCellPositionEvent(this::MiniMapLayer, geographicMapCellPositionEvent)
        local colorCompositeInterface = (AllBinary.getSource(geographicMapCellPositionEvent))
        local layerIndex::Int32 = -Int32(1)
        local size::Int32 = AllBinary.size(this.list)
        local nextColorCompositeInterface = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            nextColorCompositeInterface = (AllBinary.get(this.list, index))
            if nextColorCompositeInterface === colorCompositeInterface
                layerIndex = index
                break
            end
            finally
                index += Int32(1)
            end
            end
        end
        local geographicMapCellPosition = AllBinary.getInstance(this.geographicMapCellPositionFactory, AllBinary.getGeographicMapCellPosition(geographicMapCellPositionEvent))
        local point = AllBinary.getPoint(geographicMapCellPosition)
        if layerIndex == -Int32(1)
            AllBinary.add(this.list, colorCompositeInterface)
            local basicColor = AllBinary.getBasicColorP(colorCompositeInterface)
            AllBinary.add(this.basicColorList, basicColor)
            AllBinary.add(this.positionList, point)
            layerIndex = AllBinary.size(this.basicColorList) - Int32(1)
        else
            AllBinary.set(this.positionList, layerIndex, point)
        end
        nothing
end


function paintDots(this::MiniMapLayer, graphics)
        local localPositionList = this.positionList
        local localBasicColorList = this.basicColorList
        local length::Int32 = AllBinary.size(localPositionList)
        local point = nothing
        local basicColor = nothing
        let
            local index::Int32 = length
            while (index -= Int32(1)) >= Int32(0)
            try
            point = (AllBinary.get(localPositionList, index))
            basicColor = (AllBinary.get(localBasicColorList, index))
            AllBinary.setColor(graphics, AllBinary.intValue(basicColor))
            AllBinary.setBasicColorP(this.animationInterface, basicColor)
            AllBinary.paintXY(this.animationInterface, graphics, AllBinary.getX(point) + this.x, AllBinary.getY(point) + this.y)
            finally
            end
            end
        end
        nothing
end


function paint(this::MiniMapLayer, graphics)
        AllBinary.paint(this.allBinaryTiledLayer, graphics)
        AllBinary.paintDots(this, graphics)
        nothing
end

