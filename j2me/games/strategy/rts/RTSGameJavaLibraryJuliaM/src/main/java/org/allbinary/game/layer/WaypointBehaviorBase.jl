#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

mutable struct WaypointBehaviorBase <: JObject
    ownedWaypointList::Any
    waypointOverridesAttacking::Bool
    waypoint::Any
    steeringVisitorList::Any
    WaypointBehaviorBase() = new()
end


function initFieldsWaypointBehaviorBase(this::WaypointBehaviorBase)
    this.ownedWaypointList = nothing
    this.waypointOverridesAttacking = false
    this.waypoint = nothing
    this.steeringVisitorList = nothing
    
    this.waypointOverridesAttacking = true
    this.waypoint = staticGet_NULL_WAYPOINT_BASE(WaypointBase)
    this.steeringVisitorList = newBasicArrayListD()
    nothing
end


function initWaypointBehaviorBase(this::WaypointBehaviorBase)
        initFieldsWaypointBehaviorBase(this)
        this.ownedWaypointList = newBasicArrayListS(Int32(1))
        nothing
end

function newWaypointBehaviorBase()
    this = WaypointBehaviorBase()
    initWaypointBehaviorBase(this)
    this
end


function getName(this::WaypointBehaviorBase)
        return jClassName(this)
end


function isRunning(this::WaypointBehaviorBase)
        return false
end


function processTick(this::WaypointBehaviorBase, allBinaryLayerManager)
        nothing
        nothing
end


function getOwnedWaypointList(this::WaypointBehaviorBase)
        return this.ownedWaypointList
end


function getWaypoint(this::WaypointBehaviorBase)
        return this.waypoint
end


function setWaypoint(this::WaypointBehaviorBase, waypoint)
        this.waypoint = waypoint
        nothing
end


function getSteeringVisitorList(this::WaypointBehaviorBase)
        return this.steeringVisitorList
end


function getMovementLogicAsString(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function isWaypointListEmptyOrOnlyTargets(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function isInSensorRange(this::WaypointBehaviorBase, layerInterface, targetDistance)
        throw(jNewException("RuntimeException", ""))
end


function getCurrentTargetLayerInterface(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function getCurrentTargetingStateString(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function isTrackingWaypoint(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function getCurrentPathGeographicMapCellPosition(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function getCurrentGeographicMapCellHistory(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function isWaypointOverridesAttacking(this::WaypointBehaviorBase)
        return this.waypointOverridesAttacking
end


function getNextUnvisitedPathGeographicMapCellPosition(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function needToMove(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function setWaypointPathsList(this::WaypointBehaviorBase, waypointPathsList)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getWaypointPathsList(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function setTarget(this::WaypointBehaviorBase, layerInterface)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function setTargetWithDistance(this::WaypointBehaviorBase, layerInterface, anotherTargetDistance)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function clearTarget(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function updatePathOnTargetMove(this::WaypointBehaviorBase, reason)
        nothing
        nothing
end

