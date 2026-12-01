#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

mutable struct WaypointCellPositionHistory <: JObject
    positionList::Any
    layerList::Any
    WaypointCellPositionHistory() = new()
end

const WaypointCellPositionHistory_SINGLETONValue = Ref{Any}(nothing)
const WaypointCellPositionHistory_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{WaypointCellPositionHistory})
    if !WaypointCellPositionHistory_SINGLETONSet[]
        WaypointCellPositionHistory_SINGLETONSet[] = true
        WaypointCellPositionHistory_SINGLETONValue[] = newWaypointCellPositionHistory()
    end
    WaypointCellPositionHistory_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{WaypointCellPositionHistory}, value)
    WaypointCellPositionHistory_SINGLETONSet[] = true
    WaypointCellPositionHistory_SINGLETONValue[] = value
end

function initFieldsWaypointCellPositionHistory(this::WaypointCellPositionHistory)
    this.positionList = nothing
    this.layerList = nothing
    this.positionList = newBasicArrayListD()
    this.layerList = newBasicArrayListD()
    nothing
end

function initWaypointCellPositionHistory(this::WaypointCellPositionHistory)
    initFieldsWaypointCellPositionHistory(this)
end

function newWaypointCellPositionHistory()
    this = WaypointCellPositionHistory()
    initWaypointCellPositionHistory(this)
    this
end


function getInstance(::Type{WaypointCellPositionHistory})
        return staticGet_SINGLETON(WaypointCellPositionHistory)
end


function add(this::WaypointCellPositionHistory, cellPosition, layerInterface)
        AllBinary.add(this.positionList, cellPosition)
        AllBinary.add(this.layerList, layerInterface)
        nothing
end


function addList(this::WaypointCellPositionHistory, list, layerInterface)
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


function remove(this::WaypointCellPositionHistory, cellPosition)
        local index::Int32 = AllBinary.indexOf(this.positionList, cellPosition)
        if index >= Int32(0)
            AllBinary.removeAt(this.positionList, index)
            AllBinary.removeAt(this.layerList, index)
        end
        nothing
end


function removeLayer(this::WaypointCellPositionHistory, layerInterface)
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


function clear(this::WaypointCellPositionHistory)
        AllBinary.clear(this.positionList)
        AllBinary.clear(this.layerList)
        nothing
end


function isCellPositionWithDrop(this::WaypointCellPositionHistory, cellPosition)
        return AllBinary.contains(this.positionList, cellPosition)
end


function anyCellPositionWithDrop(this::WaypointCellPositionHistory, list)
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


function getLayerInterface(this::WaypointCellPositionHistory, cellPosition)
        local index::Int32 = AllBinary.indexOf(this.positionList, cellPosition)
        if index >= Int32(0)
            return (AllBinary.get(this.layerList, index))
        else
            return staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
        end
end

