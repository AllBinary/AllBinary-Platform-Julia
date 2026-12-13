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
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.layer.Layer
# java-import org.allbinary.logic.math.MathUtil
# java-import org.allbinary.util.BasicArrayList
# java-interfaces BasicGeographicMap GeographicMapInterface

# extends SimpleGeographicMap: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicGeographicMap <: JObject
    mathUtil_pBasicGeographicMap::Any
    geographicMapCellPositionFactory_pBasicGeographicMap::Any
    geographicMapCellPositionFactoryInterface_pBasicGeographicMap::Any
    geographicMapCellTypeFactory_pBasicGeographicMap::Any
    BasicGeographicMap() = new(nothing, nothing, nothing, nothing)
end

const BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue = Ref{Any}(nothing)
const BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet = Ref(false)
function staticGet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(::Type{BasicGeographicMap})
    if !BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet[]
        BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet[] = true
        BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue[] = jNewArray(Any, (0 % Int32), nothing)
    end
    BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue[]
end
function staticSet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(::Type{BasicGeographicMap}, value)
    BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYSet[] = true
    BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAYValue[] = value
end

function initFieldsBasicGeographicMap(this::BasicGeographicMap)
    this.mathUtil_pBasicGeographicMap = AllBinary.getInstance(MathUtil)
    
    
    
    nothing
end


