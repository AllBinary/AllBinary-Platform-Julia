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
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.graphics.CellPosition
# java-import org.allbinary.graphics.CellPositionFactory
# java-import org.allbinary.layer.AllBinaryLayer

mutable struct DropCellPositionHistory <: JObject
    cellPositionFactory_pDropCellPositionHistory::Any
    positionList_pDropCellPositionHistory::Any
    layerList_pDropCellPositionHistory::Any
    DropCellPositionHistory() = new(nothing, nothing, nothing)
end

const DropCellPositionHistory_SINGLETONValue = Ref{Any}(nothing)
const DropCellPositionHistory_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{DropCellPositionHistory})
    if !DropCellPositionHistory_SINGLETONSet[]
        DropCellPositionHistory_SINGLETONSet[] = true
        DropCellPositionHistory_SINGLETONValue[] = AllBinary.newDropCellPositionHistory()
    end
    DropCellPositionHistory_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{DropCellPositionHistory}, value)
    DropCellPositionHistory_SINGLETONSet[] = true
    DropCellPositionHistory_SINGLETONValue[] = value
end

function initFieldsDropCellPositionHistory(this::DropCellPositionHistory)
    this.cellPositionFactory_pDropCellPositionHistory = AllBinary.getInstance(CellPositionFactory)
    this.positionList_pDropCellPositionHistory = AllBinary.newBasicArrayListD()
    this.layerList_pDropCellPositionHistory = AllBinary.newBasicArrayListD()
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


function add(this::DropCellPositionHistory, cellPosition::jOverloadType(:CellPosition), layerInterface::jOverloadType(:AllBinaryLayer))
        AllBinary.add(this.positionList_pDropCellPositionHistory, cellPosition)
        AllBinary.add(this.layerList_pDropCellPositionHistory, layerInterface)
        nothing
end


function addAll(this::DropCellPositionHistory, list::jOverloadType(:BasicArrayList), layerInterface::jOverloadType(:AllBinaryLayer))
        let
            local index::Int32 = AllBinary.size(list) - (1 % Int32)
            while index >= (0 % Int32)
            try
            AllBinary.add(this, (AllBinary.get(list, index)), layerInterface)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function remove(this::DropCellPositionHistory, cellPosition::jOverloadType(:CellPosition))
        local index::Int32 = AllBinary.indexOf(this.positionList_pDropCellPositionHistory, cellPosition)
        if index >= (0 % Int32)
            AllBinary.removeAt(this.positionList_pDropCellPositionHistory, index)
            AllBinary.removeAt(this.layerList_pDropCellPositionHistory, index)
        end
        nothing
end


function removeAll(this::DropCellPositionHistory, layerInterface::jOverloadType(:AllBinaryLayer))
        local index::Int32 = (0 % Int32)
        while index != -(1 % Int32)
            index = AllBinary.indexOf(this.layerList_pDropCellPositionHistory, layerInterface)
            if index >= (0 % Int32)
                AllBinary.removeAt(this.positionList_pDropCellPositionHistory, index)
                AllBinary.removeAt(this.layerList_pDropCellPositionHistory, index)
            end
        end
        nothing
end


function clear(this::DropCellPositionHistory)
        AllBinary.clear(this.positionList_pDropCellPositionHistory)
        AllBinary.clear(this.layerList_pDropCellPositionHistory)
        nothing
end


function isCellPositionWithDrop(this::DropCellPositionHistory, cellPosition::jOverloadType(:CellPosition))
        return AllBinary.contains(this.positionList_pDropCellPositionHistory, cellPosition)
end


function anyCellPositionWithDrop(this::DropCellPositionHistory, list::jOverloadType(:BasicArrayList))
        let
            local index::Int32 = AllBinary.size(list) - (1 % Int32)
            while index >= (0 % Int32)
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


function getCellPositionWithDrop(this::DropCellPositionHistory, list::jOverloadType(:BasicArrayList))
        local cellPosition = nothing
        let
            local index::Int32 = AllBinary.size(list) - (1 % Int32)
            while index >= (0 % Int32)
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
        return this.cellPositionFactory_pDropCellPositionHistory.NONE
end


function getLayerInterface(this::DropCellPositionHistory, cellPosition::jOverloadType(:CellPosition))
        local index::Int32 = AllBinary.indexOf(this.positionList_pDropCellPositionHistory, cellPosition)
        if index >= (0 % Int32)
            return (AllBinary.get(this.layerList_pDropCellPositionHistory, index))
        else
            return staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
        end
end

