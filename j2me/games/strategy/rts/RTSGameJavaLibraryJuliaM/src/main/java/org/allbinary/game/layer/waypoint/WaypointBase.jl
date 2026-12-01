#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

mutable struct WaypointBase <: JObject
    connectedWaypointList::Any
    sound::Any
    allBinaryGameLayerManagerP::Any
    WaypointBase() = new()
end

const WaypointBase_NULL_WAYPOINT_BASEValue = Ref{Any}(nothing)
const WaypointBase_NULL_WAYPOINT_BASESet = Ref(false)
function staticGet_NULL_WAYPOINT_BASE(::Type{WaypointBase})
    if !WaypointBase_NULL_WAYPOINT_BASESet[]
        WaypointBase_NULL_WAYPOINT_BASESet[] = true
        WaypointBase_NULL_WAYPOINT_BASEValue[] = newWaypointBase(AllBinary.getInstance(NoSound))
    end
    WaypointBase_NULL_WAYPOINT_BASEValue[]
end
function staticSet_NULL_WAYPOINT_BASE(::Type{WaypointBase}, value)
    WaypointBase_NULL_WAYPOINT_BASESet[] = true
    WaypointBase_NULL_WAYPOINT_BASEValue[] = value
end

function initFieldsWaypointBase(this::WaypointBase)
    this.connectedWaypointList = nothing
    this.sound = nothing
    this.allBinaryGameLayerManagerP = nothing
    this.connectedWaypointList = newBasicArrayListD()
    
    this.allBinaryGameLayerManagerP = AllBinary.getNullInstance(AllBinaryGameLayerManager)
    nothing
end


function initWaypointBase(this::WaypointBase, sound)
        initFieldsWaypointBase(this)
        this.sound = sound
        nothing
end

function newWaypointBase(sound)
    this = WaypointBase()
    initWaypointBase(this, sound)
    this
end


function getSound(this::WaypointBase)
        return this.sound
end


function setAllBinaryGameLayerManager(this::WaypointBase, allBinaryGameLayerManager)
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager
        nothing
end


function getConnectedWaypointList(this::WaypointBase)
        return this.connectedWaypointList
end


function onEvent(this::WaypointBase, eventObject)
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function getPathFindingInfo(this::WaypointBase, geographicMapCellPosition)
        throw(jNewException("RuntimeException", ""))
end


function getPathsList(this::WaypointBase, geographicMapCellPosition, pathFindingInfo, multipassState)
        throw(jNewException("RuntimeException", ""))
end


function getPathsListRunnable(this::WaypointBase, geographicMapCellPosition)
        throw(jNewException("RuntimeException", ""))
end


function getPathsListFromCacheOnly(this::WaypointBase, geographicMapCellPosition)
        throw(jNewException("RuntimeException", ""))
end


function visit(this::WaypointBase, unitLayer)
        nothing
        nothing
end


function reset(this::WaypointBase)
        nothing
        nothing
end


function getType(this::WaypointBase)
        return Int32(0)
end

