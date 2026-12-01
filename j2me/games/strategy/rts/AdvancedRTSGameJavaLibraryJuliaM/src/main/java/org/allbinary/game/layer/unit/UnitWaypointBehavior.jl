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
# package org.allbinary.game.layer.unit

# extends WaypointBehaviorBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UnitWaypointBehavior <: JObject
    commonSeps::Any
    unitWaypointStrings::Any
    longWeaponRange::Int32
    sensorAction::Any
    completeTimeDelayHelper::Any
    currentGeographicMapCellHistoryP::Any
    lastPathGeographicMapCellPosition::Any
    currentPathGeographicMapCellPosition::Any
    FAKE_WAYPOINT_LAYER::Any
    targetList::Any
    possibleTargetList::Any
    associatedAdvancedRTSGameLayer::Any
    moving::Bool
    movingFromStopped::Bool
    waypointPathsListP::Any
    currentTargetDistance::Int32
    currentTargetLayerInterfaceP::Any
    trackingWaypoint::Bool
    repeatedToLong::Any
    UnitWaypointBehavior() = new()
end


function initFieldsUnitWaypointBehavior(this::UnitWaypointBehavior)
    this.commonSeps = nothing
    this.unitWaypointStrings = nothing
    this.longWeaponRange = Int32(0)
    this.sensorAction = nothing
    this.completeTimeDelayHelper = nothing
    this.currentGeographicMapCellHistoryP = nothing
    this.lastPathGeographicMapCellPosition = nothing
    this.currentPathGeographicMapCellPosition = nothing
    this.FAKE_WAYPOINT_LAYER = nothing
    this.targetList = nothing
    this.possibleTargetList = nothing
    this.associatedAdvancedRTSGameLayer = nothing
    this.moving = false
    this.movingFromStopped = false
    this.waypointPathsListP = nothing
    this.currentTargetDistance = Int32(0)
    this.currentTargetLayerInterfaceP = nothing
    this.trackingWaypoint = false
    this.repeatedToLong = nothing
    this.commonSeps = AllBinary.getInstance(CommonSeps)
    this.unitWaypointStrings = AllBinary.getInstance(UnitWaypointStrings)
    this.longWeaponRange = Int32(0)
    this.sensorAction = AllBinary.getInstance(SensorActionFactory).ATTACK
    
    
    this.lastPathGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.currentPathGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    
    
    
    
    this.moving = false
    this.movingFromStopped = false
    this.waypointPathsListP = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
    this.currentTargetDistance = staticGet_MAX_VALUE(Integer)
    this.currentTargetLayerInterfaceP = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
    this.trackingWaypoint = false
    this.repeatedToLong = newTimeDelayHelper(Int32(22000))
    nothing
end


function initUnitWaypointBehavior(this::UnitWaypointBehavior, associatedAdvancedRTSGameLayer, fakeWaypoint)
        initWaypointBehaviorBase(this)
        initFieldsUnitWaypointBehavior(this)
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
        this.completeTimeDelayHelper = newTimeDelayHelper(Int32(30000))
        this.targetList = newBasicArrayListD()
        this.possibleTargetList = newBasicArrayListD()
        AllBinary.setWaypointPathsList(this, AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil)))
        this.currentGeographicMapCellHistoryP = newGeographicMapCellHistory()
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint
        nothing
end

function newUnitWaypointBehavior(associatedAdvancedRTSGameLayer, fakeWaypoint)
    this = UnitWaypointBehavior()
    initUnitWaypointBehavior(this, associatedAdvancedRTSGameLayer, fakeWaypoint)
    this
end


function initRange(this::UnitWaypointBehavior, weaponRange)
        this.longWeaponRange = weaponRange ÷ Int32(2)
        nothing
end


function onEvent(this::UnitWaypointBehavior, eventObject)
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onWaypointEvent(this::UnitWaypointBehavior, event)
        local advancedRTSGameLayer = (AllBinary.getRtsLayer(event))
        AllBinary.onWaypointEvent(this.associatedAdvancedRTSGameLayer.waypointLogHelperP, this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        if AllBinary.isSelected(this.associatedAdvancedRTSGameLayer)
            AllBinary.addWaypointFromUser(this, advancedRTSGameLayer)
        elseif AllBinary.shouldAddWaypointFromBuilding(advancedRTSGameLayer)
            AllBinary.addWaypointFromBuilding(this, advancedRTSGameLayer)
        end
        nothing
end


function addWaypointFromUser(this::UnitWaypointBehavior, advancedRTSGameLayer)
        nothing
        nothing
end


function addWaypointFromBuilding(this::UnitWaypointBehavior, advancedRTSGameLayer)
        if advancedRTSGameLayer === AllBinary.getWaypointLayer(AllBinary.getInstance(PrimaryWaypointHelper)) || AllBinary.getParentLayer(advancedRTSGameLayer) == AllBinary.getParentLayer(this.associatedAdvancedRTSGameLayer)
            if !AllBinary.contains(this.targetList, advancedRTSGameLayer)
                AllBinary.addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer.waypointLogHelperP, this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
                if AllBinary.isDestroyed(advancedRTSGameLayer)
                    throw(jNewException("Exception", jstr("Trying to add a dead: ") * jstr(advancedRTSGameLayer)))
                end
                AllBinary.add(this.targetList, advancedRTSGameLayer)
                AllBinary.addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer.waypointLogHelperP, this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetList)
            end
        end
        nothing
