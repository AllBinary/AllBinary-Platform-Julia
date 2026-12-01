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

# extends UnitWaypointBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UnitWaypointBehavior2 <: JObject
    logUtil::Any
    unitWaypointStrings::Any
    basicColorFactory::Any
    layerDistanceUtil::Any
    pathFindingThreadPool::Any
    progressTimeDelayHelper::Any
    wanderPathsList::Any
    waypointPathRunnable::Any
    sensorRange::Int32
    closeRange::Int32
    nextUnvisitedPathGeographicMapCellPosition::Any
    afterNextUnvisitedPathGeographicMapCellPosition::Any
    waitingOnTargetPath::Bool
    waitingOnWaypointPath::Bool
    targetWithoutCachedPathLayerInterface::Any
    buildingSteeringVisitor::Any
    UnitWaypointBehavior2() = new()
end

const UnitWaypointBehavior2_runningWaypointPathListValue = Ref{Any}(nothing)
const UnitWaypointBehavior2_runningWaypointPathListSet = Ref(false)
function staticGet_runningWaypointPathList(::Type{UnitWaypointBehavior2})
    if !UnitWaypointBehavior2_runningWaypointPathListSet[]
        UnitWaypointBehavior2_runningWaypointPathListSet[] = true
        UnitWaypointBehavior2_runningWaypointPathListValue[] = newBasicArrayListD()
    end
    UnitWaypointBehavior2_runningWaypointPathListValue[]
end
function staticSet_runningWaypointPathList(::Type{UnitWaypointBehavior2}, value)
    UnitWaypointBehavior2_runningWaypointPathListSet[] = true
    UnitWaypointBehavior2_runningWaypointPathListValue[] = value
end
const UnitWaypointBehavior2_TARGET_DISTANCEValue = Ref{Any}(nothing)
const UnitWaypointBehavior2_TARGET_DISTANCESet = Ref(false)
function staticGet_TARGET_DISTANCE(::Type{UnitWaypointBehavior2})
    if !UnitWaypointBehavior2_TARGET_DISTANCESet[]
        UnitWaypointBehavior2_TARGET_DISTANCESet[] = true
        UnitWaypointBehavior2_TARGET_DISTANCEValue[] = "Target Distance"
    end
    UnitWaypointBehavior2_TARGET_DISTANCEValue[]
end
function staticSet_TARGET_DISTANCE(::Type{UnitWaypointBehavior2}, value)
    UnitWaypointBehavior2_TARGET_DISTANCESet[] = true
    UnitWaypointBehavior2_TARGET_DISTANCEValue[] = value
end
const UnitWaypointBehavior2_TARGET_LAYERValue = Ref{Any}(nothing)
const UnitWaypointBehavior2_TARGET_LAYERSet = Ref(false)
function staticGet_TARGET_LAYER(::Type{UnitWaypointBehavior2})
    if !UnitWaypointBehavior2_TARGET_LAYERSet[]
        UnitWaypointBehavior2_TARGET_LAYERSet[] = true
        UnitWaypointBehavior2_TARGET_LAYERValue[] = "Target Layer"
    end
    UnitWaypointBehavior2_TARGET_LAYERValue[]
end
function staticSet_TARGET_LAYER(::Type{UnitWaypointBehavior2}, value)
    UnitWaypointBehavior2_TARGET_LAYERSet[] = true
    UnitWaypointBehavior2_TARGET_LAYERValue[] = value
end

function initFieldsUnitWaypointBehavior2(this::UnitWaypointBehavior2)
    this.logUtil = nothing
    this.unitWaypointStrings = nothing
    this.basicColorFactory = nothing
    this.layerDistanceUtil = nothing
    this.pathFindingThreadPool = nothing
    this.progressTimeDelayHelper = nothing
    this.wanderPathsList = nothing
    this.waypointPathRunnable = nothing
    this.sensorRange = Int32(0)
    this.closeRange = Int32(0)
    this.nextUnvisitedPathGeographicMapCellPosition = nothing
    this.afterNextUnvisitedPathGeographicMapCellPosition = nothing
    this.waitingOnTargetPath = false
    this.waitingOnWaypointPath = false
    this.targetWithoutCachedPathLayerInterface = nothing
    this.buildingSteeringVisitor = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.unitWaypointStrings = AllBinary.getInstance(UnitWaypointStrings)
    this.basicColorFactory = AllBinary.getInstance(BasicColorFactory)
    this.layerDistanceUtil = AllBinary.getInstance(LayerDistanceUtil)
    this.pathFindingThreadPool = AllBinary.getInstance(PathFindingThreadPool)
    
    
    
    this.sensorRange = Int32(0)
    this.closeRange = Int32(0)
    this.nextUnvisitedPathGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.afterNextUnvisitedPathGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.waitingOnTargetPath = false
    this.waitingOnWaypointPath = false
    this.targetWithoutCachedPathLayerInterface = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
    this.buildingSteeringVisitor = newBuildingSteeringVisitor()
    nothing
