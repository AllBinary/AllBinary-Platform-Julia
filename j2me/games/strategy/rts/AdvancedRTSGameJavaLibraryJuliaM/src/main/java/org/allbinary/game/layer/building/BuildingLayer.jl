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
# package org.allbinary.game.layer.building

# extends AdvancedRTSGameLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BuildingLayer <: JObject
    buildingLevelCost::Int32
    productivity::Int32
    efficiency::Int32
    efficiencyPerLevel::Int32
    trackingEvent::Any
    damageFloaters::Any
    damageFloatersPaintableInterface::Any
    healthBar::Any
    pathsHashtable::Any
    local_::Bool
    timeDelayHelper::Any
    BuildingLayer() = new()
end


function initFieldsBuildingLayer(this::BuildingLayer)
    this.buildingLevelCost = Int32(0)
    this.productivity = Int32(0)
    this.efficiency = Int32(0)
    this.efficiencyPerLevel = Int32(0)
    this.trackingEvent = nothing
    this.damageFloaters = nothing
    this.damageFloatersPaintableInterface = nothing
    this.healthBar = nothing
    this.pathsHashtable = nothing
    this.local_ = false
    this.timeDelayHelper = nothing
    this.buildingLevelCost = Int32(0)
    this.productivity = Int32(0)
    
    
    
    
    
    
    
    this.local_ = false
    this.timeDelayHelper = newTimeDelayHelper(Int32(3000))
    nothing
end


function createSimulated(::Type{BuildingLayer})
        local nullAnimationInterfaceFactoryInterface = AllBinary.getFactoryInstance(NullAnimationFactory)
        local nullIndexedAnimationInterfaceFactoryInterface = AllBinary.getFactoryInstance(NullIndexedAnimationFactory)
        return newBuildingLayer(staticGet_REMOTE_INFO(RemoteInfo), AllBinary.getInstance(SimulatedBuildingPropertiesFactory), AllBinary.createPropertiesSimulated(AdvancedRTSProperties), AllBinary.getInstance(GroupFactory).NULL_GROUP_ARRAY, AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_NULL_HEALTH(Health), AllBinary.getInstance(NullRTSFormInputFactory), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, AllBinary.getFactoryInstance(NullIndexedAnimationFactory), staticGet_SINGLETON(RectangleFactory), Int32(0), Int32(0))
end


function initBuildingLayer(this::BuildingLayer, remoteInfo, buildingPropertiesFactory, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
        initAdvancedRTSGameLayer(this, remoteInfo, staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer), advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, newTileLayerPositionIntoViewPosition())
        initFieldsBuildingLayer(this)
        AllBinary.setCollidableInferface(this, newCollidableRTSBehavior(true))
        AllBinary.setWaypoint(AllBinary.getWaypointBehavior(this), newWaypoint(this, AllBinary.getInstance(SelectSound)))
        this.damageFloaters = AllBinary.getDamageFloaters(buildingPropertiesFactory, this)
        this.damageFloatersPaintableInterface = buildingPropertiesFactory.damageFloatersPaintableInterface
        this.healthBar = AllBinary.getHealthBar(buildingPropertiesFactory, this)
        this.pathsHashtable = AllBinary.getHashtable(buildingPropertiesFactory)
        AllBinary.setMaxLevel(this, Int32(30))
        AllBinary.setProductivity(this, Int32(1))
        AllBinary.setEfficiency(this, AllBinary.calculateEfficiency(this))
        this.efficiencyPerLevel = AllBinary.getEfficiencyPerLevel(buildingPropertiesFactory, this)
        this.efficiency = this.efficiencyPerLevel
        AllBinary.generateMoveOutOfBuildAreaPaths(this)
        this.trackingEvent = AllBinary.getTrackingEvent(buildingPropertiesFactory, this)
        nothing
end

