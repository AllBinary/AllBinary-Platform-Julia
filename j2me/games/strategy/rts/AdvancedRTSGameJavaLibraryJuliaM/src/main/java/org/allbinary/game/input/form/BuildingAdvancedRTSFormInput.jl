#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
=#
# Generated Code Do Not Modify
# package org.allbinary.game.input.form

# extends BuildingRTSFormInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BuildingAdvancedRTSFormInput <: JObject
    atLeastOneHouseGameNotificationEvent::Any
    BUILD_BUILDING_RTS_LAYER_EVENT::Any
    BuildingAdvancedRTSFormInput() = new()
end


function initFieldsBuildingAdvancedRTSFormInput(this::BuildingAdvancedRTSFormInput)
    this.atLeastOneHouseGameNotificationEvent = nothing
    this.BUILD_BUILDING_RTS_LAYER_EVENT = nothing
    
    this.BUILD_BUILDING_RTS_LAYER_EVENT = newRTSLayerEvent(staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer))
    nothing
end


function initBuildingAdvancedRTSFormInput(this::BuildingAdvancedRTSFormInput, groupInterface, isUnitProducer)
        initBuildingRTSFormInput(this, groupInterface, isUnitProducer)
        initFieldsBuildingAdvancedRTSFormInput(this)
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        this.atLeastOneHouseGameNotificationEvent = newGameNotificationEvent(this, "Build At Least One House First", AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(2)), basicColorFactory.WHITE, AllBinary.getInstance(BooleanFactory).FALSE)
        nothing
end

function newBuildingAdvancedRTSFormInput(groupInterface, isUnitProducer)
    this = BuildingAdvancedRTSFormInput()
    initBuildingAdvancedRTSFormInput(this, groupInterface, isUnitProducer)
    this
end


function setAllBinaryGameLayerManager(this::BuildingAdvancedRTSFormInput, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        AllBinary.setBasicColorP(this.atLeastOneHouseGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        nothing
end


function isPositionBlocked(this::BuildingAdvancedRTSFormInput)
        if AllBinary.isCellPositionWithDrop(AllBinary.getInstance(DropCellPositionHistory), AllBinary.getSelectedGeographicCellPosition(this)) || AllBinary.isCellPositionWithDrop(AllBinary.getInstance(WaypointCellPositionHistory), AllBinary.getSelectedGeographicCellPosition(this))
            return true
        else
            return false
        end
end


function isBuildAttemptValid(this::BuildingAdvancedRTSFormInput, rtsPlayerLayerInterface, layerInterface)
        local advancedRTSPlayerLayerInterface = (rtsPlayerLayerInterface)
        local advancedPlayerOwnedRTSLayers = AllBinary.getAdvancedPlayerOwnedRTSLayers(advancedRTSPlayerLayerInterface)
        local totalHouses::Int32 = AllBinary.size(AllBinary.getHouseList(advancedPlayerOwnedRTSLayers))
        if totalHouses < Int32(1) && AllBinary.indexOf(AllBinary.getName(layerInterface), " House") < Int32(0)
            AllBinary.add(rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
            if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(rtsPlayerLayerInterface)
                AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.atLeastOneHouseGameNotificationEvent)
            end
            return false
        end
        return AllBinary.isBuildAttemptValid(this, rtsPlayerLayerInterface, layerInterface)
end


function add(this::BuildingAdvancedRTSFormInput, rtsPlayerLayerInterface, layerManager, layerInterface)
        AllBinary.setRtsLayer(this.BUILD_BUILDING_RTS_LAYER_EVENT, layerInterface)
        AllBinary.fireEvent(AllBinary.getInstance(BuildingEventHandler), this.BUILD_BUILDING_RTS_LAYER_EVENT)
        if AllBinary.isLocalPlayer(((rtsPlayerLayerInterface)))
            AllBinary.fireEvent(AllBinary.getInstance(LocalPlayerBuildingEventHandler), this.BUILD_BUILDING_RTS_LAYER_EVENT)
        end
        AllBinary.add(this, rtsPlayerLayerInterface, layerManager, layerInterface)
        nothing
end