end


function initUnitWaypointBehavior2(this::UnitWaypointBehavior2, ownerAdvancedRTSGameLayer, fakeWaypoint)
        initUnitWaypointBehavior(this, ownerAdvancedRTSGameLayer, fakeWaypoint)
        initFieldsUnitWaypointBehavior2(this)
        this.progressTimeDelayHelper = newTimeDelayHelper(Int32(5000))
        this.wanderPathsList = newBasicArrayListD()
        local features = AllBinary.getInstance(Features)
        this.waypointPathRunnable = (AllBinary.isHTML(J2MEUtil) ? newMultipassWaypointPathRunnable() : newWaypointPathRunnable())
        nothing
end

function newUnitWaypointBehavior2(ownerAdvancedRTSGameLayer, fakeWaypoint)
    this = UnitWaypointBehavior2()
    initUnitWaypointBehavior2(this, ownerAdvancedRTSGameLayer, fakeWaypoint)
    this
end


function initRange(this::UnitWaypointBehavior2, weaponRange)
        AllBinary.initRange(this, weaponRange)
        this.closeRange = weaponRange
        this.sensorRange = weaponRange * Int32(4)
        AllBinary.initRange(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange)
        nothing
end


function getNextUnvisitedPathGeographicMapCellPosition(this::UnitWaypointBehavior2)
        return this.nextUnvisitedPathGeographicMapCellPosition
end


function isRunning(this::UnitWaypointBehavior2)
        if AllBinary.isRunning(this.waypointPathRunnable)
            return true
        else
            return false
        end
end


function processTick(this::UnitWaypointBehavior2, allBinaryLayerManager)
        if AllBinary.isRunning(this.waypointPathRunnable)
            if this.waypointPathsListP != staticGet_runningWaypointPathList(UnitWaypointBehavior2)
                AllBinary.setRunning(this.waypointPathRunnable, false)
                if this.waitingOnTargetPath
                    AllBinary.setTargetPath(this)
                elseif this.waitingOnWaypointPath
                    AllBinary.setWaypointPath(this, (AllBinary.getTargetLayer(this.waypointPathRunnable)))
                else
                    throw(jNewException("Exception", "Should not happen"))
                end
            else
                return
            end
        end
        AllBinary.processTargetList(this)
        if !AllBinary.isRunning(this.waypointPathRunnable)
            AllBinary.processWaypoint(this)
        else
            return
        end
        if !AllBinary.isRunning(this.waypointPathRunnable)
            AllBinary.processTargeting(this)
        else
            return
        end
        if !AllBinary.isRunning(this.waypointPathRunnable)
            AllBinary.teleportIfNoProgress(this)
        else
            return
        end
        nothing
end


function onEnemyMovement(this::UnitWaypointBehavior2, layerInterface)
        local anotherTargetDistance::Int32 = AllBinary.getDistance(this.layerDistanceUtil, this.associatedAdvancedRTSGameLayer, layerInterface)
        if layerInterface === this.currentTargetLayerInterfaceP
            AllBinary.setCurrentTargetDistance(this, anotherTargetDistance)
        else
            AllBinary.processPossibleTarget(this, layerInterface, anotherTargetDistance)
        end
        nothing
end