function newBuildingLayer(remoteInfo, buildingPropertiesFactory, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
    this = BuildingLayer()
    initBuildingLayer(this, remoteInfo, buildingPropertiesFactory, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y)
    this
end


function initVisibility(this::BuildingLayer, rtsPlayerLayerInterface)
        local advancedRTSPlayerLayerInterface = (rtsPlayerLayerInterface)
        if AllBinary.isLocalPlayer(advancedRTSPlayerLayerInterface)
            this.local_ = true
            AllBinary.addVisibility(this)
        else
            this.local_ = false
        end
        AllBinary.initVisibility(this, rtsPlayerLayerInterface)
        nothing
end


function construct(this::BuildingLayer, rtsPlayerLayerInterface)
        AllBinary.construct(this, rtsPlayerLayerInterface)
        AllBinary.addListenerInterface(AllBinary.getInstance(TrackingEventHandler), this)
        nothing
end


function onMovement(this::BuildingLayer, trackingEvent)
        try
            local layerInterface = (AllBinary.getLayerInterface(trackingEvent))
            if AllBinary.getGroupInterface(layerInterface)[Int32(0) + 1] != AllBinary.getGroupInterface(this)[Int32(0) + 1]
                AllBinary.onMovementFound(layerInterface, this.trackingEvent)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "onMovement", e)
        end
        nothing
end


function processBuiltTick(this::BuildingLayer, allBinaryLayerManager)
        if AllBinary.isDamaged(AllBinary.getHealthInterface(this))
            AllBinary.setAnimationInterface(this, this.destroyAnimationInterface)
        end
        if !AllBinary.isAlive(AllBinary.getHealthInterface(this))
            if AllBinary.isReadyForExplosion(this)
                local currentFrame::Int32 = AllBinary.getFrame(this.destroyAnimationInterface)
                local size::Int32 = AllBinary.getSize(this.destroyAnimationInterface) - Int32(1)
                if currentFrame == size && !AllBinary.isTimeTNT(this.timeDelayHelper)
                    if !AllBinary.isAlive(AllBinary.getHealthInterface(this))
                        AllBinary.setDestroyed(this, true)
                    end
                else
                    AllBinary.nextFrame(this.destroyAnimationInterface)
                end
            else
                AllBinary.setAnimationInterface(this, this.destroyAnimationInterface)
                AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(ExplosionBasicSound))
                AllBinary.onSmallShakeEvent(this.shakeListener)
                AllBinary.vibrate(this.vibration, this.duration, Int32(0), Int32(0))
                AllBinary.setStartTimeTNT(this.timeDelayHelper)
                AllBinary.setReadyForExplosion(this, true)
            end
        else
            AllBinary.processBuiltTick(this, allBinaryLayerManager)
        end
        AllBinary.nextFrame(this.indexedButShouldBeRotationAnimationInterface)
        nothing
end


function calculateEfficiency(this::BuildingLayer)
        return this.efficiencyPerLevel
end


function getCost(this::BuildingLayer)
        local total::Int64 = AllBinary.getCostExponential(AllBinary.getInstance(RTSLayerUtil), (((AllBinary.getLevel(this) * AllBinary.getBuildingLevelCost(this))) % Int64))
        return ((total) % Int32)
end


function getDowngradeCost(this::BuildingLayer)
        local downgradeCost::Int64 = AllBinary.getCostExponential(AllBinary.getInstance(RTSLayerUtil), ((((AllBinary.getLevel(this) - Int32(1)) * AllBinary.getBuildingLevelCost(this))) % Int64))
        AllBinary.putF(this.logUtil, jstr("Cost: ") * jstr(downgradeCost), this, "getDowngradeCost")
        return ((downgradeCost) % Int32) * Int32(9) ÷ Int32(10)
end


function getUpgradeCost(this::BuildingLayer)
        local upgradeCost::Int64 = AllBinary.getCostExponential(AllBinary.getInstance(RTSLayerUtil), ((((AllBinary.getLevel(this) + Int32(1)) * AllBinary.getBuildingLevelCost(this))) % Int64))
        return ((upgradeCost) % Int32)
end


