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

mutable struct WaypointLogHelper <: JObject
    WaypointLogHelper() = new()
end

const WaypointLogHelper_instanceValue = Ref{Any}(nothing)
const WaypointLogHelper_instanceSet = Ref(false)
function staticGet_instance(::Type{WaypointLogHelper})
    if !WaypointLogHelper_instanceSet[]
        WaypointLogHelper_instanceSet[] = true
        WaypointLogHelper_instanceValue[] = newWaypointLogHelper()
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


function onWaypointEvent(this::WaypointLogHelper, associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        nothing
        nothing
end


function addWaypointFromBuilding(this::WaypointLogHelper, associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        nothing
        nothing
end


function addWaypointFromBuildingList(this::WaypointLogHelper, associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list)
        nothing
        nothing
end


function insertWaypoint(this::WaypointLogHelper, associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName)
        nothing
        nothing
end


function insertWaypointList(this::WaypointLogHelper, associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list)
        nothing
        nothing
end


function setRandomGeographicMapCellHistoryList(this::WaypointLogHelper, associatedAdvancedRTSGameLayer, pathsList)
        nothing
        nothing
end


function moveAwayFromBuilding(this::WaypointLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function needToMove(this::WaypointLogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior)
        nothing
        nothing
end


function setRandomGeographicMapCellHistory(this::WaypointLogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function setCurrentPathGeographicMapCellPosition(this::WaypointLogHelper, associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition)
        nothing
        nothing
end


function setNextUnvisitedPathGeographicMapCellPosition(this::WaypointLogHelper, associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition)
        nothing
        nothing
end