end


function isWaypointListEmptyOrOnlyTargets(this::UnitWaypointBehavior)
        return false
end


function insertWaypoint(this::UnitWaypointBehavior, index, rtsLayer)
        if AllBinary.canInsertWaypoint(this, index, rtsLayer)
            AllBinary.insertWaypoint(this.associatedAdvancedRTSGameLayer.waypointLogHelperP, this.associatedAdvancedRTSGameLayer, index, rtsLayer, AllBinary.getName(this))
            if AllBinary.isDestroyed(rtsLayer)
                throw(jNewException("Exception", jstr("Trying to add a dead: ") * jstr(rtsLayer)))
            end
            AllBinary.addAt(this.targetList, index, rtsLayer)
            AllBinary.insertWaypointList(this.associatedAdvancedRTSGameLayer.waypointLogHelperP, this.associatedAdvancedRTSGameLayer, index, rtsLayer, AllBinary.getName(this), this.targetList)
            return true
        end
        return false
end


function move(this::UnitWaypointBehavior)
        if AllBinary.isMoving(this)
            AllBinary.setMovingFromStopped(this, false)
        else
            AllBinary.setMovingFromStopped(this, true)
        end
        AllBinary.setMoving(this, false)
        nothing
end


function setRandomGeographicMapCellHistory(this::UnitWaypointBehavior, pathsList)
        local size::Int32 = AllBinary.size(pathsList)
        AllBinary.setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer.waypointLogHelperP, this.associatedAdvancedRTSGameLayer, pathsList)
        if size > Int32(0)
            local geographicMapCellPositionBasicArrayList = (AllBinary.getRandom(AllBinary.getInstance(BasicArrayListUtil), pathsList))
            AllBinary.setGeographicMapCellHistoryPath(this, geographicMapCellPositionBasicArrayList)
        end
        nothing
end


function setGeographicMapCellHistoryPath(this::UnitWaypointBehavior, geographicMapCellPositionBasicArrayList)
        this.lastPathGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        if this.associatedAdvancedRTSGameLayer.showMoreCaptionStates
            AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings.PATHING, AllBinary.getInstance(BasicColorFactory).GREEN)
        end
        AllBinary.init(this.currentGeographicMapCellHistoryP)
        AllBinary.init(this.associatedAdvancedRTSGameLayer, this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        AllBinary.setTrackingWaypoint(this, true)
        AllBinary.setStartTimeTNT(AllBinary.getCompleteTimeDelayHelper(this))
        nothing
end


function canInsertWaypoint(this::UnitWaypointBehavior, index, rtsLayer)
        if AllBinary.size(this.targetList) > Int32(4)
            nothing
        elseif AllBinary.contains(this.targetList, rtsLayer)
            nothing
        else
            return true
        end
        return false
end


function addBuildingChase(this::UnitWaypointBehavior, allbinaryLayer, cellPosition)
        nothing
        nothing
end


function moveAwayFromBuilding(this::UnitWaypointBehavior, buildingLayer)
        local geographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer)
        local list = AllBinary.getOccupyingGeographicMapCellPositionList(buildingLayer.geographicMapCellPositionAreaBase)
        if AllBinary.contains(list, geographicMapCellPosition)
            if AllBinary.insertWaypoint(this, Int32(0), this.FAKE_WAYPOINT_LAYER)
                AllBinary.moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer.waypointLogHelperP, this.associatedAdvancedRTSGameLayer)
                AllBinary.setCurrentTargetLayerInterface(this, (this.FAKE_WAYPOINT_LAYER))
                local pathsList = AllBinary.getMoveOutOfBuildAreaPath(buildingLayer, geographicMapCellPosition)
                AllBinary.setClosestGeographicMapCellHistory(this.associatedAdvancedRTSGameLayer, pathsList)
            end
        end
        nothing
