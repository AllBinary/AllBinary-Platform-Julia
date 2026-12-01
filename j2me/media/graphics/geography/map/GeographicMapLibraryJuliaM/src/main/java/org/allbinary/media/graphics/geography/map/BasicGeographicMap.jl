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

# extends SimpleGeographicMap: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicGeographicMap <: JObject
    mathUtil::Any
    geographicMapCellPositionFactory::Any
    geographicMapCellPositionFactoryInterface::Any
    geographicMapCellTypeFactory::Any
    BasicGeographicMap() = new()
end

const BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue = Ref{Any}(nothing)
const BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet = Ref(false)
function staticGet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(::Type{BasicGeographicMap})
    if !BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet[]
        BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet[] = true
        BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue[] = jNewArray(Any, Int32(0), nothing)
    end
    BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue[]
end
function staticSet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(::Type{BasicGeographicMap}, value)
    BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet[] = true
    BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue[] = value
end

function initFieldsBasicGeographicMap(this::BasicGeographicMap)
    this.mathUtil = nothing
    this.geographicMapCellPositionFactory = nothing
    this.geographicMapCellPositionFactoryInterface = nothing
    this.geographicMapCellTypeFactory = nothing
    this.mathUtil = AllBinary.getInstance(MathUtil)
    
    
    
    nothing
end


