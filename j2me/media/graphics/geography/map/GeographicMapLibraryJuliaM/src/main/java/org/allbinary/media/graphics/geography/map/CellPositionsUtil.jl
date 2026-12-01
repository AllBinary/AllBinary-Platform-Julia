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

mutable struct CellPositionsUtil <: JObject
    reusableSingleThreadedSurroundingList::Any
    surroundArray::Any
    CellPositionsUtil() = new()
end

const CellPositionsUtil_instanceValue = Ref{Any}(nothing)
const CellPositionsUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{CellPositionsUtil})
    if !CellPositionsUtil_instanceSet[]
        CellPositionsUtil_instanceSet[] = true
        CellPositionsUtil_instanceValue[] = newCellPositionsUtil()
    end
    CellPositionsUtil_instanceValue[]
end
function staticSet_instance(::Type{CellPositionsUtil}, value)
    CellPositionsUtil_instanceSet[] = true
    CellPositionsUtil_instanceValue[] = value
end

function initFieldsCellPositionsUtil(this::CellPositionsUtil)
    this.reusableSingleThreadedSurroundingList = nothing
    this.surroundArray = nothing
    this.reusableSingleThreadedSurroundingList = newBasicArrayListS(Int32(8))
    this.surroundArray = Vector{Int32}[Int32[-Int32(1), -Int32(1)], Int32[Int32(0), -Int32(1)], Int32[Int32(1), -Int32(1)], Int32[-Int32(1), Int32(1)], Int32[Int32(0), Int32(1)], Int32[Int32(1), Int32(1)], Int32[Int32(1), Int32(0)], Int32[-Int32(1), Int32(0)]]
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


function getAll(this::CellPositionsUtil, geographicMapInterface, topRightGeographicMapCellPosition, columns, rows, reusableList)
        AllBinary.clear(reusableList)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        local lastColumn::Int32 = AllBinary.getColumn(topRightGeographicMapCellPosition) + columns
        local lastRow::Int32 = AllBinary.getRow(topRightGeographicMapCellPosition) + rows
        if (columns > Int32(1) && lastColumn > AllBinary.getColumns(AllBinary.getAllBinaryTiledLayer(geographicMapInterface))) || (rows > Int32(1) && lastRow > AllBinary.getRows(AllBinary.getAllBinaryTiledLayer(geographicMapInterface)))
            return reusableList
        end
        let
            local rowIndex::Int32 = Int32(0)
            while rowIndex < rows
            try
            let
                local columnIndex::Int32 = Int32(0)
                while columnIndex < columns
                try
                local geographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, AllBinary.getColumn(topRightGeographicMapCellPosition) + columnIndex, AllBinary.getRow(topRightGeographicMapCellPosition) + rowIndex)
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


function getAllSurrounding(this::CellPositionsUtil, geographicMapInterface, occupyList, reusableList)
        AllBinary.clear(reusableList)
        let
            local index::Int32 = AllBinary.size(occupyList) - Int32(1)
            while index >= Int32(0)
            try
            local layerGeographicMapCellPosition = (AllBinary.get(occupyList, index))
            local surroundingGeographicMapCellPositionList = AllBinary.getAllSurroundingAt(this, geographicMapInterface, layerGeographicMapCellPosition, this.reusableSingleThreadedSurroundingList)
            let
                local index2::Int32 = AllBinary.size(surroundingGeographicMapCellPositionList) - Int32(1)
                while index2 >= Int32(0)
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


function getAllSurroundingAt(this::CellPositionsUtil, geographicMapInterface, layerGeographicMapCellPosition, reusableSurroundingList)
        AllBinary.clear(reusableSurroundingList)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local row::Int32 = Int32(0)
        local column::Int32 = Int32(0)
        let
            local index::Int32 = Int32(0)
            while index < Int32(8)
            try
            column = AllBinary.getColumn(layerGeographicMapCellPosition) + this.surroundArray[index + 1][Int32(0) + 1]
            row = AllBinary.getRow(layerGeographicMapCellPosition) + this.surroundArray[index + 1][Int32(1) + 1]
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

