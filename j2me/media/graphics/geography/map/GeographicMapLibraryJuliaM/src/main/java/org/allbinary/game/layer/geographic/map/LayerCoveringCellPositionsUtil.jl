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
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.CellPositionsUtil
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition

mutable struct LayerCoveringCellPositionsUtil <: JObject
    cellPositionsUtil_pLayerCoveringCellPositionsUtil::Any
    LayerCoveringCellPositionsUtil() = new(nothing)
end

const LayerCoveringCellPositionsUtil_instanceValue = Ref{Any}(nothing)
const LayerCoveringCellPositionsUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{LayerCoveringCellPositionsUtil})
    if !LayerCoveringCellPositionsUtil_instanceSet[]
        LayerCoveringCellPositionsUtil_instanceSet[] = true
        LayerCoveringCellPositionsUtil_instanceValue[] = AllBinary.newLayerCoveringCellPositionsUtil()
    end
    LayerCoveringCellPositionsUtil_instanceValue[]
end
function staticSet_instance(::Type{LayerCoveringCellPositionsUtil}, value)
    LayerCoveringCellPositionsUtil_instanceSet[] = true
    LayerCoveringCellPositionsUtil_instanceValue[] = value
end

function initFieldsLayerCoveringCellPositionsUtil(this::LayerCoveringCellPositionsUtil)
    this.cellPositionsUtil_pLayerCoveringCellPositionsUtil = AllBinary.getInstance(CellPositionsUtil)
    nothing
end

function initLayerCoveringCellPositionsUtil(this::LayerCoveringCellPositionsUtil)
    initFieldsLayerCoveringCellPositionsUtil(this)
end

function newLayerCoveringCellPositionsUtil()
    this = LayerCoveringCellPositionsUtil()
    initLayerCoveringCellPositionsUtil(this)
    this
end


function getInstance(::Type{LayerCoveringCellPositionsUtil})
        return staticGet_instance(LayerCoveringCellPositionsUtil)
end


function getAllXY(this::LayerCoveringCellPositionsUtil, geographicMapInterface::jOverloadType(:BasicGeographicMap), layerInterface::jOverloadType(:AllBinaryLayer), x, y, reusableList::jOverloadType(:BasicArrayList))
        local topLeftGeographicMapCellPosition = AllBinary.getCellPositionAtXY(geographicMapInterface, x, y)
        return AllBinary.getAll(this, geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList)
end


function getAll(this::LayerCoveringCellPositionsUtil, geographicMapInterface::jOverloadType(:BasicGeographicMap), topLeftGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), layerInterface::jOverloadType(:AllBinaryLayer), reusableList::jOverloadType(:BasicArrayList))
        AllBinary.clear(reusableList)
        local columns::Int32 = jDivide(AllBinary.getWidth(layerInterface), AllBinary.getCellWidth(AllBinary.getAllBinaryTiledLayer(geographicMapInterface)))
        local rows::Int32 = jDivide(AllBinary.getHeight(layerInterface), AllBinary.getCellHeight(AllBinary.getAllBinaryTiledLayer(geographicMapInterface)))
        if columns == (0 % Int32)
            columns = (1 % Int32)
        end
        if rows == (0 % Int32)
            rows = (1 % Int32)
        end
        return AllBinary.getAll(this.cellPositionsUtil_pLayerCoveringCellPositionsUtil, geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList)
end