function initBasicGeographicMap(this::BasicGeographicMap, id::jOverloadType(:Integer), name, cellTypeIdToGeographicMapCellType, tiledLayer::jOverloadType(:AllBinaryTiledLayer), foregroundBasicColor::jOverloadType(:BasicColor), backgroundBasicColor::jOverloadType(:BasicColor), geographicMapCellPositionFactoryInterface::jOverloadType(:GeographicMapCellPositionFactoryInterface), geographicMapCellPositionBaseFactory::jOverloadType(:GeographicMapCellPositionBaseFactory), geographicMapCellTypeFactory::jOverloadType(:GeographicMapCellTypeFactory))
        jInitBase(:SimpleGeographicMap, this, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
        initFieldsBasicGeographicMap(this)
        this.geographicMapCellPositionFactoryInterface_pBasicGeographicMap = geographicMapCellPositionFactoryInterface
        this.geographicMapCellPositionFactory_pBasicGeographicMap = AllBinary.getInstance(geographicMapCellPositionBaseFactory, this)
        this.geographicMapCellTypeFactory_pBasicGeographicMap = geographicMapCellTypeFactory
        nothing
end

function newBasicGeographicMap(id::jOverloadType(:Integer), name, cellTypeIdToGeographicMapCellType, tiledLayer::jOverloadType(:AllBinaryTiledLayer), foregroundBasicColor::jOverloadType(:BasicColor), backgroundBasicColor::jOverloadType(:BasicColor), geographicMapCellPositionFactoryInterface::jOverloadType(:GeographicMapCellPositionFactoryInterface), geographicMapCellPositionBaseFactory::jOverloadType(:GeographicMapCellPositionBaseFactory), geographicMapCellTypeFactory::jOverloadType(:GeographicMapCellTypeFactory))
    initializeJavaClass(BasicGeographicMap)
    this = BasicGeographicMap()
    initBasicGeographicMap(this, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
    this
end


function getCellPosition(this::BasicGeographicMap, direction, oldGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        let selector = direction
            if selector == (0 % Int32)
                return AllBinary.getAt(this.geographicMapCellPositionFactory_pBasicGeographicMap, AllBinary.getColumn(oldGeographicMapCellPosition) - (1 % Int32), AllBinary.getRow(oldGeographicMapCellPosition))
            elseif selector == (1 % Int32)
                return AllBinary.getAt(this.geographicMapCellPositionFactory_pBasicGeographicMap, jAdd(AllBinary.getColumn(oldGeographicMapCellPosition), (1 % Int32)), AllBinary.getRow(oldGeographicMapCellPosition))
            elseif selector == (2 % Int32)
                return AllBinary.getAt(this.geographicMapCellPositionFactory_pBasicGeographicMap, AllBinary.getColumn(oldGeographicMapCellPosition), AllBinary.getRow(oldGeographicMapCellPosition) - (1 % Int32))
            elseif selector == (3 % Int32)
                return AllBinary.getAt(this.geographicMapCellPositionFactory_pBasicGeographicMap, AllBinary.getColumn(oldGeographicMapCellPosition), jAdd(AllBinary.getRow(oldGeographicMapCellPosition), (1 % Int32)))
            else
                throw(jNewException("Exception", "Only Four Directions"))
            end
        end
end


function getCellPositionNoThrow(this::BasicGeographicMap, direction, oldGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        let selector = direction
            if selector == (0 % Int32)
                if AllBinary.getColumn(oldGeographicMapCellPosition) - (1 % Int32) >= (0 % Int32)
                    return AllBinary.getAt(this.geographicMapCellPositionFactory_pBasicGeographicMap, AllBinary.getColumn(oldGeographicMapCellPosition) - (1 % Int32), AllBinary.getRow(oldGeographicMapCellPosition))
                else
                    return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                end
            elseif selector == (1 % Int32)
                if jAdd(AllBinary.getColumn(oldGeographicMapCellPosition), (1 % Int32)) < AllBinary.getColumns(AllBinary.getAllBinaryTiledLayer(this))
                    return AllBinary.getAt(this.geographicMapCellPositionFactory_pBasicGeographicMap, jAdd(AllBinary.getColumn(oldGeographicMapCellPosition), (1 % Int32)), AllBinary.getRow(oldGeographicMapCellPosition))
                else
                    return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                end
            elseif selector == (2 % Int32)
                if AllBinary.getRow(oldGeographicMapCellPosition) - (1 % Int32) >= (0 % Int32)
                    return AllBinary.getAt(this.geographicMapCellPositionFactory_pBasicGeographicMap, AllBinary.getColumn(oldGeographicMapCellPosition), AllBinary.getRow(oldGeographicMapCellPosition) - (1 % Int32))
                else
                    return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                end
            elseif selector == (3 % Int32)
                if jAdd(AllBinary.getRow(oldGeographicMapCellPosition), (1 % Int32)) < AllBinary.getRows(AllBinary.getAllBinaryTiledLayer(this))
                    return AllBinary.getAt(this.geographicMapCellPositionFactory_pBasicGeographicMap, AllBinary.getColumn(oldGeographicMapCellPosition), jAdd(AllBinary.getRow(oldGeographicMapCellPosition), (1 % Int32)))
                else
                    return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                end
            else
                return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            end
        end
end


function isOfFourDirections(this::BasicGeographicMap, oldGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), newGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        let
            local index::Int32 = (0 % Int32)
            while index < (4 % Int32)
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
        local i_column::Int32 = AllBinary.abs(this.mathUtil_pBasicGeographicMap, jDivide(x, AllBinary.getCellHeight(allBinaryTiledLayer)))
        local i_row::Int32 = AllBinary.abs(this.mathUtil_pBasicGeographicMap, jDivide(y, AllBinary.getCellWidth(allBinaryTiledLayer)))
        return AllBinary.getAt(this.geographicMapCellPositionFactory_pBasicGeographicMap, i_column, i_row)
end


function getCellPositionAtXYNoThrow(this::BasicGeographicMap, x, y)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(this)
        local i_column::Int32 = AllBinary.abs(this.mathUtil_pBasicGeographicMap, jDivide(x, AllBinary.getCellHeight(allBinaryTiledLayer)))
        local i_row::Int32 = AllBinary.abs(this.mathUtil_pBasicGeographicMap, jDivide(y, AllBinary.getCellWidth(allBinaryTiledLayer)))
        if AllBinary.getColumns(allBinaryTiledLayer) > i_column && AllBinary.getRows(allBinaryTiledLayer) > i_row
            try
                return AllBinary.getAt(this.geographicMapCellPositionFactory_pBasicGeographicMap, i_column, i_row)
            catch e
                return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            end
        else
            return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        end
end


function isOnMap(this::BasicGeographicMap, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(this)
        local i_column::Int32 = AllBinary.getColumn(geographicMapCellPosition)
        local i_row::Int32 = AllBinary.getRow(geographicMapCellPosition)
        if AllBinary.getColumns(allBinaryTiledLayer) > i_column && AllBinary.getRows(allBinaryTiledLayer) > i_row
            return true
        else
            return false
        end
end


function getCellPositionAtNoThrow(this::BasicGeographicMap, x, y, x2, y2, geographicMapCellPositionList::jOverloadType(:BasicArrayList))
        AllBinary.clear(geographicMapCellPositionList)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(this)
        local i_columnMin::Int32 = AllBinary.abs(this.mathUtil_pBasicGeographicMap, jDivide(x, AllBinary.getCellHeight(allBinaryTiledLayer)))
        local i_rowMin::Int32 = AllBinary.abs(this.mathUtil_pBasicGeographicMap, jDivide(y, AllBinary.getCellWidth(allBinaryTiledLayer)))
        local i_columnMax::Int32 = jAdd(AllBinary.abs(this.mathUtil_pBasicGeographicMap, jDivide(x2, AllBinary.getCellHeight(allBinaryTiledLayer))), (1 % Int32))
        local i_rowMax::Int32 = jAdd(AllBinary.abs(this.mathUtil_pBasicGeographicMap, jDivide(y2, AllBinary.getCellWidth(allBinaryTiledLayer))), (1 % Int32))
        let
            local columnIndex::Int32 = i_columnMin
            while columnIndex < i_columnMax
            try
            let
                local rowIndex::Int32 = i_rowMin
                while rowIndex < i_rowMax
                try
                if AllBinary.getColumns(allBinaryTiledLayer) > columnIndex && AllBinary.getRows(allBinaryTiledLayer) > rowIndex
                    AllBinary.add(geographicMapCellPositionList, AllBinary.getAt(this.geographicMapCellPositionFactory_pBasicGeographicMap, columnIndex, rowIndex))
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


function getCellPositionsAt(this::BasicGeographicMap, layer::jOverloadType(:Layer), currentCellPositionArray, cellPositionArray)
        local hasChanged::Bool = false
        local size::Int32 = jArrayLength(cellPositionArray)
        local size2::Int32 = jArrayLength(cellPositionArray[(0 % Int32) + 1])
        local xPortion::Int32 = jDivide(AllBinary.getXP(layer), (size - (1 % Int32)))
        local yPortion::Int32 = jDivide(AllBinary.getYP(layer), (size - (1 % Int32)))
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            let
                local index2::Int32 = (0 % Int32)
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
        return this.geographicMapCellPositionFactory_pBasicGeographicMap
end


function getGeographicMapCellPositionFactoryInterface(this::BasicGeographicMap)
        return this.geographicMapCellPositionFactoryInterface_pBasicGeographicMap
end


function getGeographicMapCellTypeFactory(this::BasicGeographicMap)
        return this.geographicMapCellTypeFactory_pBasicGeographicMap
end


function getId(this::BasicGeographicMap)
        return jSuperInvoke(AllBinary.getId, SimpleGeographicMap, this)
end


function getName(this::BasicGeographicMap)
        return jSuperInvoke(AllBinary.getName, SimpleGeographicMap, this)
end


function reset(this::BasicGeographicMap)
        jSuperInvoke(AllBinary.reset, SimpleGeographicMap, this)
        nothing
end


function getAllBinaryTiledLayer(this::BasicGeographicMap)
        return jSuperInvoke(AllBinary.getAllBinaryTiledLayer, SimpleGeographicMap, this)
end


function getCellTypeFromMapCellTypeInt(this::BasicGeographicMap, cellTypeId)
        return jSuperInvoke(AllBinary.getCellTypeFromMapCellTypeInt, SimpleGeographicMap, this, cellTypeId)
end


function getCellTypeAt(this::BasicGeographicMap, cellPosition::jOverloadType(:GeographicMapCellPosition))
        return jSuperInvoke(AllBinary.getCellTypeAt, SimpleGeographicMap, this, cellPosition)
end


function getForegroundBasicColor(this::BasicGeographicMap)
        return jSuperInvoke(AllBinary.getForegroundBasicColor, SimpleGeographicMap, this)
end


function getBackgroundBasicColor(this::BasicGeographicMap)
        return jSuperInvoke(AllBinary.getBackgroundBasicColor, SimpleGeographicMap, this)
end

