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

# extends PlayerGameInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SelectedRTSLayersPlayerGameInput <: JObject
    inputProcessorArray::Any
    list::Any
    isSingleKeyProcessing::Bool
    selectedRTSLayersList::Any
    preSelectedRTSLayersList::Any
    paintSelectedRTSLayersList::Any
    rtsPlayerLayerInterface::Any
    selectRTSLayerVisitorInterface::Any
    upgradeGameNotificationEvent::Any
    noMoneyGameNotificationEvent::Any
    downgradeGameNotificationEvent::Any
    SelectedRTSLayersPlayerGameInput() = new()
end


function initFieldsSelectedRTSLayersPlayerGameInput(this::SelectedRTSLayersPlayerGameInput)
    this.inputProcessorArray = nothing
    this.list = nothing
    this.isSingleKeyProcessing = false
    this.selectedRTSLayersList = nothing
    this.preSelectedRTSLayersList = nothing
    this.paintSelectedRTSLayersList = nothing
    this.rtsPlayerLayerInterface = nothing
    this.selectRTSLayerVisitorInterface = nothing
    this.upgradeGameNotificationEvent = nothing
    this.noMoneyGameNotificationEvent = nothing
    this.downgradeGameNotificationEvent = nothing
    this.inputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    
    this.isSingleKeyProcessing = AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_REPEAT_PRESS) || AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_PRESS)
    this.selectedRTSLayersList = newBasicArrayListD()
    this.preSelectedRTSLayersList = newBasicArrayListD()
    this.paintSelectedRTSLayersList = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
    
    
    
    
    
    nothing
end


function initSelectedRTSLayersPlayerGameInput(this::SelectedRTSLayersPlayerGameInput, towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface)
        initPlayerGameInput(this, list, newBasicArrayListD(), playerInputId)
        initFieldsSelectedRTSLayersPlayerGameInput(this)
        AllBinary.initInputProcessors(this)
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface
        this.list = list
        this.selectRTSLayerVisitorInterface = AllBinary.create(selectRTSLayerVisitorFactoryInterface, this)
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        this.upgradeGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).UPGRADE, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.noMoneyGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).NO_MONEY, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        this.downgradeGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).DOWNGRADE, AllBinary.getAt(smallIntegerSingletonFactory, Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        nothing
end

function newSelectedRTSLayersPlayerGameInput(towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface)
    this = SelectedRTSLayersPlayerGameInput()
    initSelectedRTSLayersPlayerGameInput(this, towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface)
    this
end


function setAllBinaryGameLayerManager(this::SelectedRTSLayersPlayerGameInput, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        AllBinary.setBasicColorP(this.upgradeGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.noMoneyGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        AllBinary.setBasicColorP(this.downgradeGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        nothing
end


function isSelected(this::SelectedRTSLayersPlayerGameInput, rtsLayer)
        if AllBinary.contains(this.selectedRTSLayersList, rtsLayer)
            return true
        else
            return false
        end
end


function upgrade(this::SelectedRTSLayersPlayerGameInput)
        local anyChanged::Bool = false
        let
            local index::Int32 = AllBinary.size(this.selectedRTSLayersList) - Int32(1)
            while index >= Int32(0)
            try
            local rtsLayer = (AllBinary.get(this.selectedRTSLayersList, index))
            if AllBinary.isUpgradeable(rtsLayer)
                local capital = AllBinary.getCapital(this.rtsPlayerLayerInterface)
                local upgradeCost::Int32 = AllBinary.getUpgradeCost(rtsLayer)
                if upgradeCost <= AllBinary.getTotalMoney(capital)
                    anyChanged = true
                    AllBinary.add(this.rtsPlayerLayerInterface, AllBinary.getInstance(UpgradeSound))
                    AllBinary.upgrade(rtsLayer)
                    AllBinary.removeMoney(capital, upgradeCost)
                    if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(this.rtsPlayerLayerInterface)
                        AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.upgradeGameNotificationEvent)
                    end
                else
                    AllBinary.add(this.rtsPlayerLayerInterface, AllBinary.getInstance(ErrorSound))
                    if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(this.rtsPlayerLayerInterface)
                        AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.noMoneyGameNotificationEvent)
                    end
                end
            end
            finally
                index -= Int32(1)
            end
            end
        end
        if anyChanged
            local rtsPlayerGameInput = ((AllBinary.getPlayerGameInput(this.rtsPlayerLayerInterface)))
            AllBinary.updatePaintable(rtsPlayerGameInput)
        end
        nothing
end


function downgrade(this::SelectedRTSLayersPlayerGameInput)
        local anyChanged::Bool = false
        let
            local index::Int32 = AllBinary.size(this.selectedRTSLayersList)
            while (index -= Int32(1)) >= Int32(0)
            try
            local rtsLayer = (AllBinary.get(this.selectedRTSLayersList, index))
            if AllBinary.isDowngradeable(rtsLayer)
                anyChanged = true
                AllBinary.add(this.rtsPlayerLayerInterface, AllBinary.getInstance(DowngradeSound))
                local downgradeCost::Int32 = AllBinary.getDowngradeCost(rtsLayer)
                AllBinary.downgrade(rtsLayer)
                local capital = AllBinary.getCapital(this.rtsPlayerLayerInterface)
                AllBinary.addMoney(capital, downgradeCost)
                if !AllBinary.implmentsArtificialIntelligenceCompositeInterface(this.rtsPlayerLayerInterface)
                    AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.downgradeGameNotificationEvent)
                end
            end
            finally
            end
            end
        end
        if anyChanged
            local rtsPlayerGameInput = ((AllBinary.getPlayerGameInput(this.rtsPlayerLayerInterface)))
            AllBinary.updatePaintable(rtsPlayerGameInput)
        end
        nothing
end


function initInputProcessors(this::SelectedRTSLayersPlayerGameInput)
        this.inputProcessorArray[staticGet_KEY_NUM1(Canvas) + 1] = newSelectedRTSLayersPlayerUpgradeGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_NUM3(Canvas) + 1] = newSelectedRTSLayersPlayerDowngradeGameInputProcessor(this)
        AllBinary.init(GameInputProcessorUtil, this.inputProcessorArray)
        nothing
