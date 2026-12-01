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
# package org.allbinary.media.graphics.geography.map.drop

mutable struct DropCellPositionHistory <: JObject
    cellPositionFactory::Any
    positionList::Any
    layerList::Any
    DropCellPositionHistory() = new()
end

const DropCellPositionHistory_SINGLETONValue = Ref{Any}(nothing)
const DropCellPositionHistory_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{DropCellPositionHistory})
    if !DropCellPositionHistory_SINGLETONSet[]
        DropCellPositionHistory_SINGLETONSet[] = true
        DropCellPositionHistory_SINGLETONValue[] = newDropCellPositionHistory()
    end
    DropCellPositionHistory_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{DropCellPositionHistory}, value)
    DropCellPositionHistory_SINGLETONSet[] = true
    DropCellPositionHistory_SINGLETONValue[] = value
end

function initFieldsDropCellPositionHistory(this::DropCellPositionHistory)
    this.cellPositionFactory = nothing
    this.positionList = nothing
    this.layerList = nothing
    this.cellPositionFactory = AllBinary.getInstance(CellPositionFactory)
    this.positionList = newBasicArrayListD()
    this.layerList = newBasicArrayListD()
    nothing
end

function initDropCellPositionHistory(this::DropCellPositionHistory)
    initFieldsDropCellPositionHistory(this)
end

function newDropCellPositionHistory()
    this = DropCellPositionHistory()
    initDropCellPositionHistory(this)
    this
end


function getInstance(::Type{DropCellPositionHistory})
        return staticGet_SINGLETON(DropCellPositionHistory)
end


function add(this::DropCellPositionHistory, cellPosition, layerInterface)
        AllBinary.add(this.positionList, cellPosition)
        AllBinary.add(this.layerList, layerInterface)
        nothing
end


function addAll(this::DropCellPositionHistory, list, layerInterface)
        let
            local index::Int32 = AllBinary.size(list) - Int32(1)
            while index >= Int32(0)
            try
            AllBinary.add(this, (AllBinary.get(list, index)), layerInterface)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function remove(this::DropCellPositionHistory, cellPosition)
        local index::Int32 = AllBinary.indexOf(this.positionList, cellPosition)
        if index >= Int32(0)
            AllBinary.removeAt(this.positionList, index)
            AllBinary.removeAt(this.layerList, index)
        end
        nothing
end


function removeAll(this::DropCellPositionHistory, layerInterface)
        local index::Int32 = Int32(0)
        while index != -Int32(1)
            index = AllBinary.indexOf(this.layerList, layerInterface)
            if index >= Int32(0)
                AllBinary.removeAt(this.positionList, index)
                AllBinary.removeAt(this.layerList, index)
            end
        end
        nothing
end


function clear(this::DropCellPositionHistory)
        AllBinary.clear(this.positionList)
        AllBinary.clear(this.layerList)
        nothing
end


function isCellPositionWithDrop(this::DropCellPositionHistory, cellPosition)
        return AllBinary.contains(this.positionList, cellPosition)
end


function anyCellPositionWithDrop(this::DropCellPositionHistory, list)
        let
            local index::Int32 = AllBinary.size(list) - Int32(1)
            while index >= Int32(0)
            try
            if AllBinary.isCellPositionWithDrop(this, (AllBinary.get(list, index)))
                return true
            end
            finally
                index -= Int32(1)
            end
            end
        end
        return false
end


function getCellPositionWithDrop(this::DropCellPositionHistory, list)
        local cellPosition = nothing
        let
            local index::Int32 = AllBinary.size(list) - Int32(1)
            while index >= Int32(0)
            try
            cellPosition = (AllBinary.get(list, index))
            if AllBinary.isCellPositionWithDrop(this, cellPosition)
                return cellPosition
            end
            finally
                index -= Int32(1)
            end
            end
        end
        return this.cellPositionFactory.NONE
end


function getLayerInterface(this::DropCellPositionHistory, cellPosition)
        local index::Int32 = AllBinary.indexOf(this.positionList, cellPosition)
        if index >= Int32(0)
            return (AllBinary.get(this.layerList, index))
        else
            return staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
        end
end

