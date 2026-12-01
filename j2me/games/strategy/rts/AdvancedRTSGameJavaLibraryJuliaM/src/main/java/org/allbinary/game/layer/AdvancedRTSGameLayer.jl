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
# package org.allbinary.game.layer

# extends RTSLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AdvancedRTSGameLayer <: JObject
    shakeListener::Any
    vibration::Any
    duration::Int32
    parentLayer::Any
    waypointBehaviorBase::Any
    AdvancedRTSGameLayer() = new()
end


function initFieldsAdvancedRTSGameLayer(this::AdvancedRTSGameLayer)
    this.shakeListener = nothing
    this.vibration = nothing
    this.duration = Int32(0)
    this.parentLayer = nothing
    this.waypointBehaviorBase = nothing
    
    
    
    this.parentLayer = staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer)
    this.waypointBehaviorBase = AllBinary.getInstance(NullTickable)
    nothing
end


function createSimulated(::Type{AdvancedRTSGameLayer})
        local nullAnimationInterfaceFactoryInterface = AllBinary.getFactoryInstance(NullAnimationFactory)
        local nullIndexedAnimationInterfaceFactoryInterface = AllBinary.getFactoryInstance(NullIndexedAnimationFactory)
        return newAdvancedRTSGameLayer(staticGet_REMOTE_INFO(RemoteInfo), staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer), AllBinary.createPropertiesSimulated(AdvancedRTSProperties), AllBinary.getInstance(GroupFactory).NULL_GROUP_ARRAY, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_NULL_HEALTH(Health), AllBinary.getInstance(NullRTSFormInputFactory), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, AllBinary.getFactoryInstance(NullIndexedAnimationFactory), staticGet_SINGLETON(RectangleFactory), Int32(0), Int32(0), newTileLayerPositionIntoViewPosition())
end


