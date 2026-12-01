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
# package org.allbinary.game.input.form

# extends RTSFormInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WaypointRTSFormInput <: JObject
    WAYPOINT_EVENT::Any
    dragToSpotGameNotificationEvent::Any
    spotTakenGameNotificationEvent::Any
    buildingCollisionGameNotificationEvent::Any
    roadCollisionGameNotificationEvent::Any
    newWaypointGameNotificationEvent::Any
    noMoneyGameNotificationEvent::Any
    isPrimaryWaypointCreator::Bool
    stickyAssociatedRtsLayer::Any
    WaypointRTSFormInput() = new()
end


function initFieldsWaypointRTSFormInput(this::WaypointRTSFormInput)
    this.WAYPOINT_EVENT = nothing
    this.dragToSpotGameNotificationEvent = nothing
    this.spotTakenGameNotificationEvent = nothing
    this.buildingCollisionGameNotificationEvent = nothing
    this.roadCollisionGameNotificationEvent = nothing
    this.newWaypointGameNotificationEvent = nothing
    this.noMoneyGameNotificationEvent = nothing
    this.isPrimaryWaypointCreator = false
    this.stickyAssociatedRtsLayer = nothing
    this.WAYPOINT_EVENT = newRTSLayerEvent(staticGet_NULL_RTS_LAYER(NullRTSLayer))
    
    
    
    
    
    
    
    this.stickyAssociatedRtsLayer = staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer)
    nothing
end


function initWaypointRTSFormInput(this::WaypointRTSFormInput, groupInterface, isPrimaryWaypointCreator)
        initRTSFormInput(this, groupInterface)
        initFieldsWaypointRTSFormInput(this)
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        this.dragToSpotGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).DRAG_TO_SPOT, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.WHITE, AllBinary.getInstance(BooleanFactory).FALSE)
        this.spotTakenGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).SPOT_TAKEN, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.WHITE, AllBinary.getInstance(BooleanFactory).FALSE)
        this.buildingCollisionGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).BUILDING_COLLISION, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.WHITE, AllBinary.getInstance(BooleanFactory).FALSE)
        this.roadCollisionGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).ROAD_COLLISION, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.WHITE, AllBinary.getInstance(BooleanFactory).FALSE)
        this.newWaypointGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).NEW_WAYPOINT, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.WHITE, AllBinary.getInstance(BooleanFactory).FALSE)
        this.noMoneyGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).NO_MONEY, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.WHITE, AllBinary.getInstance(BooleanFactory).FALSE)
        nothing
end

function newWaypointRTSFormInput(groupInterface, isPrimaryWaypointCreator)
    this = WaypointRTSFormInput()
    initWaypointRTSFormInput(this, groupInterface, isPrimaryWaypointCreator)
    this
end


function setAllBinaryGameLayerManager(this::WaypointRTSFormInput, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        AllBinary.setBasicColorP(this.dragToSpotGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.spotTakenGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.buildingCollisionGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.roadCollisionGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.newWaypointGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.noMoneyGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        nothing
end


function processAtPoint(this::WaypointRTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
        AllBinary.process(this, layerManager)
        if AllBinary.isStickyItemSelected(this) || associatedRtsLayer === AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            if AllBinary.isStickyItemSelected(this) && associatedRtsLayer === AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
                local geographicMapCompositeInterface = (layerManager)
                local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
                local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
                local x::Int32 = AllBinary.getX(point) + AllBinary.getXP(allBinaryTiledLayer)
                local y::Int32 = AllBinary.getY(point) + AllBinary.getYP(allBinaryTiledLayer)
                local geographicMapCellPosition = AllBinary.getCellPositionAtXY(geographicMapInterface, x, y)
                AllBinary.processCellPosition(this, rtsPlayerLayerInterface, layerManager, geographicMapCellPosition)
            else
                if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                    AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.dragToSpotGameNotificationEvent)
                end
            end
        else
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.spotTakenGameNotificationEvent)
            end
        end
        nothing
end


function processCellPosition(this::WaypointRTSFormInput, rtsPlayerLayerInterface, layerManager, geographicMapCellPosition)
        local itemIndex::Int32 = AllBinary.getSelectedStickyItemIndex(this)
        if this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1] == AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1] = AllBinary.getInstance(this, layerManager, AllBinary.getSelectedStickyItem(this), geographicMapCellPosition)
        else
            local cellPoint = AllBinary.getPoint(geographicMapCellPosition)
            local rtsLayer = (this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1])
            AllBinary.setPosition(rtsLayer, AllBinary.getX(cellPoint), AllBinary.getY(cellPoint), AllBinary.getZP(rtsLayer))
            local geographicMapCompositeInterface = (rtsLayer.allBinaryGameLayerManagerP)
            local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
            AllBinary.update(rtsLayer.geographicMapCellPositionAreaBase, geographicMapInterface)
        end
        AllBinary.attemptBuild(this, rtsPlayerLayerInterface, layerManager, (this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1]), itemIndex)
        nothing
end


