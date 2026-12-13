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
# java-import org.allbinary.game.input.RTSPlayerGameInput
# java-import org.allbinary.game.layer.DemoLockedWithCostLayerInterfaceFactoryInterface
# java-import org.allbinary.game.layer.GeographicMapCellPositionAreaBase
# java-import org.allbinary.game.layer.RTSGameStrings
# java-import org.allbinary.game.layer.RTSLayer
# java-import org.allbinary.game.layer.RTSPlayerLayerInterface
# java-import org.allbinary.game.layer.capital.Capital
# java-import org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem
# java-import org.allbinary.graphics.form.item.ABCustomItem
# java-import org.allbinary.media.audio.BuildingSound
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.java.bool.BooleanFactory
# java-import org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil
# java-import org.allbinary.logic.system.security.licensing.LockedUtil
# java-import org.allbinary.game.identification.Group
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.hud.event.GameNotificationEvent
# java-import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.media.audio.ErrorSound
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellType
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
# java-import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
# java-import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory

# extends RTSFormInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BuildingRTSFormInput <: JObject
    isUnitProducer_pBuildingRTSFormInput::Bool
    buildOnPathGameNotificationEvent_pBuildingRTSFormInput::Any
    spotTakenGameNotificationEvent_pBuildingRTSFormInput::Any
    selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput::Any
    roadCollisionGameNotificationEvent_pBuildingRTSFormInput::Any
    noMoneyGameNotificationEvent_pBuildingRTSFormInput::Any
    buildingCollisionGameNotificationEvent_pBuildingRTSFormInput::Any
    structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput::Any
    buildingGameNotificationEvent_pBuildingRTSFormInput::Any
    mapEdgeGameNotificationEvent_pBuildingRTSFormInput::Any
    dropCellPositionHistory_pBuildingRTSFormInput::Any
    BuildingRTSFormInput() = new(false, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsBuildingRTSFormInput(this::BuildingRTSFormInput)
    
    
    
    
    
    
    
    
    
    
    this.dropCellPositionHistory_pBuildingRTSFormInput = AllBinary.getInstance(DropCellPositionHistory)
    nothing
end


function initBuildingRTSFormInput(this::BuildingRTSFormInput, groupInterface, isUnitProducer)
        jInitBase(:RTSFormInput, this, groupInterface)
        initFieldsBuildingRTSFormInput(this)
        this.isUnitProducer_pBuildingRTSFormInput = isUnitProducer
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        this.buildOnPathGameNotificationEvent_pBuildingRTSFormInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).BUILD_ON_PATH, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.spotTakenGameNotificationEvent_pBuildingRTSFormInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).SPOT_TAKEN, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).SELECT_BUILD_SPOT, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.roadCollisionGameNotificationEvent_pBuildingRTSFormInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).ROAD_COLLISION, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.noMoneyGameNotificationEvent_pBuildingRTSFormInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).NO_MONEY, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).BUILDING_COLLISION, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).STRUCTURE_TO_CLOSE, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.buildingGameNotificationEvent_pBuildingRTSFormInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).BUILDING, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.mapEdgeGameNotificationEvent_pBuildingRTSFormInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).MAP_EDGE, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        nothing
end

function newBuildingRTSFormInput(groupInterface, isUnitProducer)
    initializeJavaClass(BuildingRTSFormInput)
    this = BuildingRTSFormInput()
    initBuildingRTSFormInput(this, groupInterface, isUnitProducer)
    this
end


function setAllBinaryGameLayerManager(this::BuildingRTSFormInput, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        jSuperInvoke(AllBinary.setAllBinaryGameLayerManager, RTSFormInput, this, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
        AllBinary.setBasicColorP(this.buildOnPathGameNotificationEvent_pBuildingRTSFormInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.spotTakenGameNotificationEvent_pBuildingRTSFormInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.roadCollisionGameNotificationEvent_pBuildingRTSFormInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.noMoneyGameNotificationEvent_pBuildingRTSFormInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.buildingGameNotificationEvent_pBuildingRTSFormInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.mapEdgeGameNotificationEvent_pBuildingRTSFormInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        nothing
end


function processGameSpecific(this::BuildingRTSFormInput, associatedRtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer), rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerManager::jOverloadType(:AllBinaryLayerManager), item::jOverloadType(:ABCustomItem), itemIndex)
        jSuperInvoke(AllBinary.process, RTSFormInput, this, layerManager)
        AllBinary.buildFromMotionInput(this, rtsPlayerLayerInterface, layerManager, item, itemIndex)
        nothing
end


function isPositionBlocked(this::BuildingRTSFormInput)
        return AllBinary.isCellPositionWithDrop(this.dropCellPositionHistory_pBuildingRTSFormInput, AllBinary.getSelectedGeographicCellPosition(this))
end


function isDemoLocked(this::BuildingRTSFormInput, item::jOverloadType(:ABCustomItem))
        local factoryItem = (item)
        local layerInterfaceFactoryInterface = (AllBinary.getLayerInterfaceFactoryInterface(factoryItem))
        if AllBinary.isLocked(AllBinary.getInstance(LockedUtil)) && AllBinary.isDemoLocked(layerInterfaceFactoryInterface)
            return true
        else
            return false
        end
end


function buildFromMotionInput(this::BuildingRTSFormInput, rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerManager::jOverloadType(:AllBinaryLayerManager), item::jOverloadType(:ABCustomItem), itemIndex)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, commonStrings.START, this, "buildFromMotionInput")
        if layerManager === nothing
            throw(jNewException("RuntimeException", ""))
        end
        local geographicMapCompositeInterface = (layerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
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
                        AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.buildOnPathGameNotificationEvent_pBuildingRTSFormInput)
                    end
                end
            else
                AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
                if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                    AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.spotTakenGameNotificationEvent_pBuildingRTSFormInput)
                end
            end
        else
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput)
            end
        end
        nothing