end


function needToMove(this::UnitWaypointBehavior)
        AllBinary.needToMove(this.associatedAdvancedRTSGameLayer.waypointLogHelperP, this.associatedAdvancedRTSGameLayer, this)
        if AllBinary.isTrackingWaypoint(this) || this.sensorAction === AllBinary.getInstance(SensorActionFactory).EVADE || (this.currentTargetLayerInterfaceP !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer) && AllBinary.getCurrentTargetDistance(this) >= this.longWeaponRange + AllBinary.getHalfHeight(this.currentTargetLayerInterfaceP))
            AllBinary.setStartTimeTNT(this.repeatedToLong)
            return true
        end
        if AllBinary.isTimeTNT(this.repeatedToLong)
            local message = jstr("Repeating too long: ") * jstr(AllBinary.getMovementLogicAsString(this))
            AllBinary.log(ForcedLogUtil, message, this.associatedAdvancedRTSGameLayer)
        end
        return false
end


function getMovementLogicAsString(this::UnitWaypointBehavior)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "isTrackingWaypoint: ")
        AllBinary.appendboolean(stringBuffer, AllBinary.isTrackingWaypoint(this))
        AllBinary.append(stringBuffer, " sensorAction: ")
        AllBinary.append(stringBuffer, this.sensorAction.name)
        AllBinary.append(stringBuffer, " getCurrentTargetLayerInterface: ")
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), this.currentTargetLayerInterfaceP))
        if this.currentTargetLayerInterfaceP !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            AllBinary.append(stringBuffer, " Target Range: ")
            AllBinary.appendint(stringBuffer, AllBinary.getCurrentTargetDistance(this))
            AllBinary.append(stringBuffer, " >= ")
            AllBinary.appendint(stringBuffer, ((this.longWeaponRange + AllBinary.getHalfHeight(this.currentTargetLayerInterfaceP)) % Int32))
        end
        return AllBinary.toString(stringBuffer)
end


function isMovingFromStopped(this::UnitWaypointBehavior)
        return this.movingFromStopped
end


function setMovingFromStopped(this::UnitWaypointBehavior, movingFromStopped)
        this.movingFromStopped = movingFromStopped
        nothing
end


function setWaypointPathsList(this::UnitWaypointBehavior, waypointPathsList)
        this.waypointPathsListP = waypointPathsList
        nothing
end


function getWaypointPathsList(this::UnitWaypointBehavior)
        return this.waypointPathsListP
end


function isMoving(this::UnitWaypointBehavior)
        return this.moving
end


function setMoving(this::UnitWaypointBehavior, moving)
        this.moving = moving
        nothing
end


function isTrackingWaypoint(this::UnitWaypointBehavior)
        return this.trackingWaypoint
end


function getPossibleTargetList(this::UnitWaypointBehavior)
        return this.possibleTargetList
end


function setLastPathGeographicMapCellPosition(this::UnitWaypointBehavior, lastPathGeographicMapCellPosition)
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition
        nothing
end


function getLastPathGeographicMapCellPosition(this::UnitWaypointBehavior)
        return this.lastPathGeographicMapCellPosition
end


function setCurrentPathGeographicMapCellPosition(this::UnitWaypointBehavior, currentPathGeographicMapCellPosition)
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition
        nothing
end


function getCurrentPathGeographicMapCellPosition(this::UnitWaypointBehavior)
        return this.currentPathGeographicMapCellPosition
end


function setSensorAction(this::UnitWaypointBehavior, sensorAction)
        this.sensorAction = sensorAction
        nothing
end


function getSensorAction(this::UnitWaypointBehavior)
        return this.sensorAction
end


function setCurrentTargetLayerInterface(this::UnitWaypointBehavior, currentTargetLayerInterface)
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface
        nothing
end


function getCurrentTargetLayerInterface(this::UnitWaypointBehavior)
        return this.currentTargetLayerInterfaceP
end


function setCurrentTargetDistance(this::UnitWaypointBehavior, currentTargetDistance)
        this.currentTargetDistance = currentTargetDistance
        nothing
end


function getCurrentTargetDistance(this::UnitWaypointBehavior)
        return this.currentTargetDistance
end


function getCompleteTimeDelayHelper(this::UnitWaypointBehavior)
        return this.completeTimeDelayHelper
end


function getCurrentGeographicMapCellHistory(this::UnitWaypointBehavior)
        return this.currentGeographicMapCellHistoryP
end


function setTrackingWaypoint(this::UnitWaypointBehavior, trackingWaypoint)
        this.trackingWaypoint = trackingWaypoint
        nothing
end

