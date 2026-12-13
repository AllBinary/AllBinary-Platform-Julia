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
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.game.layer.waypoint.WaypointBase
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.game.tick.TickableInterface
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.util.BasicArrayListS
# java-interfaces WaypointBehaviorBase TickableInterface

mutable struct WaypointBehaviorBase <: JObject
    ownedWaypointList_pWaypointBehaviorBase::Any
    waypointOverridesAttacking::Bool
    waypoint_pWaypointBehaviorBase::Any
    steeringVisitorList_pWaypointBehaviorBase::Any
    WaypointBehaviorBase() = new(nothing, false, nothing, nothing)
end


function initFieldsWaypointBehaviorBase(this::WaypointBehaviorBase)
    
    this.waypointOverridesAttacking = true
    this.waypoint_pWaypointBehaviorBase = staticGet_NULL_WAYPOINT_BASE(WaypointBase)
    this.steeringVisitorList_pWaypointBehaviorBase = AllBinary.newBasicArrayListD()
    nothing
end


function initWaypointBehaviorBase(this::WaypointBehaviorBase)
        initFieldsWaypointBehaviorBase(this)
        this.ownedWaypointList_pWaypointBehaviorBase = AllBinary.newBasicArrayListS((1 % Int32))
        nothing
end

function newWaypointBehaviorBase()
    initializeJavaClass(WaypointBehaviorBase)
    this = WaypointBehaviorBase()
    initWaypointBehaviorBase(this)
    this
end


function getName(this::WaypointBehaviorBase)
        return getName(getClass(this))
end


function isRunning(this::WaypointBehaviorBase)
        return false
end


function processTick(this::WaypointBehaviorBase, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        nothing
        nothing
end


function getOwnedWaypointList(this::WaypointBehaviorBase)
        return this.ownedWaypointList_pWaypointBehaviorBase
end


function getWaypoint(this::WaypointBehaviorBase)
        return this.waypoint_pWaypointBehaviorBase
end


function setWaypoint(this::WaypointBehaviorBase, waypoint::jOverloadType(:WaypointBase))
        this.waypoint_pWaypointBehaviorBase = waypoint
        nothing
end


function getSteeringVisitorList(this::WaypointBehaviorBase)
        return this.steeringVisitorList_pWaypointBehaviorBase
end


function getMovementLogicAsString(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function isWaypointListEmptyOrOnlyTargets(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function isInSensorRange(this::WaypointBehaviorBase, layerInterface::jOverloadType(:CollidableDestroyableDamageableLayer), targetDistance)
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


function setWaypointPathsList(this::WaypointBehaviorBase, waypointPathsList::jOverloadType(:BasicArrayList))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getWaypointPathsList(this::WaypointBehaviorBase)
        throw(jNewException("RuntimeException", ""))
end


function setTarget(this::WaypointBehaviorBase, layerInterface::jOverloadType(:PathFindingLayerInterface))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function setTargetWithDistance(this::WaypointBehaviorBase, layerInterface::jOverloadType(:PathFindingLayerInterface), anotherTargetDistance)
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

