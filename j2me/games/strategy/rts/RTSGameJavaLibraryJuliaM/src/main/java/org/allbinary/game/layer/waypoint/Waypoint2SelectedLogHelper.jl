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

# extends Waypoint2LogHelper: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct Waypoint2SelectedLogHelper <: JObject
    logUtil::Any
    commonSeps::Any
    positionStrings::Any
    stringUtil::Any
    ENEMY_POSSIBLE_TARGET::Any
    CLOSE_RANGE::Any
    SENSOR_RANGE::Any
    ONLY_TARGETS::Any
    SHORTER_THAN_CURRENT_TARGET_DISTANCE::Any
    CURRENT_TARGET_DESTROYED::Any
    CURRENT_TARGET_NOT_AVAILABLE::Any
    PROCESS_POSSIBLE_TARGET::Any
    Waypoint2SelectedLogHelper() = new()
end

const Waypoint2SelectedLogHelper_instanceCValue = Ref{Any}(nothing)
const Waypoint2SelectedLogHelper_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{Waypoint2SelectedLogHelper})
    if !Waypoint2SelectedLogHelper_instanceCSet[]
        Waypoint2SelectedLogHelper_instanceCSet[] = true
        Waypoint2SelectedLogHelper_instanceCValue[] = newWaypoint2SelectedLogHelper()
    end
    Waypoint2SelectedLogHelper_instanceCValue[]
end
function staticSet_instanceC(::Type{Waypoint2SelectedLogHelper}, value)
    Waypoint2SelectedLogHelper_instanceCSet[] = true
    Waypoint2SelectedLogHelper_instanceCValue[] = value
end

function initFieldsWaypoint2SelectedLogHelper(this::Waypoint2SelectedLogHelper)
    this.logUtil = nothing
    this.commonSeps = nothing
    this.positionStrings = nothing
    this.stringUtil = nothing
    this.ENEMY_POSSIBLE_TARGET = nothing
    this.CLOSE_RANGE = nothing
    this.SENSOR_RANGE = nothing
    this.ONLY_TARGETS = nothing
    this.SHORTER_THAN_CURRENT_TARGET_DISTANCE = nothing
    this.CURRENT_TARGET_DESTROYED = nothing
    this.CURRENT_TARGET_NOT_AVAILABLE = nothing
    this.PROCESS_POSSIBLE_TARGET = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonSeps = AllBinary.getInstance(CommonSeps)
    this.positionStrings = AllBinary.getInstance(PositionStrings)
    this.stringUtil = AllBinary.getInstance(StringUtil)
    this.ENEMY_POSSIBLE_TARGET = " Enemy Possible Target: "
    this.CLOSE_RANGE = "closeRange: "
    this.SENSOR_RANGE = " sensorRange: "
    this.ONLY_TARGETS = " Only Targets: "
    this.SHORTER_THAN_CURRENT_TARGET_DISTANCE = " isShorterThanCurrentTargetDistance: "
    this.CURRENT_TARGET_DESTROYED = " isCurrentTargetDestroyed: "
    this.CURRENT_TARGET_NOT_AVAILABLE = " isCurrentTargetNotAvailable: "
    this.PROCESS_POSSIBLE_TARGET = "selected: processPossibleTarget1"
    nothing
end

function initWaypoint2SelectedLogHelper(this::Waypoint2SelectedLogHelper)
    initWaypoint2LogHelper(this)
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


function initRange(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, closeRange, sensorRange)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.CLOSE_RANGE)
        AllBinary.appendint(stringBuffer, closeRange)
        AllBinary.append(stringBuffer, this.SENSOR_RANGE)
        AllBinary.appendint(stringBuffer, sensorRange)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: initRange")
        nothing
end


function processPossibleTarget(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if AllBinary.isWaypointListEmptyOrOnlyTargets(waypointBehaviorBase) && AllBinary.isInSensorRange(waypointBehaviorBase, (layerInterface), anotherTargetDistance)
            local stringBuffer = newStringMaker()
            AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
            AllBinary.append(stringBuffer, this.ONLY_TARGETS)
            AllBinary.appendboolean(stringBuffer, AllBinary.isWaypointListEmptyOrOnlyTargets(waypointBehaviorBase))
            AllBinary.append(stringBuffer, this.SHORTER_THAN_CURRENT_TARGET_DISTANCE)
            AllBinary.appendboolean(stringBuffer, isShorterThanCurrentTargetDistance)
            AllBinary.append(stringBuffer, this.CURRENT_TARGET_DESTROYED)
            AllBinary.appendboolean(stringBuffer, isCurrentTargetDestroyed)
            AllBinary.append(stringBuffer, this.CURRENT_TARGET_NOT_AVAILABLE)
            AllBinary.appendboolean(stringBuffer, (AllBinary.getCurrentTargetLayerInterface(waypointBehaviorBase) === nothing))
            AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.PROCESS_POSSIBLE_TARGET)
        end
        nothing
end


function processSetTarget(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getCurrentTargetingStateString(waypointBehaviorBase))
        AllBinary.append(stringBuffer, this.ENEMY_POSSIBLE_TARGET)
        AllBinary.append(stringBuffer, AllBinary.getName(layerInterface))
        AllBinary.append(stringBuffer, " anotherTargetDistance: ")
        AllBinary.appendint(stringBuffer, anotherTargetDistance)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processPossibleTarget2")
        nothing
