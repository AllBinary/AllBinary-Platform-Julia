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

mutable struct LayerCoveringCellPositionsUtil <: JObject
    cellPositionsUtil::Any
    LayerCoveringCellPositionsUtil() = new()
end

const LayerCoveringCellPositionsUtil_instanceValue = Ref{Any}(nothing)
const LayerCoveringCellPositionsUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{LayerCoveringCellPositionsUtil})
    if !LayerCoveringCellPositionsUtil_instanceSet[]
        LayerCoveringCellPositionsUtil_instanceSet[] = true
        LayerCoveringCellPositionsUtil_instanceValue[] = newLayerCoveringCellPositionsUtil()
    end
    LayerCoveringCellPositionsUtil_instanceValue[]
end
function staticSet_instance(::Type{LayerCoveringCellPositionsUtil}, value)
    LayerCoveringCellPositionsUtil_instanceSet[] = true
    LayerCoveringCellPositionsUtil_instanceValue[] = value
end

function initFieldsLayerCoveringCellPositionsUtil(this::LayerCoveringCellPositionsUtil)
    this.cellPositionsUtil = nothing
    this.cellPositionsUtil = AllBinary.getInstance(CellPositionsUtil)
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


function getAllXY(this::LayerCoveringCellPositionsUtil, geographicMapInterface, layerInterface, x, y, reusableList)
        local topLeftGeographicMapCellPosition = AllBinary.getCellPositionAtXY(geographicMapInterface, x, y)
        return AllBinary.getAll(this, geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList)
end


function getAll(this::LayerCoveringCellPositionsUtil, geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList)
        AllBinary.clear(reusableList)
        local columns::Int32 = AllBinary.getWidth(layerInterface) / AllBinary.getCellWidth(AllBinary.getAllBinaryTiledLayer(geographicMapInterface))
        local rows::Int32 = AllBinary.getHeight(layerInterface) / AllBinary.getCellHeight(AllBinary.getAllBinaryTiledLayer(geographicMapInterface))
        if columns == Int32(0)
            columns = Int32(1)
        end
        if rows == Int32(0)
            rows = Int32(1)
        end
        return AllBinary.getAll(this.cellPositionsUtil, geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList)
end