function processPossibleTarget(this::UnitWaypointBehavior2, layerInterface, anotherTargetDistance)
        local isShorterThanCurrentTargetDistance::Bool = AllBinary.getCurrentTargetDistance(this) > anotherTargetDistance
        local isCurrentTargetDestroyed::Bool = this.currentTargetLayerInterfaceP != AllBinary.getNullInstance(CollidableDestroyableDamageableLayer) && AllBinary.isDestroyed(this.currentTargetLayerInterfaceP)
        AllBinary.processPossibleTarget(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        if AllBinary.isWaypointListEmptyOrOnlyTargets(this) && AllBinary.isInSensorRange(this, layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)
            AllBinary.processSetTarget(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            AllBinary.setTarget(this, layerInterface, anotherTargetDistance)
        elseif AllBinary.isCloseRange(this, layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed)
            AllBinary.processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
            AllBinary.setTarget(this, layerInterface, anotherTargetDistance)
        end
        nothing
end


function teleportIfNoProgress(this::UnitWaypointBehavior2)
        if AllBinary.isTrackingWaypoint(this) || AllBinary.isDestroyed(AllBinary.getParentLayer(this.associatedAdvancedRTSGameLayer))
            if AllBinary.isTimeTNT(this.progressTimeDelayHelper) && this.nextUnvisitedPathGeographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                AllBinary.teleportTo(this.associatedAdvancedRTSGameLayer, this.nextUnvisitedPathGeographicMapCellPosition)
            end
            if AllBinary.isTimeTNT(AllBinary.getCompleteTimeDelayHelper(this))
                local geographicMapCellPosition = (AllBinary.get(AllBinary.getTracked(this.currentGeographicMapCellHistoryP), AllBinary.getSize(this.currentGeographicMapCellHistoryP) - Int32(1)))
                AllBinary.teleportTo(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
            end
        end
        nothing
end


function setTarget(this::UnitWaypointBehavior2, layerInterface, anotherTargetDistance)
        AllBinary.setTarget(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance)
        AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings.TARGET, AllBinary.getInstance(BasicColorFactory).GREEN)
        AllBinary.setLoad(this.associatedAdvancedRTSGameLayer, Int32(0))
        AllBinary.setCurrentTargetDistance(this, anotherTargetDistance)
        AllBinary.setCurrentTargetLayerInterface(this, layerInterface)
        AllBinary.setTrackingWaypoint(this, false)
        AllBinary.clear(this.targetList)
        if !AllBinary.isCloseRange(this, layerInterface, anotherTargetDistance) && AllBinary.canInsertWaypoint(this, Int32(0), this.currentTargetLayerInterfaceP)
            local geographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer)
            local pathFindingLayerInterface = ((this.currentTargetLayerInterfaceP))
            local waypoint = AllBinary.getWaypoint(AllBinary.getWaypointBehavior(pathFindingLayerInterface))
            local list = AllBinary.getPathsListFromCacheOnly(waypoint, geographicMapCellPosition)
            AllBinary.setWaypointPathsList(this, list)
            if this.waypointPathsListP === nothing
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP
            elseif AllBinary.size(this.waypointPathsListP) != Int32(0)
                AllBinary.setTargetPath(this)
            end
        end
        nothing
end


function setTargetPath(this::UnitWaypointBehavior2)
        if this.currentTargetLayerInterfaceP != AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            if AllBinary.isDestroyed(this.currentTargetLayerInterfaceP)
                AllBinary.setTargetPath(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer)
                AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings.KILL, this.basicColorFactory.ORANGE)
                AllBinary.clearTarget(this)
                return
            end
            if this.currentTargetLayerInterfaceP == AllBinary.getTargetLayer(this.waypointPathRunnable)
                AllBinary.setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, this)
                AllBinary.insertWaypoint(this, Int32(0), this.currentTargetLayerInterfaceP)
                AllBinary.setRandomGeographicMapCellHistory(this, this.waypointPathsListP)
            end
        end
        nothing
end


function setGeographicMapCellHistoryPath(this::UnitWaypointBehavior2, geographicMapCellPositionBasicArrayList)
        AllBinary.setCurrentPathGeographicMapCellPosition(this, staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory))
        this.nextUnvisitedPathGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        AllBinary.setGeographicMapCellHistoryPath(this, geographicMapCellPositionBasicArrayList)
        nothing
end