end


function attemptBuild(this::BuildingRTSFormInput, rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerManager::jOverloadType(:AllBinaryLayerManager), layerInterface::jOverloadType(:RTSLayer), itemIndex)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Layer: "), AllBinary.toString(AllBinary.getInstance(StringUtil), layerInterface))), this, "attemptBuild")
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(geographicMapCellPositionArea)
        if !AllBinary.isBuildAttemptValid(this, rtsPlayerLayerInterface, layerInterface)
            return false
        end
        local geographicMapCellType = nothing
        let
            local index::Int32 = AllBinary.size(occupyList) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local geographicMapCompositeInterface = (layerManager)
            local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
            geographicMapCellType = AllBinary.getCellTypeAt(geographicMapInterface, (AllBinary.get(occupyList, index)))
            local raceTrackGeographicMapCellTypeFactory = (AllBinary.getGeographicMapCellTypeFactory(geographicMapInterface))
            if AllBinary.isPath(raceTrackGeographicMapCellTypeFactory, geographicMapCellType)
                AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
                if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                    AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.roadCollisionGameNotificationEvent_pBuildingRTSFormInput)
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
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "Trying to Build: ")
        AllBinary.append(stringBuffer, AllBinary.getName(layerInterface))
        AllBinary.append(stringBuffer, " for: \$")
        AllBinary.appendint(stringBuffer, cost)
        AllBinary.append(stringBuffer, " with ")
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.getTotalMoney(capital)))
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
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.noMoneyGameNotificationEvent_pBuildingRTSFormInput)
            end
            return false
        end
end


function isBuildAttemptValid(this::BuildingRTSFormInput, rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerInterface::jOverloadType(:RTSLayer))
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(geographicMapCellPositionArea)
        if AllBinary.anyCellPositionWithDrop(this.dropCellPositionHistory_pBuildingRTSFormInput, occupyList)
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput)
            end
            return false
        end
        if this.isUnitProducer_pBuildingRTSFormInput && AllBinary.anyCellPositionWithDrop(this.dropCellPositionHistory_pBuildingRTSFormInput, AllBinary.getSurroundingGeographicMapCellPositionList(geographicMapCellPositionArea))
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput)
            end
            return false
        else
            if AllBinary.isSurroundingCellsOffMap(this, layerInterface)
                AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
                if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                    AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.mapEdgeGameNotificationEvent_pBuildingRTSFormInput)
                end
                return false
            end
        end
        return true
end


function add(this::BuildingRTSFormInput, rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerManager::jOverloadType(:AllBinaryLayerManager), layerInterface::jOverloadType(:RTSLayer))
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(geographicMapCellPositionArea)
        AllBinary.addAll(this.dropCellPositionHistory_pBuildingRTSFormInput, occupyList, layerInterface)
        local rtsPlayerGameInput = (AllBinary.getPlayerGameInput(rtsPlayerLayerInterface))
        AllBinary.setSelectedRTSLayer(rtsPlayerGameInput, layerInterface, AllBinary.getSelectedGeographicCellPosition(this))
        AllBinary.append(layerManager, layerInterface)
        AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(BuildingSound))
        if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
            AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.buildingGameNotificationEvent_pBuildingRTSFormInput)
        end
        nothing
end


function isSurroundingCellsOffMap(this::BuildingRTSFormInput, layerInterface::jOverloadType(:RTSLayer))
        local geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
        local occupyList = AllBinary.getOccupyingGeographicMapCellPositionList(geographicMapCellPositionArea)
        local surroundList = AllBinary.getSurroundingGeographicMapCellPositionList(geographicMapCellPositionArea)
        local occupySize::Int32 = AllBinary.size(occupyList)
        local surroundSize::Int32 = AllBinary.size(surroundList)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "occupySize: ")
        AllBinary.appendint(stringBuffer, occupySize)
        AllBinary.append(stringBuffer, " surroundSize: ")
        AllBinary.appendint(stringBuffer, surroundSize)
        AllBinary.append(stringBuffer, " surroundList: ")
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), surroundList))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "isSurroundingCellsOffMap")
        local isSurroundOffMap::Bool = false
        if occupySize == (1 % Int32) && surroundSize != (8 % Int32)
            isSurroundOffMap = true
        elseif occupySize == (4 % Int32) && surroundSize != (12 % Int32)
            isSurroundOffMap = true
        end
        if occupySize == (0 % Int32) || isSurroundOffMap
            return true
        else
            return false
        end
end