function processStickyGameSpecific(this::WaypointRTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        AllBinary.putF(this.logUtil, jstr("Set Sticking Item: ") * jstr(item), this, "processSticky")
        AllBinary.setSelectedStickyItem(this, item)
        AllBinary.setSelectedStickyItemIndex(this, index)
        AllBinary.setStickyItemSelected(this, true)
        this.stickyAssociatedRtsLayer = (associatedRtsLayer)
        AllBinary.put(AllBinary.getHashtable(this), staticGet_ID(Layer), associatedRtsLayer)
        nothing
end


function attemptBuild(this::WaypointRTSFormInput, rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex)
        AllBinary.putF(this.logUtil, jstr("Layer: ") * jstr(layerInterface), this, "attemptBuild")
        if layerInterface === nothing
            AllBinary.put(this.logUtil, "Layer was null", this, "attemptBuild", jNewException("Exception", ""))
            return false
        end
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        local list = AllBinary.getOccupyingGeographicMapCellPositionList(geographicMapCellPositionArea)
        if AllBinary.anyCellPositionWithDrop(AllBinary.getInstance(DropCellPositionHistory), list) || AllBinary.anyCellPositionWithDrop(AllBinary.getInstance(WaypointCellPositionHistory), list)
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.buildingCollisionGameNotificationEvent)
            end
            return false
        end
        local geographicMapCompositeInterface = (layerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        local raceTrackGeographicMapCellTypeFactory = (AllBinary.getGeographicMapCellTypeFactory(geographicMapInterface))
        local geographicMapCellType = nothing
        let
            local index::Int32 = AllBinary.size(list)
            while (index -= Int32(1)) >= Int32(0)
            try
            geographicMapCellType = AllBinary.getCellTypeAt(geographicMapInterface, (AllBinary.get(list, index)))
            if AllBinary.isPath(raceTrackGeographicMapCellTypeFactory, geographicMapCellType)
                AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
                if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                    AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.roadCollisionGameNotificationEvent)
                end
                return false
            end
            finally
            end
            end
        end
        local cost::Int32 = AllBinary.getCost(layerInterface)
        local capital = AllBinary.getCapital(rtsPlayerLayerInterface)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "Trying to Build: ")
        AllBinary.append(stringBuffer, AllBinary.getName(layerInterface))
        AllBinary.append(stringBuffer, " for: \$")
        AllBinary.appendint(stringBuffer, cost)
        AllBinary.append(stringBuffer, " with ")
        AllBinary.appendint(stringBuffer, ((AllBinary.getTotalMoney(capital)) % Int32))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "attemptBuild")
        if cost <= AllBinary.getTotalMoney(capital)
            AllBinary.construct(layerInterface, rtsPlayerLayerInterface)
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1] = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            AllBinary.removeMoney(capital, cost)
            AllBinary.addList(AllBinary.getInstance(WaypointCellPositionHistory), list, layerInterface)
            local geographicMapCellPosition = AllBinary.getCellPositionAtXY(geographicMapInterface, AllBinary.getXP(layerInterface), AllBinary.getYP(layerInterface))
            local waypointLayer = (layerInterface)
            AllBinary.addWayPoint(this, waypointLayer)
            local rtsPlayerGameInput = (AllBinary.getPlayerGameInput(rtsPlayerLayerInterface))
            AllBinary.setSelectedRTSLayer(rtsPlayerGameInput, layerInterface, geographicMapCellPosition)
            local advancedRTSPlayerLayerInterface = (rtsPlayerLayerInterface)
            AllBinary.addWaypoint(AllBinary.getAdvancedPlayerOwnedRTSLayers(advancedRTSPlayerLayerInterface), layerInterface)
            AllBinary.append(layerManager, layerInterface)
            local waypointAvancedRTSGameLayer = (waypointLayer)
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getSound(AllBinary.getWaypoint(AllBinary.getWaypointBehavior(waypointAvancedRTSGameLayer))))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.newWaypointGameNotificationEvent)
            end
            return true
        else
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.noMoneyGameNotificationEvent)
            end
            return false
        end
end


function addWayPoint(this::WaypointRTSFormInput, layerInterface)
        local stickyAssociatedAdvandedRtsLayer = (this.stickyAssociatedRtsLayer)
        local list = AllBinary.getOwnedWaypointList(AllBinary.getWaypointBehavior(stickyAssociatedAdvandedRtsLayer))
        AllBinary.destroyAndClear(AllBinary.getInstance(RTSLayerUtil), list)
        AllBinary.add(list, layerInterface)
        if this.isPrimaryWaypointCreator
            AllBinary.setWaypointLayer(AllBinary.getInstance(PrimaryWaypointHelper), layerInterface)
        end
        AllBinary.setRtsLayer(this.WAYPOINT_EVENT, layerInterface)
        AllBinary.fireEvent(AllBinary.getInstance(WaypointEventHandlerFactory, AllBinary.getGroupInterface(layerInterface)[Int32(0) + 1]), this.WAYPOINT_EVENT)
        nothing
end