function processWaypoint(this::UnitWaypointBehavior2)
        local size::Int32 = AllBinary.size(this.targetList)
        if size > Int32(0)
            local targetLayer = (AllBinary.get(this.targetList, Int32(0)))
            AllBinary.processWaypoint(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, this, targetLayer, size)
            if AllBinary.isDestroyed(targetLayer)
                AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, this.basicColorFactory.YELLOW)
                AllBinary.removeWaypoint(this, targetLayer, this.unitWaypointStrings.WAYPOINT_DESTROYED)
            else
                local geographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(this.associatedAdvancedRTSGameLayer)
                if AllBinary.isTrackingWaypoint(this)
                    AllBinary.processWaypointTracked(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, this)
                    if AllBinary.visitIfAtMidPoint(this, geographicMapCellPosition)
                        AllBinary.processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    end
                    if AllBinary.isAllVisited2(this.currentGeographicMapCellHistoryP) && this.currentTargetLayerInterfaceP != AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
                        local oldWaypointLayer = (this.currentTargetLayerInterfaceP)
                        AllBinary.visit(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(oldWaypointLayer)), this.associatedAdvancedRTSGameLayer)
                        AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings.ALL_VISITED_SHORT, this.basicColorFactory.GREEN)
                        AllBinary.removeWaypoint(this, (this.currentTargetLayerInterfaceP), this.unitWaypointStrings.ALL_VISITED)
                    end
                elseif this.currentTargetLayerInterfaceP === nothing || this.waypointOverridesAttacking
                    local list = AllBinary.getPathsListFromCacheOnly(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(targetLayer)), geographicMapCellPosition)
                    AllBinary.setWaypointPathsList(this, list)
                    if this.waypointPathsListP === nothing
                        this.waitingOnWaypointPath = true
                        AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings.THINKING, this.basicColorFactory.GREEN)
                        AllBinary.runWaypointPathTask(this, targetLayer)
                        return
                    end
                    AllBinary.setWaypointPath(this, targetLayer)
                end
            end
        end
        nothing
end


function wander(this::UnitWaypointBehavior2)
        if AllBinary.isAllVisited2(this.currentGeographicMapCellHistoryP)
            AllBinary.wander(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer)
            AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings.WANDERING, this.basicColorFactory.RED)
            AllBinary.clear(this.wanderPathsList)
            AllBinary.add(this.wanderPathsList, AllBinary.getSurroundingGeographicMapCellPositionList(this.associatedAdvancedRTSGameLayer))
            AllBinary.setRandomGeographicMapCellHistory(this, this.wanderPathsList)
        end
        AllBinary.visitIfAtMidPoint(this, AllBinary.getCurrentPathGeographicMapCellPosition(this))
        AllBinary.updateCurrentPathGeographicMapCellPosition(this)
        AllBinary.trackTo(this.associatedAdvancedRTSGameLayer, this.unitWaypointStrings.NEXT_PATH_NODE)
        nothing
end


function visitIfAtMidPoint(this::UnitWaypointBehavior2, geographicMapCellPosition)
        local unitLayer = this.associatedAdvancedRTSGameLayer
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory) && this.nextUnvisitedPathGeographicMapCellPosition === geographicMapCellPosition
            local point = AllBinary.getMidPoint(geographicMapCellPosition)
            local afterNextPoint = AllBinary.getMidPoint(this.afterNextUnvisitedPathGeographicMapCellPosition)
            local beyondMidPoint::Bool = true
            if AllBinary.getColumn(geographicMapCellPosition) == AllBinary.getColumn(this.afterNextUnvisitedPathGeographicMapCellPosition)
                nothing
            elseif AllBinary.getX(point) < AllBinary.getX(afterNextPoint)
                if AllBinary.getXP(unitLayer) + AllBinary.getHalfWidth(unitLayer) < AllBinary.getX(point)
                    beyondMidPoint = false
                end
            else
                if AllBinary.getXP(unitLayer) + AllBinary.getHalfWidth(unitLayer) > AllBinary.getX(point)
                    beyondMidPoint = false
                end
            end
            if AllBinary.getRow(geographicMapCellPosition) == AllBinary.getRow(this.afterNextUnvisitedPathGeographicMapCellPosition)
                nothing
            elseif AllBinary.getY(point) < AllBinary.getY(afterNextPoint)
                if AllBinary.getYP(unitLayer) + AllBinary.getHalfHeight(unitLayer) < AllBinary.getY(point)
                    beyondMidPoint = false
                end
            else
                if AllBinary.getYP(unitLayer) + AllBinary.getHalfHeight(unitLayer) > AllBinary.getY(point)
                    beyondMidPoint = false
                end
            end
            if beyondMidPoint
                return AllBinary.visit(this.currentGeographicMapCellHistoryP, geographicMapCellPosition)
            end
        end
        return false