function downgrade(this::BuildingLayer)
        AllBinary.downgrade(this)
        AllBinary.setProductivity(this, AllBinary.getProductivity(this) - Int32(1))
        AllBinary.setEfficiency(this, AllBinary.getEfficiency(this) - AllBinary.calculateEfficiency(this))
        AllBinary.setMaxHealth(AllBinary.getHealthInterface(this), AllBinary.getMaxHealth(AllBinary.getHealthInterface(this)) - ((AllBinary.getLevel(this) + Int32(1)) * Int32(100)))
        nothing
end


function upgrade(this::BuildingLayer)
        AllBinary.upgrade(this)
        AllBinary.setProductivity(this, AllBinary.getProductivity(this) + Int32(1))
        AllBinary.setEfficiency(this, AllBinary.getEfficiency(this) + AllBinary.calculateEfficiency(this))
        AllBinary.setMaxHealth(AllBinary.getHealthInterface(this), AllBinary.getMaxHealth(AllBinary.getHealthInterface(this)) + (AllBinary.getLevel(this) * Int32(100)))
        nothing
end


function getBuildingLevelCost(this::BuildingLayer)
        return this.buildingLevelCost
end


function setBuildingLevelCost(this::BuildingLayer, buildingLevelCost)
        this.buildingLevelCost = buildingLevelCost
        nothing
end


function getProductivity(this::BuildingLayer)
        return this.productivity
end


function setProductivity(this::BuildingLayer, productivity)
        this.productivity = productivity
        nothing
end


function getEfficiency(this::BuildingLayer)
        return this.efficiency
end


function setEfficiency(this::BuildingLayer, efficiency)
        this.efficiency = efficiency
        nothing
end


function generateMoveOutOfBuildAreaPaths(this::BuildingLayer)
        local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(this.geographicMapCellPositionAreaBase)
        local surroundList = AllBinary.getSurroundingGeographicMapCellPositionList(this.geographicMapCellPositionAreaBase)
        local NO_DIRECTION = AllBinary.getInstance(DirectionFactory).NO_DIRECTION
        local geographicMapDirectionUtil = AllBinary.getInstance(GeographicMapDirectionUtil)
        local pathsList = nothing
        local occupyGeographicMapCellPosition = nothing
        local surroundGeographicMapCellPosition = nothing
        local list = nothing
        let
            local index2::Int32 = AllBinary.size(occupyList) - Int32(1)
            while index2 >= Int32(0)
            try
            pathsList = newBasicArrayListD()
            occupyGeographicMapCellPosition = (AllBinary.get(occupyList, index2))
            let
                local index::Int32 = AllBinary.size(surroundList) - Int32(1)
                while index >= Int32(0)
                try
                surroundGeographicMapCellPosition = (AllBinary.get(surroundList, index))
                if AllBinary.getEightDirectionFromCellPositionToAdjacentCellPosition(geographicMapDirectionUtil, surroundGeographicMapCellPosition, occupyGeographicMapCellPosition) != NO_DIRECTION
                    list = newBasicArrayListS(Int32(1))
                    AllBinary.add(list, surroundGeographicMapCellPosition)
                    AllBinary.add(pathsList, list)
                end
                finally
                    index -= Int32(1)
                end
                end
            end
            AllBinary.put(this.pathsHashtable, occupyGeographicMapCellPosition, pathsList)
            finally
                index2 -= Int32(1)
            end
            end
        end
        nothing
end


function getMoveOutOfBuildAreaPath(this::BuildingLayer, geographicMapCellPosition)
        local pathsList = (AllBinary.get(this.pathsHashtable, geographicMapCellPosition))
        return pathsList
end


function getEndGeographicMapCellPositionList(this::BuildingLayer)
        return AllBinary.getSurroundingGeographicMapCellPositionList(this.geographicMapCellPositionAreaBase)
end


function shouldHandleStartSameAsEnd(this::BuildingLayer)
        return false
end


