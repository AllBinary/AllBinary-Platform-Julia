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

mutable struct Waypoint2LogHelper <: JObject
    Waypoint2LogHelper() = new()
end

const Waypoint2LogHelper_instanceValue = Ref{Any}(nothing)
const Waypoint2LogHelper_instanceSet = Ref(false)
function staticGet_instance(::Type{Waypoint2LogHelper})
    if !Waypoint2LogHelper_instanceSet[]
        Waypoint2LogHelper_instanceSet[] = true
        Waypoint2LogHelper_instanceValue[] = newWaypoint2LogHelper()
    end
    Waypoint2LogHelper_instanceValue[]
end
function staticSet_instance(::Type{Waypoint2LogHelper}, value)
    Waypoint2LogHelper_instanceSet[] = true
    Waypoint2LogHelper_instanceValue[] = value
end

function initFieldsWaypoint2LogHelper(this::Waypoint2LogHelper)
    nothing
end

function initWaypoint2LogHelper(this::Waypoint2LogHelper)
    initFieldsWaypoint2LogHelper(this)
end

function newWaypoint2LogHelper()
    this = Waypoint2LogHelper()
    initWaypoint2LogHelper(this)
    this
end


function getInstance(::Type{Waypoint2LogHelper})
        return staticGet_instance(Waypoint2LogHelper)
end


function initRange(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, closeRange, sensorRange)
        nothing
        nothing
end


function processPossibleTarget(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        nothing
        nothing
end


function processSetTarget(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance)
        nothing
        nothing
end


function processPossibleTargetCloser(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance)
        nothing
        nothing
end


function setTarget(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, layerInterface, anotherTargetDistance)
        nothing
        nothing
end


function setTargetPath(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function setTargetPathIgnoreNewPath(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior2)
        nothing
        nothing
end


function processWaypoint(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, targetLayer, size)
        nothing
        nothing
end


function processWaypointTracked(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior2)
        nothing
        nothing
end


function processWaypointTrackedVisit(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, geographicMapCellPosition)
        nothing
        nothing
end


function processWaypointTrackedWithoutProgress(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, reason)
        nothing
        nothing
end


function wander(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function targetDestroyed(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function processTargeting(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, dx, dy)
        nothing
        nothing
end


function processTargetingNonWayPoint(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, dx, dy)
        nothing
        nothing
end


function removeWaypoint(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason)
        nothing
        nothing
end


function removeWaypointList(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list)
        nothing
        nothing
end


function removeWaypointClear(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function clearTarget(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end


function addWaypointFromUser(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        nothing
        nothing
end


function targetMovedSoRetarget(this::Waypoint2LogHelper, associatedAdvancedRTSGameLayer)
        nothing
        nothing
end

