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
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.math.PositionStrings
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.util.BasicArrayList

# extends Waypoint2LogHelper: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct Waypoint2SelectedLogHelper <: JObject
    logUtil::Any
    commonSeps_pWaypoint2SelectedLogHelper::Any
    positionStrings_pWaypoint2SelectedLogHelper::Any
    stringUtil_pWaypoint2SelectedLogHelper::Any
    ENEMY_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper::Any
    CLOSE_RANGE_pWaypoint2SelectedLogHelper::Any
    SENSOR_RANGE_pWaypoint2SelectedLogHelper::Any
    ONLY_TARGETS_pWaypoint2SelectedLogHelper::Any
    SHORTER_THAN_CURRENT_TARGET_DISTANCE_pWaypoint2SelectedLogHelper::Any
    CURRENT_TARGET_DESTROYED_pWaypoint2SelectedLogHelper::Any
    CURRENT_TARGET_NOT_AVAILABLE_pWaypoint2SelectedLogHelper::Any
    PROCESS_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper::Any
    Waypoint2SelectedLogHelper() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const Waypoint2SelectedLogHelper_instanceCValue = Ref{Any}(nothing)
const Waypoint2SelectedLogHelper_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{Waypoint2SelectedLogHelper})
    if !Waypoint2SelectedLogHelper_instanceCSet[]
        Waypoint2SelectedLogHelper_instanceCSet[] = true
        Waypoint2SelectedLogHelper_instanceCValue[] = AllBinary.newWaypoint2SelectedLogHelper()
    end
    Waypoint2SelectedLogHelper_instanceCValue[]
end
function staticSet_instanceC(::Type{Waypoint2SelectedLogHelper}, value)
    Waypoint2SelectedLogHelper_instanceCSet[] = true
    Waypoint2SelectedLogHelper_instanceCValue[] = value
end

function initFieldsWaypoint2SelectedLogHelper(this::Waypoint2SelectedLogHelper)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonSeps_pWaypoint2SelectedLogHelper = AllBinary.getInstance(CommonSeps)
    this.positionStrings_pWaypoint2SelectedLogHelper = AllBinary.getInstance(PositionStrings)
    this.stringUtil_pWaypoint2SelectedLogHelper = AllBinary.getInstance(StringUtil)
    this.ENEMY_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper = " Enemy Possible Target: "
    this.CLOSE_RANGE_pWaypoint2SelectedLogHelper = "closeRange: "
    this.SENSOR_RANGE_pWaypoint2SelectedLogHelper = " sensorRange: "
    this.ONLY_TARGETS_pWaypoint2SelectedLogHelper = " Only Targets: "
    this.SHORTER_THAN_CURRENT_TARGET_DISTANCE_pWaypoint2SelectedLogHelper = " isShorterThanCurrentTargetDistance: "
    this.CURRENT_TARGET_DESTROYED_pWaypoint2SelectedLogHelper = " isCurrentTargetDestroyed: "
    this.CURRENT_TARGET_NOT_AVAILABLE_pWaypoint2SelectedLogHelper = " isCurrentTargetNotAvailable: "
    this.PROCESS_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper = "selected: processPossibleTarget1"
    nothing
end

function initWaypoint2SelectedLogHelper(this::Waypoint2SelectedLogHelper)
    jInitBase(:Waypoint2LogHelper, this)
    initFieldsWaypoint2SelectedLogHelper(this)
end

function newWaypoint2SelectedLogHelper()
    this = Waypoint2SelectedLogHelper()
    initWaypoint2SelectedLogHelper(this)
    this
end


function getInstance(::Type{Waypoint2SelectedLogHelper})
        return staticGet_instanceC(Waypoint2SelectedLogHelper)
end


function initRange(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), closeRange, sensorRange)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.CLOSE_RANGE_pWaypoint2SelectedLogHelper)
        AllBinary.appendint(stringBuffer, closeRange)
        AllBinary.append(stringBuffer, this.SENSOR_RANGE_pWaypoint2SelectedLogHelper)
        AllBinary.appendint(stringBuffer, sensorRange)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: initRange")
        nothing
end