end


function processPossibleTargetCloser(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getCurrentTargetingStateString(waypointBehaviorBase))
        AllBinary.append(stringBuffer, this.ENEMY_POSSIBLE_TARGET)
        AllBinary.append(stringBuffer, AllBinary.getName(layerInterface))
        AllBinary.append(stringBuffer, " anotherTargetDistance: ")
        AllBinary.appendint(stringBuffer, anotherTargetDistance)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processPossibleTarget3")
        nothing
end


function setTarget(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, waypointBehaviorBase, layerInterface, anotherTargetDistance)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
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


function setTargetPath(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, "Target Destroyed", this, "selected: setTargetPath")
        nothing
end


function setTargetPathIgnoreNewPath(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, waypointBehaviorBase)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Set Path To Target: ")
        AllBinary.append(stringBuffer, AllBinary.getName(AllBinary.getCurrentTargetLayerInterface(waypointBehaviorBase)))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil, AllBinary.getCurrentTargetLayerInterface(waypointBehaviorBase)))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: setTargetPath")
        nothing
end


function processWaypoint(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, waypointBehaviorBase, targetLayer, size)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Size: ")
        AllBinary.appendint(stringBuffer, size)
        AllBinary.append(stringBuffer, " Waypoint: ")
        AllBinary.append(stringBuffer, AllBinary.getName(targetLayer))
        AllBinary.append(stringBuffer, " Target: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil, AllBinary.getCurrentTargetLayerInterface(waypointBehaviorBase)))
        AllBinary.append(stringBuffer, " isTrackingWaypoint: ")
        AllBinary.appendboolean(stringBuffer, AllBinary.isTrackingWaypoint(waypointBehaviorBase))
        AllBinary.append(stringBuffer, " WaypointOverridesAttacking: ")
        AllBinary.appendboolean(stringBuffer, AllBinary.isWaypointOverridesAttacking(waypointBehaviorBase))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processWaypoint")
        nothing
end


function processWaypointTracked(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, waypointBehaviorBase)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " currentPathGeographicMapCellPosition: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil, AllBinary.getCurrentPathGeographicMapCellPosition(waypointBehaviorBase)))
        AllBinary.append(stringBuffer, " nextUnvisitedPathGeographicMapCellPosition: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil, AllBinary.getNextUnvisitedPathGeographicMapCellPosition(waypointBehaviorBase)))
        AllBinary.append(stringBuffer, " Tracked: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil, AllBinary.getTracked(AllBinary.getCurrentGeographicMapCellHistory(waypointBehaviorBase))))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processWaypoint")
        nothing
end


function processWaypointTrackedVisit(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, geographicMapCellPosition)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Visited: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil, geographicMapCellPosition))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processWaypoint")
        nothing
end


function processWaypointTrackedWithoutProgress(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, reason)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), reason)), this, "turnTo")
        nothing
end


function wander(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.getName(associatedAdvancedRTSGameLayer), this, "wander")
        nothing
end


function targetDestroyed(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " Target Destroyed")), this, "selected: processTargeting")
        nothing
end


function processTargeting(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, dx, dy)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, this.positionStrings.DX_LABEL)
        AllBinary.appendint(stringBuffer, dx)
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, this.positionStrings.DY_LABEL)
        AllBinary.appendint(stringBuffer, dy)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processTargeting")
        nothing
end


function processTargetingNonWayPoint(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, dx, dy)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, " Targeting Non Waypoint ")
        AllBinary.append(stringBuffer, this.positionStrings.DX_LABEL)
        AllBinary.appendint(stringBuffer, dx)
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, this.positionStrings.DY_LABEL)
        AllBinary.appendint(stringBuffer, dy)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: processTargeting")
        nothing
end


function removeWaypoint(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, waypointLayer, reason)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getName(unitWaypointBehavior2))
        AllBinary.append(stringBuffer, " remove: ")
        AllBinary.append(stringBuffer, AllBinary.getName(waypointLayer))
        AllBinary.append(stringBuffer, " because: ")
        AllBinary.append(stringBuffer, reason)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: removeWaypoint")
        nothing
end


function removeWaypointList(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, unitWaypointBehavior2, list)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.getName(associatedAdvancedRTSGameLayer))
        AllBinary.append(stringBuffer, this.commonSeps.SPACE)
        AllBinary.append(stringBuffer, AllBinary.getName(unitWaypointBehavior2))
        AllBinary.append(stringBuffer, " Waypoints: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil, list))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selected: removeWaypoint")
        nothing
end


function removeWaypointClear(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " Clearing removed waypoint")), this, "selected: removeWaypoint")
        nothing
end


function clearTarget(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " Cleared Target")), this, "selected: clearTarget")
        nothing
end


function addWaypointFromUser(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        local stringBuffer = newStringMaker()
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


function targetMovedSoRetarget(this::Waypoint2SelectedLogHelper, associatedAdvancedRTSGameLayer)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getName(associatedAdvancedRTSGameLayer)), " - target moved so retargeting")), this, "turnTo")
        nothing
end