end


function processTargetList(this::UnitWaypointBehavior2)
        this.targetWithoutCachedPathLayerInterface = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
        let
            local index::Int32 = AllBinary.size(AllBinary.getPossibleTargetList(this)) - Int32(1)
            while index >= Int32(0)
            try
            local layerInterface = (AllBinary.get(AllBinary.getPossibleTargetList(this), index))
            if AllBinary.isDestroyed(layerInterface)
                AllBinary.remove(AllBinary.getPossibleTargetList(this), layerInterface)
            else
                AllBinary.onEnemyMovement(this, layerInterface)
            end
            finally
                index -= Int32(1)
            end
            end
        end
        if this.targetWithoutCachedPathLayerInterface !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            this.waitingOnTargetPath = true
            AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings.THINKING_ABOUT_TARGET, this.basicColorFactory.GREEN)
            AllBinary.runWaypointPathTask(this, (this.currentTargetLayerInterfaceP))
        end
        AllBinary.clear(AllBinary.getPossibleTargetList(this))
        nothing
end


function processTargeting(this::UnitWaypointBehavior2)
        if this.currentTargetLayerInterfaceP != AllBinary.getNullInstance(CollidableDestroyableDamageableLayer) && (AllBinary.isInSensorRange(this, this.currentTargetLayerInterfaceP, AllBinary.getCurrentTargetDistance(this)) || AllBinary.isTrackingWaypoint(this))
            if AllBinary.isDestroyed(this.currentTargetLayerInterfaceP)
                AllBinary.targetDestroyed(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer)
                AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings.KILL, this.basicColorFactory.ORANGE)
                AllBinary.clearTarget(this)
                return
            end
            local dx::Int32 = Int32(0)
            local dy::Int32 = Int32(0)
            if AllBinary.isTrackingWaypoint(this)
                AllBinary.updateCurrentPathGeographicMapCellPosition(this)
                local point = AllBinary.getMidPoint(this.nextUnvisitedPathGeographicMapCellPosition)
                dx = AllBinary.getXP(this.associatedAdvancedRTSGameLayer) + AllBinary.getHalfWidth(this.associatedAdvancedRTSGameLayer) - AllBinary.getX(point)
                dy = AllBinary.getYP(this.associatedAdvancedRTSGameLayer) + AllBinary.getHalfHeight(this.associatedAdvancedRTSGameLayer) - AllBinary.getY(point)
                AllBinary.processTargeting(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, dx, dy)
            else
                AllBinary.processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, dx, dy)
                dx = (AllBinary.getXP(this.associatedAdvancedRTSGameLayer) + AllBinary.getHalfWidth(this.associatedAdvancedRTSGameLayer)) - (AllBinary.getXP(this.currentTargetLayerInterfaceP) + AllBinary.getHalfWidth(this.currentTargetLayerInterfaceP))
                dy = (AllBinary.getYP(this.associatedAdvancedRTSGameLayer) + AllBinary.getHalfHeight(this.associatedAdvancedRTSGameLayer)) - (AllBinary.getYP(this.currentTargetLayerInterfaceP) + AllBinary.getHalfHeight(this.currentTargetLayerInterfaceP))
            end
            AllBinary.trackToDXY(this.associatedAdvancedRTSGameLayer, dx, dy)
        else
            if AllBinary.isDestroyed(AllBinary.getParentLayer(this.associatedAdvancedRTSGameLayer))
                AllBinary.wander(this)
            else
                if this.associatedAdvancedRTSGameLayer.showMoreCaptionStates
                    AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings.STOP, this.basicColorFactory.YELLOW)
                end
                AllBinary.allStop(this.associatedAdvancedRTSGameLayer)
            end
        end
        nothing
end