function processPossibleTarget(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), waypointBehaviorBase::jOverloadType(:WaypointBehaviorBase), layerInterface::jOverloadType(:PathFindingLayerInterface), anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if AllBinary.isWaypointListEmptyOrOnlyTargets(waypointBehaviorBase) && AllBinary.isInSensorRange(waypointBehaviorBase, (layerInterface), anotherTargetDistance)
            local stringBuffer = AllBinary.newStringMaker()
            AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
            AllBinary.append(stringBuffer, this.ONLY_TARGETS_pWaypoint2SelectedLogHelper)
            AllBinary.appendboolean(stringBuffer, AllBinary.isWaypointListEmptyOrOnlyTargets(waypointBehaviorBase))
            AllBinary.append(stringBuffer, this.SHORTER_THAN_CURRENT_TARGET_DISTANCE_pWaypoint2SelectedLogHelper)
            AllBinary.appendboolean(stringBuffer, isShorterThanCurrentTargetDistance)
            AllBinary.append(stringBuffer, this.CURRENT_TARGET_DESTROYED_pWaypoint2SelectedLogHelper)
            AllBinary.appendboolean(stringBuffer, isCurrentTargetDestroyed)
            AllBinary.append(stringBuffer, this.CURRENT_TARGET_NOT_AVAILABLE_pWaypoint2SelectedLogHelper)
            AllBinary.appendboolean(stringBuffer, (AllBinary.getCurrentTargetLayerInterface(waypointBehaviorBase) === nothing))
            AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.PROCESS_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper)
        end
        nothing
end


function processSetTarget(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), waypointBehaviorBase::jOverloadType(:WaypointBehaviorBase), layerInterface::jOverloadType(:PathFindingLayerInterface), anotherTargetDistance)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getCurrentTargetingStateString(waypointBehaviorBase))
        AllBinary.append(stringBuffer, this.ENEMY_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper)
        AllBinary.append(stringBuffer, AllBinary.getName(layerInterface))
        AllBinary.append(stringBuffer, " anotherTargetDistance: ")
        AllBinary.appendint(stringBuffer, anotherTargetDistance)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processPossibleTarget2")
        nothing
end


function processPossibleTargetCloser(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), waypointBehaviorBase::jOverloadType(:WaypointBehaviorBase), layerInterface::jOverloadType(:PathFindingLayerInterface), anotherTargetDistance)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getCurrentTargetingStateString(waypointBehaviorBase))
        AllBinary.append(stringBuffer, this.ENEMY_POSSIBLE_TARGET_pWaypoint2SelectedLogHelper)
        AllBinary.append(stringBuffer, AllBinary.getName(layerInterface))
        AllBinary.append(stringBuffer, " anotherTargetDistance: ")
        AllBinary.appendint(stringBuffer, anotherTargetDistance)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processPossibleTarget3")
        nothing
end


function setTarget(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), waypointBehaviorBase::jOverloadType(:WaypointBehaviorBase), layerInterface::jOverloadType(:PathFindingLayerInterface), anotherTargetDistance)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getName(waypointBehaviorBase))
        AllBinary.append(stringBuffer, " targeting: ")
        AllBinary.append(stringBuffer, AllBinary.getName(layerInterface))
        AllBinary.append(stringBuffer, " at: ")
        AllBinary.appendint(stringBuffer, anotherTargetDistance)
        AllBinary.append(stringBuffer, " instead of: ")
        AllBinary.append(stringBuffer, AllBinary.getCurrentTargetingStateString(waypointBehaviorBase))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: setTarget")
        nothing
end


function setTargetPath(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, "Target Destroyed", this, "selected: setTargetPath")
        nothing
end


function setTargetPathIgnoreNewPath(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), waypointBehaviorBase::jOverloadType(:WaypointBehaviorBase))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Set Path To Target: ")
        AllBinary.append(stringBuffer, AllBinary.getName(AllBinary.getCurrentTargetLayerInterface(waypointBehaviorBase)))
        AllBinary.append(stringBuffer, this.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil_pWaypoint2SelectedLogHelper, AllBinary.getCurrentTargetLayerInterface(waypointBehaviorBase)))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: setTargetPath")
        nothing
end


