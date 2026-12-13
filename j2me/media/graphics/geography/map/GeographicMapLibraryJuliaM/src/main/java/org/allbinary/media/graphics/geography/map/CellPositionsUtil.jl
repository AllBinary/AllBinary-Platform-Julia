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
# package org.allbinary.media.graphics.geography.map
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.util.BasicArrayListS

mutable struct CellPositionsUtil <: JObject
    reusableSingleThreadedSurroundingList_pCellPositionsUtil::Any
    surroundArray_pCellPositionsUtil::Any
    CellPositionsUtil() = new(nothing, nothing)
end

const CellPositionsUtil_instanceValue = Ref{Any}(nothing)
const CellPositionsUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{CellPositionsUtil})
    if !CellPositionsUtil_instanceSet[]
        CellPositionsUtil_instanceSet[] = true
        CellPositionsUtil_instanceValue[] = AllBinary.newCellPositionsUtil()
    end
    CellPositionsUtil_instanceValue[]
end
function staticSet_instance(::Type{CellPositionsUtil}, value)
    CellPositionsUtil_instanceSet[] = true
    CellPositionsUtil_instanceValue[] = value
end

function initFieldsCellPositionsUtil(this::CellPositionsUtil)
    this.reusableSingleThreadedSurroundingList_pCellPositionsUtil = AllBinary.newBasicArrayListS((8 % Int32))
    this.surroundArray_pCellPositionsUtil = Vector{Int32}[Int32[-(1 % Int32), -(1 % Int32)], Int32[(0 % Int32), -(1 % Int32)], Int32[(1 % Int32), -(1 % Int32)], Int32[-(1 % Int32), (1 % Int32)], Int32[(0 % Int32), (1 % Int32)], Int32[(1 % Int32), (1 % Int32)], Int32[(1 % Int32), (0 % Int32)], Int32[-(1 % Int32), (0 % Int32)]]
    nothing
end

function initCellPositionsUtil(this::CellPositionsUtil)
    initFieldsCellPositionsUtil(this)
end

function newCellPositionsUtil()
    this = CellPositionsUtil()
    initCellPositionsUtil(this)
    this
end


function getInstance(::Type{CellPositionsUtil})
        return staticGet_instance(CellPositionsUtil)
end


function getAll(this::CellPositionsUtil, geographicMapInterface::jOverloadType(:BasicGeographicMap), topRightGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), columns, rows, reusableList::jOverloadType(:BasicArrayList))
        AllBinary.clear(reusableList)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        local lastColumn::Int32 = jAdd(AllBinary.getColumn(topRightGeographicMapCellPosition), columns)
        local lastRow::Int32 = jAdd(AllBinary.getRow(topRightGeographicMapCellPosition), rows)
        if (columns > (1 % Int32) && lastColumn > AllBinary.getColumns(AllBinary.getAllBinaryTiledLayer(geographicMapInterface))) || (rows > (1 % Int32) && lastRow > AllBinary.getRows(AllBinary.getAllBinaryTiledLayer(geographicMapInterface)))
            return reusableList
        end
        let
            local rowIndex::Int32 = (0 % Int32)
            while rowIndex < rows
            try
            let
                local columnIndex::Int32 = (0 % Int32)
                while columnIndex < columns
                try
                local geographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, jAdd(AllBinary.getColumn(topRightGeographicMapCellPosition), columnIndex), jAdd(AllBinary.getRow(topRightGeographicMapCellPosition), rowIndex))
                AllBinary.add(reusableList, geographicMapCellPosition)
                finally
                    columnIndex += Int32(1)
                end
                end
            end
            finally
                rowIndex += Int32(1)
            end
            end
        end
        return reusableList
end


function getAllSurrounding(this::CellPositionsUtil, geographicMapInterface::jOverloadType(:BasicGeographicMap), occupyList::jOverloadType(:BasicArrayList), reusableList::jOverloadType(:BasicArrayList))
        AllBinary.clear(reusableList)
        let
            local index::Int32 = AllBinary.size(occupyList) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local layerGeographicMapCellPosition = (AllBinary.get(occupyList, index))
            local surroundingGeographicMapCellPositionList = AllBinary.getAllSurroundingAt(this, geographicMapInterface, layerGeographicMapCellPosition, this.reusableSingleThreadedSurroundingList_pCellPositionsUtil)
            let
                local index2::Int32 = AllBinary.size(surroundingGeographicMapCellPositionList) - (1 % Int32)
                while index2 >= (0 % Int32)
                try
                local geographicMapCellPosition = (AllBinary.get(surroundingGeographicMapCellPositionList, index2))
                if !AllBinary.contains(reusableList, geographicMapCellPosition) && !AllBinary.contains(occupyList, geographicMapCellPosition)
                    AllBinary.add(reusableList, geographicMapCellPosition)
                end
                finally
                    index2 -= Int32(1)
                end
                end
            end
            finally
                index -= Int32(1)
            end
            end
        end
        return reusableList
end


function getAllSurroundingAt(this::CellPositionsUtil, geographicMapInterface::jOverloadType(:BasicGeographicMap), layerGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), reusableSurroundingList::jOverloadType(:BasicArrayList))
        AllBinary.clear(reusableSurroundingList)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local row::Int32 = Int32(0)
        local column::Int32 = Int32(0)
        let
            local index::Int32 = (0 % Int32)
            while index < (8 % Int32)
            try
            column = jAdd(AllBinary.getColumn(layerGeographicMapCellPosition), this.surroundArray_pCellPositionsUtil[index + 1][(0 % Int32) + 1])
            row = jAdd(AllBinary.getRow(layerGeographicMapCellPosition), this.surroundArray_pCellPositionsUtil[index + 1][(1 % Int32) + 1])
            if AllBinary.isOnTileLayer(tiledLayer, column, row)
                local geographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, column, row)
                AllBinary.add(reusableSurroundingList, geographicMapCellPosition)
            end
            finally
                index += Int32(1)
            end
            end
        end
        return reusableSurroundingList
end