function updateCurrentPathGeographicMapCellPosition(this::UnitWaypointBehavior2)
        AllBinary.setLastPathGeographicMapCellPosition(this, AllBinary.getCurrentPathGeographicMapCellPosition(this))
        AllBinary.setCurrentPathGeographicMapCellPosition(this, this.nextUnvisitedPathGeographicMapCellPosition)
        this.nextUnvisitedPathGeographicMapCellPosition = AllBinary.getFirstUnvisited(this.currentGeographicMapCellHistoryP)
        this.afterNextUnvisitedPathGeographicMapCellPosition = AllBinary.getAfterIfNotLast(this.currentGeographicMapCellHistoryP, this.nextUnvisitedPathGeographicMapCellPosition)
        if AllBinary.getCurrentPathGeographicMapCellPosition(this) != this.nextUnvisitedPathGeographicMapCellPosition
            AllBinary.setStartTimeTNT(this.progressTimeDelayHelper)
        end
        nothing
end


function setWaypointPath(this::UnitWaypointBehavior2, waypointLayer)
        if AllBinary.size(this.waypointPathsListP) != Int32(0)
            AllBinary.setCurrentTargetLayerInterface(this, waypointLayer)
            local MAX::Int32 = staticGet_MAX_VALUE(Integer)
            AllBinary.setCurrentTargetDistance(this, MAX)
            AllBinary.setRandomGeographicMapCellHistory(this, this.waypointPathsListP)
        else
            AllBinary.visit(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(waypointLayer)), this.associatedAdvancedRTSGameLayer)
            AllBinary.update(AllBinary.getCaptionAnimationHelper(this.associatedAdvancedRTSGameLayer), this.unitWaypointStrings.ALREADY_THERE_SHORT, this.basicColorFactory.YELLOW)
            AllBinary.removeWaypoint(this, waypointLayer, this.unitWaypointStrings.ALREADY_THERE)
        end
        nothing
end


function runWaypointPathTask(this::UnitWaypointBehavior2, waypointLayer)
        AllBinary.setWaypointPathsList(this, staticGet_runningWaypointPathList(UnitWaypointBehavior2))
        if AllBinary.isRunning(this.waypointPathRunnable)
            throw(jNewException("Exception", "Should never be running here"))
        end
        AllBinary.setRunning(this.waypointPathRunnable, true)
        AllBinary.setUnitLayer(this.waypointPathRunnable, this.associatedAdvancedRTSGameLayer)
        AllBinary.setTargetLayer(this.waypointPathRunnable, waypointLayer)
        AllBinary.runTask(this.pathFindingThreadPool, this.waypointPathRunnable)
        nothing
end


function removeWaypoint(this::UnitWaypointBehavior2, waypointLayer, reason)
        AllBinary.removeWaypoint(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason)
        AllBinary.remove(this.targetList, waypointLayer)
        AllBinary.removeWaypointList(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, this, this.targetList)
        if this.currentTargetLayerInterfaceP == waypointLayer
            AllBinary.removeWaypointClear(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer)
            AllBinary.clearTarget(this)
        end
        nothing
end


function clearTarget(this::UnitWaypointBehavior2)
        AllBinary.clearTarget(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer)
        AllBinary.setCurrentTargetLayerInterface(this, AllBinary.getNullInstance(CollidableDestroyableDamageableLayer))
        AllBinary.setTrackingWaypoint(this, false)
        local MAX::Int32 = staticGet_MAX_VALUE(Integer)
        AllBinary.setCurrentTargetDistance(this, MAX)
        AllBinary.fireEvent(AllBinary.getInstance(TrackingEventHandler), AllBinary.getTrackingEvent(this.associatedAdvancedRTSGameLayer))
        nothing
end


function isWaypointListEmptyOrOnlyTargets(this::UnitWaypointBehavior2)
        local list = this.targetList
        if AllBinary.size(list) == Int32(0)
            return true
        end
        let
            local index::Int32 = AllBinary.size(list) - Int32(1)
            while index >= Int32(0)
            try
            local layerInterface = (AllBinary.get(list, index))
            if AllBinary.isWaypointListEmptyOrOnlyTargets(layerInterface)
                return false
            end
            finally
                index -= Int32(1)
            end
            end
        end
        return true
end


function isCloseRange(this::UnitWaypointBehavior2, layerInterface, targetDistance)
        return targetDistance < this.closeRange + AllBinary.getHalfHeight(layerInterface)
end


