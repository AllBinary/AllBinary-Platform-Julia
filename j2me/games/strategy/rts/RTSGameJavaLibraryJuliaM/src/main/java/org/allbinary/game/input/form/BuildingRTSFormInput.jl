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
# package org.allbinary.game.input.form

# extends RTSFormInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BuildingRTSFormInput <: JObject
    isUnitProducer::Bool
    buildOnPathGameNotificationEvent::Any
    spotTakenGameNotificationEvent::Any
    selectBuildSpotGameNotificationEvent::Any
    roadCollisionGameNotificationEvent::Any
    noMoneyGameNotificationEvent::Any
    buildingCollisionGameNotificationEvent::Any
    structureToCloseCollisionGameNotificationEvent::Any
    buildingGameNotificationEvent::Any
    mapEdgeGameNotificationEvent::Any
    dropCellPositionHistory::Any
    BuildingRTSFormInput() = new()
end


function initFieldsBuildingRTSFormInput(this::BuildingRTSFormInput)
    this.isUnitProducer = false
    this.buildOnPathGameNotificationEvent = nothing
    this.spotTakenGameNotificationEvent = nothing
    this.selectBuildSpotGameNotificationEvent = nothing
    this.roadCollisionGameNotificationEvent = nothing
    this.noMoneyGameNotificationEvent = nothing
    this.buildingCollisionGameNotificationEvent = nothing
    this.structureToCloseCollisionGameNotificationEvent = nothing
    this.buildingGameNotificationEvent = nothing
    this.mapEdgeGameNotificationEvent = nothing
    this.dropCellPositionHistory = nothing
    
    
    
    
    
    
    
    
    
    
    this.dropCellPositionHistory = AllBinary.getInstance(DropCellPositionHistory)
    nothing
end


function initBuildingRTSFormInput(this::BuildingRTSFormInput, groupInterface, isUnitProducer)
        initRTSFormInput(this, groupInterface)
        initFieldsBuildingRTSFormInput(this)
        this.isUnitProducer = isUnitProducer
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        this.buildOnPathGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).BUILD_ON_PATH, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.spotTakenGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).SPOT_TAKEN, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.selectBuildSpotGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).SELECT_BUILD_SPOT, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.roadCollisionGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).ROAD_COLLISION, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.noMoneyGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).NO_MONEY, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.buildingCollisionGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).BUILDING_COLLISION, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.structureToCloseCollisionGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).STRUCTURE_TO_CLOSE, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.buildingGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).BUILDING, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.mapEdgeGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).MAP_EDGE, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        nothing
end

function newBuildingRTSFormInput(groupInterface, isUnitProducer)
    this = BuildingRTSFormInput()
    initBuildingRTSFormInput(this, groupInterface, isUnitProducer)
    this
end


function setAllBinaryGameLayerManager(this::BuildingRTSFormInput, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        AllBinary.setBasicColorP(this.buildOnPathGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.spotTakenGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.selectBuildSpotGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.roadCollisionGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.noMoneyGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.buildingCollisionGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.structureToCloseCollisionGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.buildingGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.mapEdgeGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        nothing
end


function processGameSpecific(this::BuildingRTSFormInput, associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex)
        AllBinary.process(this, layerManager)
        AllBinary.buildFromMotionInput(this, rtsPlayerLayerInterface, layerManager, item, itemIndex)
        nothing
end


function isPositionBlocked(this::BuildingRTSFormInput)
        return AllBinary.isCellPositionWithDrop(this.dropCellPositionHistory, AllBinary.getSelectedGeographicCellPosition(this))
end


function isDemoLocked(this::BuildingRTSFormInput, item)
        local factoryItem = (item)
        local layerInterfaceFactoryInterface = (AllBinary.getLayerInterfaceFactoryInterface(factoryItem))
        if AllBinary.isLocked(AllBinary.getInstance(LockedUtil)) && AllBinary.isDemoLocked(layerInterfaceFactoryInterface)
            return true
        else
            return false
        end
end


function buildFromMotionInput(this::BuildingRTSFormInput, rtsPlayerLayerInterface, layerManager, item, itemIndex)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, commonStrings.START, this, "buildFromMotionInput")
        if layerManager === nothing
            throw(jNewException("RuntimeException", ""))
        end
        local geographicMapCompositeInterface = (layerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        if AllBinary.isDemoLocked(this, item)
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            AllBinary.fireWithColor(AllBinary.getInstance(LockedFeatureNotificationUtil), AllBinary.getForegroundBasicColor(geographicMapInterface))
            return
        end
        local geographicMapCellPosition = AllBinary.getSelectedGeographicCellPosition(this)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            if !AllBinary.isPositionBlocked(this)
                local geographicMapCellType = AllBinary.getCellTypeAt(geographicMapInterface, geographicMapCellPosition)
                local raceTrackGeographicMapCellTypeFactory = (AllBinary.getGeographicMapCellTypeFactory(geographicMapInterface))
                if !AllBinary.isPath(raceTrackGeographicMapCellTypeFactory, geographicMapCellType)
                    if this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1] == AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
                        this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1] = AllBinary.getInstance(this, layerManager, item, geographicMapCellPosition)
                    else
                        local positionedLayer = (this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1])
                        local cellPoint = AllBinary.getPoint(geographicMapCellPosition)
                        AllBinary.setPosition(positionedLayer, AllBinary.getX(cellPoint), AllBinary.getY(cellPoint), AllBinary.getZ(cellPoint))
                        AllBinary.update(positionedLayer.geographicMapCellPositionAreaBase, geographicMapInterface)
                    end
                    local rtsLayer = (this.newUnconstructedRTSLayerInterfaceArray[itemIndex + 1])
                    AllBinary.attemptBuild(this, rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex)
                else
                    AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
                    if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                        AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.buildOnPathGameNotificationEvent)
                    end
                end
            else
                AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
                if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                    AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.spotTakenGameNotificationEvent)
                end
            end
        else
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.selectBuildSpotGameNotificationEvent)
            end
        end
        nothing