function initAdvancedRTSGameLayer(this::AdvancedRTSGameLayer, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
        initRTSLayer(this, remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
        initFieldsAdvancedRTSGameLayer(this)
        AllBinary.setVisible(this, false)
        AllBinary.setWaypointBehavior(this, newWaypointBehaviorBase())
        this.shakeListener = advancedRTSProperties.shakeListener
        this.vibration = advancedRTSProperties.vibration
        this.duration = advancedRTSProperties.duration
        AllBinary.setParentLayer(this, parentLayer)
        nothing
end

function newAdvancedRTSGameLayer(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
    this = AdvancedRTSGameLayer()
    initAdvancedRTSGameLayer(this, remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
    this
end


function updateWaypointBehavior(this::AdvancedRTSGameLayer, geographicMapInterface)
        AllBinary.updateWaypointBehavior(this, geographicMapInterface)
        AllBinary.setAllBinaryGameLayerManager(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(this)), this.allBinaryGameLayerManagerP)
        nothing
end


function initVisibility(this::AdvancedRTSGameLayer, rtsPlayerLayerInterface)
        local advancedRTSPlayerLayerInterface = (rtsPlayerLayerInterface)
        if AllBinary.isLocalPlayer(advancedRTSPlayerLayerInterface) || AllBinary.getGameType(advancedRTSPlayerLayerInterface) == AllBinary.getInstance(GameTypeFactory).BOT
            AllBinary.setVisible(this, true)
        else
            AllBinary.setVisible(this, false)
        end
        nothing
end


function construct(this::AdvancedRTSGameLayer, rtsPlayerLayerInterface)
        AllBinary.construct(this, rtsPlayerLayerInterface)
        AllBinary.initVisibility(this, rtsPlayerLayerInterface)
        AllBinary.addListenerInterface(AllBinary.getInstance(BuildingEventHandler), AllBinary.getWaypoint(AllBinary.getWaypointBehavior(this)))
        nothing
end


function setDestroyed(this::AdvancedRTSGameLayer, destroyed)
        AllBinary.setDestroyed(this, destroyed)
        if AllBinary.isDestroyed(this)
            AllBinary.removeListener(AllBinary.getInstance(BuildingEventHandler), AllBinary.getWaypoint(AllBinary.getWaypointBehavior(this)))
            AllBinary.removeListener(AllBinary.getInstance(BuildingEventHandler), this)
            AllBinary.addListener(AllBinary.getInstance(DestroyedEventHandler), this)
            AllBinary.destroyAndClear(AllBinary.getInstance(RTSLayerUtil), AllBinary.getOwnedWaypointList(AllBinary.getWaypointBehavior(this)))
        end
        nothing
end


function getParentLayer(this::AdvancedRTSGameLayer)
        return this.parentLayer
end


function setParentLayer(this::AdvancedRTSGameLayer, parentLayer)
        this.parentLayer = parentLayer
        nothing
end


function getWaypointBehavior(this::AdvancedRTSGameLayer)
        return (this.waypointBehaviorBase)
end


function setWaypointBehavior(this::AdvancedRTSGameLayer, unitWaypointHelper)
        this.waypointBehaviorBase = unitWaypointHelper
        nothing
end


function getWaypointLogHelper(this::AdvancedRTSGameLayer)
        return this.waypointLogHelperP
end


function getWaypoint2LogHelper(this::AdvancedRTSGameLayer)
        return this.waypoint2LogHelperP
end


function getWaypointRunnableLogHelper(this::AdvancedRTSGameLayer)
        return this.waypointRunnableLogHelperP
end


function shouldAddWaypointFromBuilding(this::AdvancedRTSGameLayer)
        if this.parentLayer !== staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer)
            local parentAdvancedRTSGameLayer = (this.parentLayer)
            if AllBinary.getType(parentAdvancedRTSGameLayer) != Int32(1)
                return true
            end
        end
        return false
end


function isWaypointListEmptyOrOnlyTargets(this::AdvancedRTSGameLayer)
        if AllBinary.getType(this) != Int32(1)
            return true
        end
        return false
end


function buildingChase(this::AdvancedRTSGameLayer, allbinaryLayer, cellPosition)
        local geographicMapCellPosition = AllBinary.getCurrentGeographicMapCellPosition(this)
        local buildingDirection = AllBinary.getDirectionFromCellPositionToAdjacentCellPosition(AllBinary.getInstance(GeographicMapDirectionUtil), geographicMapCellPosition, cellPosition)
        local angleInfo = AllBinary.getAngleInfoP(AllBinary.getRotationAnimationInterface(this))
        local angle::Int32 = AllBinary.adjustAngleToFrameAngle(AllBinary.getInstance(FrameUtil), AllBinary.getAngle(angleInfo) + Int32(90))
        local gameKeyEventFactory = AllBinary.getInstance(GameKeyEventFactory)
        if buildingDirection === AllBinary.getInstance(DirectionFactory).UP
            AllBinary.buildingAbove(this.rtsLayer2LogHelper, this)
            if angle > Int32(180) && angle < Int32(360)
                AllBinary.buildingChaseLeft(this.rtsLayer2LogHelper, this, angle)
                AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_LEFT(Canvas)))
                if angle <= Int32(190)
                    return true
                end
            else
                AllBinary.buildingChaseRight(this.rtsLayer2LogHelper, this, angle)
                AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_RIGHT(Canvas)))
                if angle >= Int32(170)
                    return true
                end
            end
        elseif buildingDirection === AllBinary.getInstance(DirectionFactory).DOWN
            AllBinary.buildingDown(this.rtsLayer2LogHelper, this)
            if angle > Int32(180) && angle < Int32(360)
                AllBinary.buildingChaseLeft(this.rtsLayer2LogHelper, this, angle)
                AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_RIGHT(Canvas)))
                if angle > Int32(315)
                    return true
                end
            else
                AllBinary.buildingChaseRight(this.rtsLayer2LogHelper, this, angle)
                AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_LEFT(Canvas)))
                if angle < Int32(45)
                    return true
                end
            end
        elseif buildingDirection === AllBinary.getInstance(DirectionFactory).LEFT
            AllBinary.buildingLeft(this.rtsLayer2LogHelper)
            if angle > Int32(90) && angle < Int32(270)
                AllBinary.buildingChaseDown(this.rtsLayer2LogHelper, this, angle)
                AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_LEFT(Canvas)))
                if angle < Int32(135)
                    return true
                end
            else
                AllBinary.buildingChaseUp(this.rtsLayer2LogHelper, this, angle)
                AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_RIGHT(Canvas)))
                if angle > Int32(45)
                    return true
                end
            end
        elseif buildingDirection === AllBinary.getInstance(DirectionFactory).RIGHT
            AllBinary.buildingRight(this.rtsLayer2LogHelper)
            if angle > Int32(90) && angle < Int32(270)
                AllBinary.buildingChaseDown(this.rtsLayer2LogHelper, this, angle)
                AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_RIGHT(Canvas)))
                if angle > Int32(225)
                    return true
                end
            else
                AllBinary.buildingChaseUp(this.rtsLayer2LogHelper, this, angle)
                AllBinary.add(AllBinary.getGameKeyEventList(this), AllBinary.getInstanceForKey(gameKeyEventFactory, this, staticGet_LEFT(Canvas)))
                if angle < Int32(315) && angle > Int32(180)
                    return true
                end
            end
        else
            return true
        end
        return false
end


function getSurroundingGeographicMapCellPositionList(this::AdvancedRTSGameLayer)
        local geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        AllBinary.update(this.geographicMapCellPositionAreaBase, geographicMapInterface)
        return AllBinary.getSurroundingGeographicMapCellPositionList(this.geographicMapCellPositionAreaBase)
end


function setSelected(this::AdvancedRTSGameLayer, selected)
        AllBinary.setSelected(this, selected)
        if this.debug
            if selected
                this.waypointLogHelperP = AllBinary.getInstance(WaypointSelectedLogHelper)
                this.waypoint2LogHelperP = AllBinary.getInstance(Waypoint2SelectedLogHelper)
                this.waypointRunnableLogHelperP = AllBinary.getInstance(WaypointRunnableSelectedLogHelper)
            else
                this.waypointLogHelperP = AllBinary.getInstance(WaypointLogHelper)
                this.waypoint2LogHelperP = AllBinary.getInstance(Waypoint2LogHelper)
                this.waypointRunnableLogHelperP = AllBinary.getInstance(WaypointRunnableLogHelper)
            end
        end
        nothing
end


function onDestroyed(this::AdvancedRTSGameLayer, destroyedEvent)
        try
            local layerInterface = AllBinary.getLayerInterface(destroyedEvent)
            if layerInterface === this
                AllBinary.removeListener(AllBinary.getInstance(DestroyedEventHandler), this)
                local waypoint = (AllBinary.getWaypoint(AllBinary.getWaypointBehavior(this)))
                AllBinary.reset(waypoint)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "onDestroyed", e)
        end
        nothing
end