function initBasicGeographicMap(this::BasicGeographicMap, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        initSimpleGeographicMap(this, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
        initFieldsBasicGeographicMap(this)
        this.geographicMapCellPositionFactoryInterface = geographicMapCellPositionFactoryInterface
        this.geographicMapCellPositionFactory = AllBinary.getInstance(geographicMapCellPositionBaseFactory, this)
        this.geographicMapCellTypeFactory = geographicMapCellTypeFactory
        nothing
end

function newBasicGeographicMap(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
    this = BasicGeographicMap()
    initBasicGeographicMap(this, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
    this
end


function getCellPosition(this::BasicGeographicMap, direction, oldGeographicMapCellPosition)
        let selector = direction
            if selector == Int32(0)
                return AllBinary.getAt(this.geographicMapCellPositionFactory, AllBinary.getColumn(oldGeographicMapCellPosition) - Int32(1), AllBinary.getRow(oldGeographicMapCellPosition))
            elseif selector == Int32(1)
                return AllBinary.getAt(this.geographicMapCellPositionFactory, AllBinary.getColumn(oldGeographicMapCellPosition) + Int32(1), AllBinary.getRow(oldGeographicMapCellPosition))
            elseif selector == Int32(2)
                return AllBinary.getAt(this.geographicMapCellPositionFactory, AllBinary.getColumn(oldGeographicMapCellPosition), AllBinary.getRow(oldGeographicMapCellPosition) - Int32(1))
            elseif selector == Int32(3)
                return AllBinary.getAt(this.geographicMapCellPositionFactory, AllBinary.getColumn(oldGeographicMapCellPosition), AllBinary.getRow(oldGeographicMapCellPosition) + Int32(1))
            else
                throw(jNewException("Exception", "Only Four Directions"))
            end
        end
end


function getCellPositionNoThrow(this::BasicGeographicMap, direction, oldGeographicMapCellPosition)
        let selector = direction
            if selector == Int32(0)
                if AllBinary.getColumn(oldGeographicMapCellPosition) - Int32(1) >= Int32(0)
                    return AllBinary.getAt(this.geographicMapCellPositionFactory, AllBinary.getColumn(oldGeographicMapCellPosition) - Int32(1), AllBinary.getRow(oldGeographicMapCellPosition))
                else
                    return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                end
            elseif selector == Int32(1)
                if AllBinary.getColumn(oldGeographicMapCellPosition) + Int32(1) < AllBinary.getColumns(AllBinary.getAllBinaryTiledLayer(this))
                    return AllBinary.getAt(this.geographicMapCellPositionFactory, AllBinary.getColumn(oldGeographicMapCellPosition) + Int32(1), AllBinary.getRow(oldGeographicMapCellPosition))
                else
                    return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                end
            elseif selector == Int32(2)
                if AllBinary.getRow(oldGeographicMapCellPosition) - Int32(1) >= Int32(0)
                    return AllBinary.getAt(this.geographicMapCellPositionFactory, AllBinary.getColumn(oldGeographicMapCellPosition), AllBinary.getRow(oldGeographicMapCellPosition) - Int32(1))
                else
                    return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                end
            elseif selector == Int32(3)
                if AllBinary.getRow(oldGeographicMapCellPosition) + Int32(1) < AllBinary.getRows(AllBinary.getAllBinaryTiledLayer(this))
                    return AllBinary.getAt(this.geographicMapCellPositionFactory, AllBinary.getColumn(oldGeographicMapCellPosition), AllBinary.getRow(oldGeographicMapCellPosition) + Int32(1))
                else
                    return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                end
            else
                return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            end
        end
end


function isOfFourDirections(this::BasicGeographicMap, oldGeographicMapCellPosition, newGeographicMapCellPosition)
        let
            local index::Int32 = Int32(0)
            while index < Int32(4)
            try
            if newGeographicMapCellPosition === AllBinary.getCellPositionNoThrow(this, index, oldGeographicMapCellPosition)
                return true
            end
            finally
                index += Int32(1)
            end
            end
        end
        return false
end


function getCellPositionAtXY(this::BasicGeographicMap, x, y)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(this)
        local i_column::Int32 = AllBinary.abs(this.mathUtil, x ÷ AllBinary.getCellHeight(allBinaryTiledLayer))
        local i_row::Int32 = AllBinary.abs(this.mathUtil, y ÷ AllBinary.getCellWidth(allBinaryTiledLayer))
        return AllBinary.getAt(this.geographicMapCellPositionFactory, i_column, i_row)
end


function getCellPositionAtXYNoThrow(this::BasicGeographicMap, x, y)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(this)
        local i_column::Int32 = AllBinary.abs(this.mathUtil, x ÷ AllBinary.getCellHeight(allBinaryTiledLayer))
        local i_row::Int32 = AllBinary.abs(this.mathUtil, y ÷ AllBinary.getCellWidth(allBinaryTiledLayer))
        if AllBinary.getColumns(allBinaryTiledLayer) > i_column && AllBinary.getRows(allBinaryTiledLayer) > i_row
            try
                return AllBinary.getAt(this.geographicMapCellPositionFactory, i_column, i_row)
            catch e
                return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            end
        else
            return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        end
end


function isOnMap(this::BasicGeographicMap, geographicMapCellPosition)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(this)
        local i_column::Int32 = AllBinary.getColumn(geographicMapCellPosition)
        local i_row::Int32 = AllBinary.getRow(geographicMapCellPosition)
        if AllBinary.getColumns(allBinaryTiledLayer) > i_column && AllBinary.getRows(allBinaryTiledLayer) > i_row
            return true
        else
            return false
        end
end


function getCellPositionAtNoThrow(this::BasicGeographicMap, x, y, x2, y2, geographicMapCellPositionList)
        AllBinary.clear(geographicMapCellPositionList)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(this)
        local i_columnMin::Int32 = AllBinary.abs(this.mathUtil, x ÷ AllBinary.getCellHeight(allBinaryTiledLayer))
        local i_rowMin::Int32 = AllBinary.abs(this.mathUtil, y ÷ AllBinary.getCellWidth(allBinaryTiledLayer))
        local i_columnMax::Int32 = AllBinary.abs(this.mathUtil, x2 ÷ AllBinary.getCellHeight(allBinaryTiledLayer)) + Int32(1)
        local i_rowMax::Int32 = AllBinary.abs(this.mathUtil, y2 ÷ AllBinary.getCellWidth(allBinaryTiledLayer)) + Int32(1)
        let
            local columnIndex::Int32 = i_columnMin
            while columnIndex < i_columnMax
            try
            let
                local rowIndex::Int32 = i_rowMin
                while rowIndex < i_rowMax
                try
                if AllBinary.getColumns(allBinaryTiledLayer) > columnIndex && AllBinary.getRows(allBinaryTiledLayer) > rowIndex
                    AllBinary.add(geographicMapCellPositionList, AllBinary.getAt(this.geographicMapCellPositionFactory, columnIndex, rowIndex))
                end
                finally
                    rowIndex += Int32(1)
                end
                end
            end
            finally
                columnIndex += Int32(1)
            end
            end
        end
        return geographicMapCellPositionList
end


function getCellPositionsAt(this::BasicGeographicMap, layer, currentCellPositionArray, cellPositionArray)
        local hasChanged::Bool = false
        local size::Int32 = jArrayLength(cellPositionArray)
        local size2::Int32 = jArrayLength(cellPositionArray[Int32(0) + 1])
        local xPortion::Int32 = AllBinary.getXP(layer) ÷ (size - Int32(1))
        local yPortion::Int32 = AllBinary.getYP(layer) ÷ (size - Int32(1))
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            let
                local index2::Int32 = Int32(0)
                while index2 < size2
                try
                local x::Int32 = xPortion * index
                local y::Int32 = yPortion * index
                cellPositionArray[index + 1][index2 + 1] = AllBinary.getCellPositionAtXY(this, x, y)
                if currentCellPositionArray[index + 1][index2 + 1] != cellPositionArray[index + 1][index2 + 1]
                    hasChanged = true
                end
                finally
                    index2 += Int32(1)
                end
                end
            end
            finally
                index += Int32(1)
            end
            end
        end
        return hasChanged
end


function getCellTypeAtXY(this::BasicGeographicMap, x, y)
        local cellPosition = AllBinary.getCellPositionAtXY(this, x, y)
        return AllBinary.getCellTypeAt(this, cellPosition)
end


function getGeographicMapCellPositionFactory(this::BasicGeographicMap)
        return this.geographicMapCellPositionFactory
end


function getGeographicMapCellPositionFactoryInterface(this::BasicGeographicMap)
        return this.geographicMapCellPositionFactoryInterface
end


function getGeographicMapCellTypeFactory(this::BasicGeographicMap)
        return this.geographicMapCellTypeFactory
end


function getId(this::BasicGeographicMap)
        return AllBinary.getId(this)
end


function getName(this::BasicGeographicMap)
        return AllBinary.getName(this)
end


function reset(this::BasicGeographicMap)
        AllBinary.reset(this)
        nothing
end


function getAllBinaryTiledLayer(this::BasicGeographicMap)
        return AllBinary.getAllBinaryTiledLayer(this)
end


function getCellTypeFromMapCellTypeInt(this::BasicGeographicMap, cellTypeId)
        return AllBinary.getCellTypeFromMapCellTypeInt(this, cellTypeId)
end


function getCellTypeAt(this::BasicGeographicMap, cellPosition)
        return AllBinary.getCellTypeAt(this, cellPosition)
end


function getForegroundBasicColor(this::BasicGeographicMap)
        return AllBinary.getForegroundBasicColor(this)
end


function getBackgroundBasicColor(this::BasicGeographicMap)
        return AllBinary.getBackgroundBasicColor(this)
end

