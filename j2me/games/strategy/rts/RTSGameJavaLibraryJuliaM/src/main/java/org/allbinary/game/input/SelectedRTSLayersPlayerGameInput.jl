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
# package org.allbinary.game.input
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.game.layer.RTSGameStrings
# java-import org.allbinary.game.layer.RTSLayer
# java-import org.allbinary.game.layer.RTSLayerInfoPaintable
# java-import org.allbinary.game.layer.RTSPlayerLayerInterface
# java-import org.allbinary.game.layer.capital.Capital
# java-import org.allbinary.media.audio.DowngradeSound
# java-import org.allbinary.media.audio.UpgradeSound
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.java.bool.BooleanFactory
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.InputFeatureFactory
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.hud.event.GameNotificationEvent
# java-import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.util.visitor.Visitor
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.media.audio.ErrorSound
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface

# extends PlayerGameInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SelectedRTSLayersPlayerGameInput <: JObject
    inputProcessorArray::Any
    list_pSelectedRTSLayersPlayerGameInput::Any
    isSingleKeyProcessing::Bool
    selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput::Any
    preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput::Any
    paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput::Any
    rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput::Any
    selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput::Any
    upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput::Any
    noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput::Any
    downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput::Any
    SelectedRTSLayersPlayerGameInput() = new(nothing, nothing, false, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsSelectedRTSLayersPlayerGameInput(this::SelectedRTSLayersPlayerGameInput)
    this.inputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    
    this.isSingleKeyProcessing = AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_REPEAT_PRESS) || AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_PRESS)
    this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = AllBinary.newBasicArrayListD()
    this.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = AllBinary.newBasicArrayListD()
    this.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
    
    
    
    
    
    nothing
end


function initSelectedRTSLayersPlayerGameInput(this::SelectedRTSLayersPlayerGameInput, towerInfoPaintable::jOverloadType(:RTSLayerInfoPaintable), rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), list::jOverloadType(:BasicArrayList), playerInputId, selectRTSLayerVisitorFactoryInterface::jOverloadType(:SelectRTSLayerVisitorFactoryInterface))
        jInitBase(:PlayerGameInput, this, list, AllBinary.newBasicArrayListD(), playerInputId)
        initFieldsSelectedRTSLayersPlayerGameInput(this)
        AllBinary.initInputProcessors(this)
        this.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput = rtsPlayerLayerInterface
        this.list_pSelectedRTSLayersPlayerGameInput = list
        this.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput = AllBinary.create(selectRTSLayerVisitorFactoryInterface, this)
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        this.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).UPGRADE, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).NO_MONEY, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).DOWNGRADE, AllBinary.getAt(smallIntegerSingletonFactory, (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        nothing
end

function newSelectedRTSLayersPlayerGameInput(towerInfoPaintable::jOverloadType(:RTSLayerInfoPaintable), rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), list::jOverloadType(:BasicArrayList), playerInputId, selectRTSLayerVisitorFactoryInterface::jOverloadType(:SelectRTSLayerVisitorFactoryInterface))
    initializeJavaClass(SelectedRTSLayersPlayerGameInput)
    this = SelectedRTSLayersPlayerGameInput()
    initSelectedRTSLayersPlayerGameInput(this, towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface)
    this
end


function setAllBinaryGameLayerManager(this::SelectedRTSLayersPlayerGameInput, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
        AllBinary.setBasicColorP(this.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        nothing
end


function isSelected(this::SelectedRTSLayersPlayerGameInput, rtsLayer::jOverloadType(:RTSLayer))
        if AllBinary.contains(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput, rtsLayer)
            return true
        else
            return false
        end
end


function upgrade(this::SelectedRTSLayersPlayerGameInput)
        local anyChanged::Bool = false
        let
            local index::Int32 = AllBinary.size(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local rtsLayer = (AllBinary.get(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput, index))
            if AllBinary.isUpgradeable(rtsLayer)
                local capital = AllBinary.getCapital(this.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput)
                local upgradeCost::Int32 = AllBinary.getUpgradeCost(rtsLayer)
                if upgradeCost <= AllBinary.getTotalMoney(capital)
                    anyChanged = true
                    AllBinary.add(this.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput, AllBinary.getInstance(UpgradeSound))
                    AllBinary.upgrade(rtsLayer)
                    AllBinary.removeMoney(capital, upgradeCost)
                    if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(this.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput)
                        AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput)
                    end
                else
                    AllBinary.add(this.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput, AllBinary.getInstance(ErrorSound))
                    if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(this.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput)
                        AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput)
                    end
                end
            end
            finally
                index -= Int32(1)
            end
            end
        end
        if anyChanged
            local rtsPlayerGameInput = ((AllBinary.getPlayerGameInput(this.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput)))
            AllBinary.updatePaintable(rtsPlayerGameInput)
        end
        nothing
end


function downgrade(this::SelectedRTSLayersPlayerGameInput)
        local anyChanged::Bool = false
        let
            local index::Int32 = AllBinary.size(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            local rtsLayer = (AllBinary.get(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput, index))
            if AllBinary.isDowngradeable(rtsLayer)
                anyChanged = true
                AllBinary.add(this.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput, AllBinary.getInstance(DowngradeSound))
                local downgradeCost::Int32 = AllBinary.getDowngradeCost(rtsLayer)
                AllBinary.downgrade(rtsLayer)
                local capital = AllBinary.getCapital(this.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput)
                AllBinary.addMoney(capital, downgradeCost)
                if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(this.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput)
                    AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput)
                end
            end
            finally
            end
            end
        end
        if anyChanged
            local rtsPlayerGameInput = ((AllBinary.getPlayerGameInput(this.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput)))
            AllBinary.updatePaintable(rtsPlayerGameInput)
        end
        nothing
end


function initInputProcessors(this::SelectedRTSLayersPlayerGameInput)
        this.inputProcessorArray[staticGet_KEY_NUM1(Canvas) + 1] = AllBinary.newSelectedRTSLayersPlayerUpgradeGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_NUM3(Canvas) + 1] = AllBinary.newSelectedRTSLayersPlayerDowngradeGameInputProcessor(this)
        AllBinary.init(GameInputProcessorUtil, this.inputProcessorArray)
        nothing
end


function processInputKey(this::SelectedRTSLayersPlayerGameInput, key)
        if this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput !== nothing
            AllBinary.processEvent(this.inputProcessorArray[key + 1], AllBinary.getNullInstance(AllBinaryGameLayerManager), staticGet_NONE(GameKeyEvent))
        end
        nothing
end


function processInput(this::SelectedRTSLayersPlayerGameInput, layerManager::jOverloadType(:AllBinaryLayerManager))
        try
            local size::Int32 = AllBinary.size(this.list_pSelectedRTSLayersPlayerGameInput)
            local key::Int32 = (0 % Int32)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                local gameKeyEvent = (AllBinary.get(this.list_pSelectedRTSLayersPlayerGameInput, index))
                key = AllBinary.getKey(gameKeyEvent)
                AllBinary.processInputKey(this, key)
                finally
                    index += Int32(1)
                end
                end
            end
            if this.isSingleKeyProcessing
                AllBinary.clear(this)
            else
                AllBinary.update(this)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e)
        end
        nothing