end


function processInputKey(this::SelectedRTSLayersPlayerGameInput, key)
        if this.selectedRTSLayersList !== nothing
            AllBinary.processEvent(this.inputProcessorArray[key + 1], AllBinary.getNullInstance(AllBinaryGameLayerManager), staticGet_NONE(GameKeyEvent))
        end
        nothing
end


function processInput(this::SelectedRTSLayersPlayerGameInput, layerManager)
        try
            local size::Int32 = AllBinary.size(this.list)
            local key::Int32 = Int32(0)
            let
                local index::Int32 = Int32(0)
                while index < size
                try
                local gameKeyEvent = (AllBinary.get(this.list, index))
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
        return this.selectedRTSLayersList
end


function addSelectedRTSLayer(this::SelectedRTSLayersPlayerGameInput, selectedLayer)
        this.paintSelectedRTSLayersList = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        if selectedLayer === AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            AllBinary.deselectAll(this)
            AllBinary.clear(this.selectedRTSLayersList)
        else
            if !AllBinary.contains(this.selectedRTSLayersList, selectedLayer)
                AllBinary.add(this.selectedRTSLayersList, selectedLayer)
            end
        end
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList
        nothing
end


function setSelectedRTSLayer(this::SelectedRTSLayersPlayerGameInput, selectedLayer)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "Selected Layer: ")
        if selectedLayer !== nothing
            AllBinary.append(stringBuffer, AllBinary.getName(selectedLayer))
        end
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "setSelectedRTSLayer")
        this.paintSelectedRTSLayersList = AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        AllBinary.visit(this.selectRTSLayerVisitorInterface, selectedLayer)
        AllBinary.deselectAll(this)
        if AllBinary.size(this.selectedRTSLayersList) > Int32(0)
            AllBinary.clear(AllBinary.getPreSelectedRTSLayersList(this))
            local tempList = AllBinary.getPreSelectedRTSLayersList(this)
            this.preSelectedRTSLayersList = this.selectedRTSLayersList
            this.selectedRTSLayersList = tempList
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), "Preselected: "), AllBinary.toString(this.preSelectedRTSLayersList))), this, "setSelectedRTSLayer")
        end
        if selectedLayer !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            AllBinary.add(this.selectedRTSLayersList, selectedLayer)
        end
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList
        nothing
end


function getLastSelectedRtsLayer(this::SelectedRTSLayersPlayerGameInput)
        if AllBinary.isAnyRTSLayerSelected(this)
            return (AllBinary.get(this.selectedRTSLayersList, AllBinary.size(this.selectedRTSLayersList) - Int32(1)))
        else
            return AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
        end
end


function selectAllPreselected(this::SelectedRTSLayersPlayerGameInput)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "Select all Preselected: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.preSelectedRTSLayersList))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "selectAllPreselected")
        let
            local index::Int32 = AllBinary.size(this.preSelectedRTSLayersList) - Int32(1)
            while index >= Int32(0)
            try
            local rtsLayer = (AllBinary.get(this.preSelectedRTSLayersList, index))
            AllBinary.select(rtsLayer)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function deselectAllPreselected(this::SelectedRTSLayersPlayerGameInput)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "Deselect all Preselected: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.preSelectedRTSLayersList))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "deselectAllPreselected")
        let
            local index::Int32 = AllBinary.size(this.preSelectedRTSLayersList) - Int32(1)
            while index >= Int32(0)
            try
            local rtsLayer = (AllBinary.get(this.preSelectedRTSLayersList, index))
            AllBinary.deselect(rtsLayer)
            finally
                index -= Int32(1)
            end
            end
        end
        AllBinary.clear(this.preSelectedRTSLayersList)
        nothing
end


function deselectAll(this::SelectedRTSLayersPlayerGameInput)
        let
            local index::Int32 = AllBinary.size(this.selectedRTSLayersList) - Int32(1)
            while index >= Int32(0)
            try
            local rtsLayer = (AllBinary.get(this.selectedRTSLayersList, index))
            AllBinary.deselect(rtsLayer)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function isAnyRTSLayerSelected(this::SelectedRTSLayersPlayerGameInput)
        if AllBinary.size(this.selectedRTSLayersList) == Int32(0)
            return false
        end
        return true
end


function getPaintSelectedRTSLayersList(this::SelectedRTSLayersPlayerGameInput)
        return this.paintSelectedRTSLayersList
end


function getPreSelectedRTSLayersList(this::SelectedRTSLayersPlayerGameInput)
        return this.preSelectedRTSLayersList
end