function paint(this::BuildingLayer, graphics)
        if AllBinary.isVisible(this)
            AllBinary.paint(this, graphics)
            AllBinary.paint(this.damageFloatersPaintableInterface, graphics)
            AllBinary.paint(this.healthBar, graphics)
        end
        nothing
end


function damage(this::BuildingLayer, damage, damageType)
        AllBinary.damage(this, damage, damageType)
        AllBinary.add(this.damageFloaters, damage)
        if damage > Int32(0)
            AllBinary.damage(AllBinary.getHealthInterface(this), damage)
        end
        nothing
end


function getDamage(this::BuildingLayer, damageType)
        return Int32(0)
end


function addVisibility(this::BuildingLayer)
        local geographicMapCellPositionArea = this.geographicMapCellPositionAreaBase
        local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(geographicMapCellPositionArea)
        AllBinary.addStationaryCellPositions(AllBinary.getInstance(VisibleCellPositionsSingleton), occupyList)
        local surroundList = AllBinary.getSurroundingGeographicMapCellPositionList(geographicMapCellPositionArea)
        AllBinary.addStationaryCellPositions(AllBinary.getInstance(VisibleCellPositionsSingleton), surroundList)
        nothing
end


function removeVisibility(this::BuildingLayer)
        local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(this.geographicMapCellPositionAreaBase)
        AllBinary.removeStationaryCellPositions(AllBinary.getInstance(VisibleCellPositionsSingleton), occupyList)
        local surroundList = AllBinary.getSurroundingGeographicMapCellPositionList(this.geographicMapCellPositionAreaBase)
        AllBinary.removeStationaryCellPositions(AllBinary.getInstance(VisibleCellPositionsSingleton), surroundList)
        nothing
end


function setDestroyed(this::BuildingLayer, destroyed)
        AllBinary.setDestroyed(this, destroyed)
        if AllBinary.isDestroyed(this)
            AllBinary.removeAll(AllBinary.getInstance(DropCellPositionHistory), this)
            AllBinary.removeListener(AllBinary.getInstance(TrackingEventHandler), this)
            if this.local_
                AllBinary.removeVisibility(this)
            end
            if !AllBinary.isAlive(AllBinary.getHealthInterface(this))
                local damage::Int32 = AllBinary.getMaxHealth(AllBinary.getHealthInterface(this))
                if damage > Int32(10)
                    AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(ExplosionBasicSound))
                    if damage < Int32(100)
                        AllBinary.onSmallShakeEvent(this.shakeListener)
                        AllBinary.vibrate(this.vibration, this.duration, Int32(0), Int32(0))
                    elseif damage < Int32(1000)
                        AllBinary.onMediumShakeEvent(this.shakeListener)
                        AllBinary.vibrate(this.vibration, this.duration * Int32(2), Int32(0), Int32(0))
                    elseif damage < Int32(3000)
                        AllBinary.onLargeShakeEvent(this.shakeListener)
                        AllBinary.vibrate(this.vibration, this.duration * Int32(4), Int32(0), Int32(0))
                    end
                end
            end
        end
        nothing
end


function createHudPaintable(this::BuildingLayer)
        local buildingInfoHudPaintable = AllBinary.getInstance(BuildingInfoHudPaintable)
        AllBinary.setBasicColorP(buildingInfoHudPaintable, AllBinary.getForegroundBasicColor(this.allBinaryGameLayerManagerP))
        AllBinary.setRtsLayer(buildingInfoHudPaintable, this)
        return buildingInfoHudPaintable
end


function getHudPaintable(this::BuildingLayer)
        local buildingInfoHudPaintable = AllBinary.getInstance(BuildingInfoHudPaintable)
        return buildingInfoHudPaintable
end


function getType(this::BuildingLayer)
        return AllBinary.getStaticType(BuildingLayer)
end


function getStaticType(::Type{BuildingLayer})
        return Int32(2)
end


function getRotationAnimationInterface(this::BuildingLayer)
        return AllBinary.getRotationAnimationInterface(this)
end


function setFrame(this::BuildingLayer, index)
        AllBinary.setFrame(this, index)
        nothing
end