end


function attemptBuild(this::BuildingRTSFormInput, rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), "Layer: "), AllBinary.toString(AllBinary.getInstance(StringUtil), layerInterface))), this, "attemptBuild")
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(geographicMapCellPositionArea)
        if !AllBinary.isBuildAttemptValid(this, rtsPlayerLayerInterface, layerInterface)
            return false
        end
        local geographicMapCellType = nothing
        let
            local index::Int32 = AllBinary.size(occupyList) - Int32(1)
            while index >= Int32(0)
            try
            local geographicMapCompositeInterface = (layerManager)
            local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
            geographicMapCellType = AllBinary.getCellTypeAt(geographicMapInterface, (AllBinary.get(occupyList, index)))
            local raceTrackGeographicMapCellTypeFactory = (AllBinary.getGeographicMapCellTypeFactory(geographicMapInterface))
            if AllBinary.isPath(raceTrackGeographicMapCellTypeFactory, geographicMapCellType)
                AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
                if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                    AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.roadCollisionGameNotificationEvent)
                end
                return false
            end
            finally
                index -= Int32(1)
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
            AllBinary.add(this, rtsPlayerLayerInterface, layerManager, layerInterface)
            return true
        else
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.noMoneyGameNotificationEvent)
            end
            return false
        end
end


function isBuildAttemptValid(this::BuildingRTSFormInput, rtsPlayerLayerInterface, layerInterface)
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(geographicMapCellPositionArea)
        if AllBinary.anyCellPositionWithDrop(this.dropCellPositionHistory, occupyList)
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.buildingCollisionGameNotificationEvent)
            end
            return false
        end
        if this.isUnitProducer && AllBinary.anyCellPositionWithDrop(this.dropCellPositionHistory, AllBinary.getSurroundingGeographicMapCellPositionList(geographicMapCellPositionArea))
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.structureToCloseCollisionGameNotificationEvent)
            end
            return false
        else
            if AllBinary.isSurroundingCellsOffMap(this, layerInterface)
                AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
                if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                    AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.mapEdgeGameNotificationEvent)
                end
                return false
            end
        end
        return true
end


function add(this::BuildingRTSFormInput, rtsPlayerLayerInterface, layerManager, layerInterface)
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(geographicMapCellPositionArea)
        AllBinary.addAll(this.dropCellPositionHistory, occupyList, layerInterface)
        local rtsPlayerGameInput = (AllBinary.getPlayerGameInput(rtsPlayerLayerInterface))
        AllBinary.setSelectedRTSLayer(rtsPlayerGameInput, layerInterface, AllBinary.getSelectedGeographicCellPosition(this))
        AllBinary.append(layerManager, layerInterface)
        AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(BuildingSound))
        if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
            AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.buildingGameNotificationEvent)
        end
        nothing
end


function isSurroundingCellsOffMap(this::BuildingRTSFormInput, layerInterface)
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(geographicMapCellPositionArea)
        local surroundList = AllBinary.getSurroundingGeographicMapCellPositionList(geographicMapCellPositionArea)
        local occupySize::Int32 = AllBinary.size(occupyList)
        local surroundSize::Int32 = AllBinary.size(surroundList)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "occupySize: ")
        AllBinary.appendint(stringBuffer, occupySize)
        AllBinary.append(stringBuffer, " surroundSize: ")
        AllBinary.appendint(stringBuffer, surroundSize)
        AllBinary.append(stringBuffer, " surroundList: ")
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), surroundList))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "isSurroundingCellsOffMap")
        local isSurroundOffMap::Bool = false
        if occupySize == Int32(1) && surroundSize != Int32(8)
            isSurroundOffMap = true
        elseif occupySize == Int32(4) && surroundSize != Int32(12)
            isSurroundOffMap = true
        end
        if occupySize == Int32(0) || isSurroundOffMap
            return true
        else
            return false
        end
end

