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
# java-import org.allbinary.game.layer.PathFindingLayerInterface
# java-import org.allbinary.game.layer.WaypointBehaviorBase
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.util.BasicArrayList

mutable struct WaypointLogHelper <: JObject
    WaypointLogHelper() = new()
end

const WaypointLogHelper_instanceValue = Ref{Any}(nothing)
const WaypointLogHelper_instanceSet = Ref(false)
function staticGet_instance(::Type{WaypointLogHelper})
    if !WaypointLogHelper_instanceSet[]
        WaypointLogHelper_instanceSet[] = true
        WaypointLogHelper_instanceValue[] = AllBinary.newWaypointLogHelper()
    end
    WaypointLogHelper_instanceValue[]
end
function staticSet_instance(::Type{WaypointLogHelper}, value)
    WaypointLogHelper_instanceSet[] = true
    WaypointLogHelper_instanceValue[] = value
end

function initFieldsWaypointLogHelper(this::WaypointLogHelper)
    nothing
end

function initWaypointLogHelper(this::WaypointLogHelper)
    initFieldsWaypointLogHelper(this)
end

function newWaypointLogHelper()
    this = WaypointLogHelper()
    initWaypointLogHelper(this)
    this
end


function getInstance(::Type{WaypointLogHelper})
        return staticGet_instance(WaypointLogHelper)
end


function onWaypointEvent(this::WaypointLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), advancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function addWaypointFromBuilding(this::WaypointLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), advancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function addWaypointFromBuildingList(this::WaypointLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), advancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), list::jOverloadType(:BasicArrayList))
        nothing
        nothing
end


function insertWaypoint(this::WaypointLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), index, rtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer), waypointName)
        nothing
        nothing
end


function insertWaypointList(this::WaypointLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), index, rtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer), waypointName, list::jOverloadType(:BasicArrayList))
        nothing
        nothing
end


function setRandomGeographicMapCellHistoryList(this::WaypointLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), pathsList::jOverloadType(:BasicArrayList))
        nothing
        nothing
end


function moveAwayFromBuilding(this::WaypointLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function needToMove(this::WaypointLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), unitWaypointBehavior::jOverloadType(:WaypointBehaviorBase))
        nothing
        nothing
end


function setRandomGeographicMapCellHistory(this::WaypointLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        nothing
        nothing
end


function setCurrentPathGeographicMapCellPosition(this::WaypointLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), existingCurrentPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), currentPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        nothing
        nothing
end


function setNextUnvisitedPathGeographicMapCellPosition(this::WaypointLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), existingNextUnvisitedPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), nextUnvisitedPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        nothing
        nothing
end