function isInSensorRange(this::UnitWaypointBehavior2, layerInterface, targetDistance)
        return targetDistance < this.sensorRange + AllBinary.getHalfHeight(layerInterface)
end


function getCurrentTargetingStateString(this::UnitWaypointBehavior2)
        local stringBuffer = newStringMaker()
        if this.currentTargetLayerInterfaceP != AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            AllBinary.append(stringBuffer, staticGet_TARGET_LAYER(UnitWaypointBehavior2))
            AllBinary.append(stringBuffer, this.commonSeps.SPACE)
            AllBinary.append(stringBuffer, AllBinary.getName(this.currentTargetLayerInterfaceP))
            AllBinary.append(stringBuffer, " with ")
            AllBinary.append(stringBuffer, staticGet_TARGET_DISTANCE(UnitWaypointBehavior2))
            AllBinary.append(stringBuffer, this.commonSeps.SPACE)
            AllBinary.appendint(stringBuffer, ((AllBinary.getCurrentTargetDistance(this)) % Int32))
        end
        return AllBinary.toString(stringBuffer)
end


function addWaypointFromUser(this::UnitWaypointBehavior2, advancedRTSGameLayer)
        if AllBinary.isDestroyed(advancedRTSGameLayer)
            throw(jNewException("Exception", jstr("Trying to add a dead: ") * jstr(advancedRTSGameLayer)))
        end
        AllBinary.addWaypointFromUser(this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP, this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
        AllBinary.clear(this.targetList)
        AllBinary.add(this.targetList, advancedRTSGameLayer)
        AllBinary.clearTarget(this)
        nothing
end


function addBuildingChase(this::UnitWaypointBehavior2, allbinaryLayer, cellPosition)
        if !AllBinary.contains(AllBinary.getList(this.buildingSteeringVisitor), allbinaryLayer)
            AllBinary.add(AllBinary.getList(this.buildingSteeringVisitor), allbinaryLayer)
            AllBinary.add(AllBinary.getPositionList(this.buildingSteeringVisitor), cellPosition)
        end
        if !AllBinary.contains(AllBinary.getSteeringVisitorList(this), this.buildingSteeringVisitor)
            AllBinary.add(AllBinary.getSteeringVisitorList(this), this.buildingSteeringVisitor)
        end
        nothing
end


function buildingChase(this::UnitWaypointBehavior2, allbinaryLayer, cellPosition)
        return AllBinary.buildingChase(this.associatedAdvancedRTSGameLayer, allbinaryLayer, cellPosition)
end

# extends SteeringVisitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BuildingSteeringVisitor <: JObject
    positionList::Any
    BuildingSteeringVisitor() = new()
end


function initFieldsBuildingSteeringVisitor(this::BuildingSteeringVisitor)
    this.positionList = nothing
        this.positionList = newBasicArrayListD()
    nothing
end

function initBuildingSteeringVisitor(this::BuildingSteeringVisitor)
    initSteeringVisitor(this)
    initFieldsBuildingSteeringVisitor(this)
end

function newBuildingSteeringVisitor()
    this = BuildingSteeringVisitor()
    initBuildingSteeringVisitor(this)
    this
end
    

function visit(this::BuildingSteeringVisitor, anyType)
            local logUtil = AllBinary.getInstance(LogUtil)
            try
                if AllBinary.size(AllBinary.getList(this)) > Int32(0)
                    local allbinaryLayer = (AllBinary.get(AllBinary.getList(this), Int32(0)))
                    local cellPosition = (AllBinary.get(AllBinary.getPositionList(this), Int32(0)))
                    local clear::Bool = AllBinary.buildingChase(this, allbinaryLayer, cellPosition)
                    if clear
                        AllBinary.clear(AllBinary.getList(this))
                        AllBinary.clear(this.positionList)
                        return AllBinary.getInstance(NullUtil).NULL_OBJECT
                    end
                    return AllBinary.getInstance(BooleanFactory).FALSE
                end
                return AllBinary.getInstance(NullUtil).NULL_OBJECT
            catch e
                local commonStrings = AllBinary.getInstance(CommonStrings)
                AllBinary.put(logUtil, commonStrings.EXCEPTION, this, "visit", e)
                return AllBinary.getInstance(NullUtil).NULL_OBJECT
            end
end
    

function getPositionList(this::BuildingSteeringVisitor)
            return this.positionList
end

