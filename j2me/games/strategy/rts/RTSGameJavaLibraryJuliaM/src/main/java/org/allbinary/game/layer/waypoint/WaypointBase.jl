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
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.PathFindingLayerInterface
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventListenerInterface
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.media.audio.NoSound
# java-import org.allbinary.media.audio.Sound
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.pathfinding.MultipassState
# java-import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-interfaces WaypointBase EventListenerInterface

mutable struct WaypointBase <: JObject
    connectedWaypointList_pWaypointBase::Any
    sound_pWaypointBase::Any
    allBinaryGameLayerManagerP::Any
    WaypointBase() = new(nothing, nothing, nothing)
end

const WaypointBase_NULL_WAYPOINT_BASEValue = Ref{Any}(nothing)
const WaypointBase_NULL_WAYPOINT_BASESet = Ref(false)
function staticGet_NULL_WAYPOINT_BASE(::Type{WaypointBase})
    if !WaypointBase_NULL_WAYPOINT_BASESet[]
        WaypointBase_NULL_WAYPOINT_BASESet[] = true
        WaypointBase_NULL_WAYPOINT_BASEValue[] = AllBinary.newWaypointBase(AllBinary.getInstance(NoSound))
    end
    WaypointBase_NULL_WAYPOINT_BASEValue[]
end
function staticSet_NULL_WAYPOINT_BASE(::Type{WaypointBase}, value)
    WaypointBase_NULL_WAYPOINT_BASESet[] = true
    WaypointBase_NULL_WAYPOINT_BASEValue[] = value
end

function initFieldsWaypointBase(this::WaypointBase)
    this.connectedWaypointList_pWaypointBase = AllBinary.newBasicArrayListD()
    
    this.allBinaryGameLayerManagerP = AllBinary.getNullInstance(AllBinaryGameLayerManager)
    nothing
end


function initWaypointBase(this::WaypointBase, sound::jOverloadType(:Sound))
        initFieldsWaypointBase(this)
        this.sound_pWaypointBase = sound
        nothing
end

function newWaypointBase(sound::jOverloadType(:Sound))
    initializeJavaClass(WaypointBase)
    this = WaypointBase()
    initWaypointBase(this, sound)
    this
end


function getSound(this::WaypointBase)
        return this.sound_pWaypointBase
end


function setAllBinaryGameLayerManager(this::WaypointBase, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager
        nothing
end


function getConnectedWaypointList(this::WaypointBase)
        return this.connectedWaypointList_pWaypointBase
end


function onEvent(this::WaypointBase, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function getPathFindingInfo(this::WaypointBase, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        throw(jNewException("RuntimeException", ""))
end


function getPathsList(this::WaypointBase, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), pathFindingInfo::jOverloadType(:PathFindingInfo), multipassState::jOverloadType(:MultipassState))
        throw(jNewException("RuntimeException", ""))
end


function getPathsListRunnable(this::WaypointBase, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        throw(jNewException("RuntimeException", ""))
end


function getPathsListFromCacheOnly(this::WaypointBase, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        throw(jNewException("RuntimeException", ""))
end


function visit(this::WaypointBase, unitLayer::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function reset(this::WaypointBase)
        nothing
        nothing
end


function getType(this::WaypointBase)
        return (0 % Int32)
end