function processWaypoint(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), waypointBehaviorBase::jOverloadType(:WaypointBehaviorBase), targetLayer::jOverloadType(:PathFindingLayerInterface), size)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Size: ")
        AllBinary.appendint(stringBuffer, size)
        AllBinary.append(stringBuffer, " Waypoint: ")
        AllBinary.append(stringBuffer, AllBinary.getName(targetLayer))
        AllBinary.append(stringBuffer, " Target: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil_pWaypoint2SelectedLogHelper, AllBinary.getCurrentTargetLayerInterface(waypointBehaviorBase)))
        AllBinary.append(stringBuffer, " isTrackingWaypoint: ")
        AllBinary.appendboolean(stringBuffer, AllBinary.isTrackingWaypoint(waypointBehaviorBase))
        AllBinary.append(stringBuffer, " WaypointOverridesAttacking: ")
        AllBinary.appendboolean(stringBuffer, AllBinary.isWaypointOverridesAttacking(waypointBehaviorBase))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processWaypoint")
        nothing
end


function processWaypointTracked(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), waypointBehaviorBase::jOverloadType(:WaypointBehaviorBase))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " currentPathGeographicMapCellPosition: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil_pWaypoint2SelectedLogHelper, AllBinary.getCurrentPathGeographicMapCellPosition(waypointBehaviorBase)))
        AllBinary.append(stringBuffer, " nextUnvisitedPathGeographicMapCellPosition: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil_pWaypoint2SelectedLogHelper, AllBinary.getNextUnvisitedPathGeographicMapCellPosition(waypointBehaviorBase)))
        AllBinary.append(stringBuffer, " Tracked: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil_pWaypoint2SelectedLogHelper, AllBinary.getTracked(AllBinary.getCurrentGeographicMapCellHistory(waypointBehaviorBase))))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processWaypoint")
        nothing
end


function processWaypointTrackedVisit(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Visited: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil_pWaypoint2SelectedLogHelper, geographicMapCellPosition))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processWaypoint")
        nothing
end


function processWaypointTrackedWithoutProgress(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), reason)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), reason)), this, "turnTo")
        nothing
end


function wander(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.getName(associatedAdvancedRTSGameLayer), this, "wander")
        nothing
end


function targetDestroyed(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " Target Destroyed")), this, "selected: processTargeting")
        nothing
end


function processTargeting(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), dx, dy)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, this.positionStrings_pWaypoint2SelectedLogHelper.DX_LABEL)
        AllBinary.appendint(stringBuffer, dx)
        AllBinary.append(stringBuffer, this.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, this.positionStrings_pWaypoint2SelectedLogHelper.DY_LABEL)
        AllBinary.appendint(stringBuffer, dy)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processTargeting")
        nothing
end


function processTargetingNonWayPoint(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), dx, dy)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Targeting Non Waypoint ")
        AllBinary.append(stringBuffer, this.positionStrings_pWaypoint2SelectedLogHelper.DX_LABEL)
        AllBinary.appendint(stringBuffer, dx)
        AllBinary.append(stringBuffer, this.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, this.positionStrings_pWaypoint2SelectedLogHelper.DY_LABEL)
        AllBinary.appendint(stringBuffer, dy)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processTargeting")
        nothing
end


function removeWaypoint(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), unitWaypointBehavior2::jOverloadType(:WaypointBehaviorBase), waypointLayer::jOverloadType(:PathFindingLayerInterface), reason)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getName(unitWaypointBehavior2))
        AllBinary.append(stringBuffer, " remove: ")
        AllBinary.append(stringBuffer, AllBinary.getName(waypointLayer))
        AllBinary.append(stringBuffer, " because: ")
        AllBinary.append(stringBuffer, reason)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: removeWaypoint")
        nothing
end


function removeWaypointList(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), unitWaypointBehavior2::jOverloadType(:WaypointBehaviorBase), list::jOverloadType(:BasicArrayList))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps_pWaypoint2SelectedLogHelper.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getName(unitWaypointBehavior2))
        AllBinary.append(stringBuffer, " Waypoints: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil_pWaypoint2SelectedLogHelper, list))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: removeWaypoint")
        nothing
end


function removeWaypointClear(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " Clearing removed waypoint")), this, "selected: removeWaypoint")
        nothing
end


function clearTarget(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " Cleared Target")), this, "selected: clearTarget")
        nothing
end


function addWaypointFromUser(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface), advancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Adding Waypoint to Selected: ")
        AllBinary.append(stringBuffer, AllBinary.getName(advancedRTSGameLayer))
        if AllBinary.getParentLayer(advancedRTSGameLayer) !== nothing
            AllBinary.append(stringBuffer, " With Parent: ")
            AllBinary.append(stringBuffer, AllBinary.getName(AllBinary.getParentLayer(advancedRTSGameLayer)))
        end
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: onWaypointEvent")
        nothing
end


function targetMovedSoRetarget(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer::jOverloadType(:PathFindingLayerInterface))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " - target moved so retargeting")), this, "turnTo")
        nothing
end

