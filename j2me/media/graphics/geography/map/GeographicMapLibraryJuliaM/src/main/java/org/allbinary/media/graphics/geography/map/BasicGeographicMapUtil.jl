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
# java-import org.allbinary.layer.Layer
# java-import org.allbinary.logic.communication.log.LogUtil

mutable struct BasicGeographicMapUtil <: JObject
    logUtil::Any
    BasicGeographicMapUtil() = new(nothing)
end

const BasicGeographicMapUtil_instanceValue = Ref{Any}(nothing)
const BasicGeographicMapUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{BasicGeographicMapUtil})
    if !BasicGeographicMapUtil_instanceSet[]
        BasicGeographicMapUtil_instanceSet[] = true
        BasicGeographicMapUtil_instanceValue[] = AllBinary.newBasicGeographicMapUtil()
    end
    BasicGeographicMapUtil_instanceValue[]
end
function staticSet_instance(::Type{BasicGeographicMapUtil}, value)
    BasicGeographicMapUtil_instanceSet[] = true
    BasicGeographicMapUtil_instanceValue[] = value
end

function initFieldsBasicGeographicMapUtil(this::BasicGeographicMapUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initBasicGeographicMapUtil(this::BasicGeographicMapUtil)
    initFieldsBasicGeographicMapUtil(this)
end

function newBasicGeographicMapUtil()
    this = BasicGeographicMapUtil()
    initBasicGeographicMapUtil(this)
    this
end


function getInstance(::Type{BasicGeographicMapUtil})
        return staticGet_instance(BasicGeographicMapUtil)
end


function getBorderingRow(this::BasicGeographicMapUtil, direction, oldGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local LOCATION_CHANGE::Int32 = (1 % Int32)
        let selector = direction
            if selector == (0 % Int32)
                return AllBinary.getRow(oldGeographicMapCellPosition)
            elseif selector == (1 % Int32)
                return AllBinary.getRow(oldGeographicMapCellPosition)
            elseif selector == (2 % Int32)
                return jAdd(AllBinary.getRow(oldGeographicMapCellPosition), LOCATION_CHANGE)
            elseif selector == (3 % Int32)
                return AllBinary.getRow(oldGeographicMapCellPosition) - LOCATION_CHANGE
            else
                throw(jNewException("Exception", "Only Four Directions"))
            end
        end
end


function getBorderingColumn(this::BasicGeographicMapUtil, direction, oldGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local LOCATION_CHANGE::Int32 = (1 % Int32)
        let selector = direction
            if selector == (0 % Int32)
                return AllBinary.getColumn(oldGeographicMapCellPosition) - LOCATION_CHANGE
            elseif selector == (1 % Int32)
                return jAdd(AllBinary.getColumn(oldGeographicMapCellPosition), LOCATION_CHANGE)
            elseif selector == (2 % Int32)
                return AllBinary.getColumn(oldGeographicMapCellPosition)
            elseif selector == (3 % Int32)
                return AllBinary.getColumn(oldGeographicMapCellPosition)
            else
                throw(jNewException("Exception", "Only Four Directions"))
            end
        end
end


function isSameCellPosition(this::BasicGeographicMapUtil, fromGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), toGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local fromColumn::Int32 = AllBinary.getColumn(fromGeographicMapCellPosition)
        local fromRow::Int32 = AllBinary.getRow(fromGeographicMapCellPosition)
        local goColumn::Int32 = AllBinary.getColumn(toGeographicMapCellPosition)
        local goRow::Int32 = AllBinary.getRow(toGeographicMapCellPosition)
        if fromColumn == goColumn && fromRow == goRow
            return true
        else
            return false
        end
end


function createAllBinaryTiledLayerArray(this::BasicGeographicMapUtil, geographicMapInterfaceArray)
        local tiledLayerArray = jNewArray(Any, jArrayLength(geographicMapInterfaceArray), nothing)
        return AllBinary.getAllBinaryTiledLayerArray(this, geographicMapInterfaceArray, tiledLayerArray, (0 % Int32))
end


function getAllBinaryTiledLayerArray(this::BasicGeographicMapUtil, geographicMapInterfaceArray, tiledLayerArray, startIndex)
        local geographicMapInterface = nothing
        local size::Int32 = jArrayLength(geographicMapInterfaceArray)
        local count::Int32 = (0 % Int32)
        let
            local index::Int32 = size + startIndex
            while (index -= Int32(1)) >= startIndex
            try
            geographicMapInterface = geographicMapInterfaceArray[index + 1]
            tiledLayerArray[(let old = count; count += Int32(1); old end) + 1] = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
            finally
            end
            end
        end
        return tiledLayerArray
end


function move(this::BasicGeographicMapUtil, geographicMapInterfaceArray, dx, dy)
        local geographicMapInterface = nothing
        local size::Int32 = jArrayLength(geographicMapInterfaceArray)
        let
            local index::Int32 = size
            while (index -= Int32(1)) >= (0 % Int32)
            try
            geographicMapInterface = geographicMapInterfaceArray[index + 1]
            AllBinary.moveDXY(AllBinary.getAllBinaryTiledLayer(geographicMapInterface), dx, dy)
            finally
            end
            end
        end
        nothing
end


function setPosition(this::BasicGeographicMapUtil, geographicMapInterfaceArray, x, y)
        local geographicMapInterface = nothing
        local size::Int32 = jArrayLength(geographicMapInterfaceArray)
        let
            local index::Int32 = size
            while (index -= Int32(1)) >= (0 % Int32)
            try
            geographicMapInterface = geographicMapInterfaceArray[index + 1]
            AllBinary.setPosition(AllBinary.getAllBinaryTiledLayer(geographicMapInterface), x, y, AllBinary.getZP(AllBinary.getAllBinaryTiledLayer(geographicMapInterface)))
            finally
            end
            end
        end
        nothing
end