end


function getSelectedBasicArrayList(this::SelectedRTSLayersPlayerGameInput)
        return this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
end


function addSelectedRTSLayer(this::SelectedRTSLayersPlayerGameInput, selectedLayer::jOverloadType(:RTSLayer))
        this.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        if selectedLayer === AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            AllBinary.deselectAll(this)
            AllBinary.clear(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput)
        else
            if !AllBinary.contains(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput, selectedLayer)
                AllBinary.add(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput, selectedLayer)
            end
        end
        this.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
        nothing
end


function setSelectedRTSLayer(this::SelectedRTSLayersPlayerGameInput, selectedLayer::jOverloadType(:CollidableDestroyableDamageableLayer))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "Selected Layer: ")
        if selectedLayer !== nothing
            AllBinary.append(stringBuffer, AllBinary.getName(selectedLayer))
        end
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "setSelectedRTSLayer")
        this.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        AllBinary.visit(this.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput, selectedLayer)
        AllBinary.deselectAll(this)
        if AllBinary.size(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput) > (0 % Int32)
            AllBinary.clear(AllBinary.getPreSelectedRTSLayersList(this))
            local tempList = AllBinary.getPreSelectedRTSLayersList(this)
            this.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
            this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = tempList
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Preselected: "), AllBinary.toString(this.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))), this, "setSelectedRTSLayer")
        end
        if selectedLayer !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            AllBinary.add(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput, selectedLayer)
        end
        this.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
        nothing
end


function getLastSelectedRtsLayer(this::SelectedRTSLayersPlayerGameInput)
        if AllBinary.isAnyRTSLayerSelected(this)
            return (AllBinary.get(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput, AllBinary.size(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput) - (1 % Int32)))
        else
            return AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
        end
end


function selectAllPreselected(this::SelectedRTSLayersPlayerGameInput)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "Select all Preselected: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selectAllPreselected")
        let
            local index::Int32 = AllBinary.size(this.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local rtsLayer = (AllBinary.get(this.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput, index))
            AllBinary.select(rtsLayer)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function deselectAllPreselected(this::SelectedRTSLayersPlayerGameInput)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "Deselect all Preselected: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "deselectAllPreselected")
        let
            local index::Int32 = AllBinary.size(this.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local rtsLayer = (AllBinary.get(this.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput, index))
            AllBinary.deselect(rtsLayer)
            finally
                index -= Int32(1)
            end
            end
        end
        AllBinary.clear(this.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput)
        nothing
end


function deselectAll(this::SelectedRTSLayersPlayerGameInput)
        let
            local index::Int32 = AllBinary.size(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local rtsLayer = (AllBinary.get(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput, index))
            AllBinary.deselect(rtsLayer)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function isAnyRTSLayerSelected(this::SelectedRTSLayersPlayerGameInput)
        if AllBinary.size(this.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput) == (0 % Int32)
            return false
        end
        return true
end


function getPaintSelectedRTSLayersList(this::SelectedRTSLayersPlayerGameInput)
        return this.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
end


function getPreSelectedRTSLayersList(this::SelectedRTSLayersPlayerGameInput)
        return this.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
end

