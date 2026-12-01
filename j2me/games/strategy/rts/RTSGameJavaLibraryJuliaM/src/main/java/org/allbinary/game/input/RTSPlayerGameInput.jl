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
mutable struct RTSPlayerGameInput <: JObject
    inputProcessorArray::Any
    removeInputProcessorArray::Any
    inputList::Any
    isSingleKeyProcessing::Bool
    gameCanvas::Any
    motionGestureInputList::Any
    scrollPlayerGameInput::Any
    selectedRTSLayerPlayerGameInput::Any
    towerInfoPaintable::Any
    rtsPlayerLayerInterface::Any
    layerPositionFinderInterface::Any
    selectedRtsFormInput::Any
    RTSPlayerGameInput() = new()
end


function initFieldsRTSPlayerGameInput(this::RTSPlayerGameInput)
    this.inputProcessorArray = nothing
    this.removeInputProcessorArray = nothing
    this.inputList = nothing
    this.isSingleKeyProcessing = false
    this.gameCanvas = nothing
    this.motionGestureInputList = nothing
    this.scrollPlayerGameInput = nothing
    this.selectedRTSLayerPlayerGameInput = nothing
    this.towerInfoPaintable = nothing
    this.rtsPlayerLayerInterface = nothing
    this.layerPositionFinderInterface = nothing
    this.selectedRtsFormInput = nothing
    this.inputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    this.removeInputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    
    this.isSingleKeyProcessing = AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_REPEAT_PRESS) || AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_PRESS)
    
    this.motionGestureInputList = newBasicArrayListD()
    
    
    
    
    
    this.selectedRtsFormInput = AllBinary.getInstance(NullRTSFormInputFactory)
    nothing
end


function initRTSPlayerGameInput(this::RTSPlayerGameInput, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
        initPlayerGameInput(this, inputList, newBasicArrayListD(), playerInputId)
        initFieldsRTSPlayerGameInput(this)
        AllBinary.initInputProcessors(this)
        this.gameCanvas = gameCanvas
        this.inputList = inputList
        this.towerInfoPaintable = towerInfoPaintable
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface
        this.selectedRTSLayerPlayerGameInput = newSelectedRTSLayersPlayerGameInput(AllBinary.getRTSLayerInfoPaintable(this), AllBinary.getRtsPlayerLayerInterface(this), this.inputList, playerInputId, selectRTSLayerVisitorFactoryInterface)
        if this.rtsPlayerLayerInterface !== staticGet_NULL_RTS_LAYER(NullRTSLayer)
            AllBinary.setSelectedRtsFormInput(this, AllBinary.getRTSFormInput(this.rtsPlayerLayerInterface))
        end
        local geographicMapCompositeInterface = (AllBinary.getLayerManager(this.gameCanvas))
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        this.scrollPlayerGameInput = newScrollMapPlayerGameInput(geographicMapInterface, this.inputList, playerInputId)
        this.layerPositionFinderInterface = layerPositionFinderInterface
        nothing
end

function newRTSPlayerGameInput(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
    this = RTSPlayerGameInput()
    initRTSPlayerGameInput(this, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
    this
end


function setAllBinaryGameLayerManager(this::RTSPlayerGameInput, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this.selectedRTSLayerPlayerGameInput, allBinaryGameLayerManager)
        if this.selectedRtsFormInput !== AllBinary.getInstance(NullRTSFormInputFactory)
            AllBinary.setAllBinaryGameLayerManager(this.selectedRtsFormInput, allBinaryGameLayerManager)
        end
        nothing
end


function onDisplayChangeEvent(this::RTSPlayerGameInput, displayChangeEvent)
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, "onDisplayChangeEvent")
            AllBinary.update(AllBinary.getRTSLayerInfoPaintable(this))
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "onDisplayChangeEvent", e)
        end
        nothing
end


function left(this::RTSPlayerGameInput)
        AllBinary.processInputKey(AllBinary.getCurrentScrollSelectionForm(this.rtsPlayerLayerInterface), staticGet_LEFT(Canvas))
        nothing
end


function right(this::RTSPlayerGameInput)
        AllBinary.processInputKey(AllBinary.getCurrentScrollSelectionForm(this.rtsPlayerLayerInterface), staticGet_RIGHT(Canvas))
        nothing
end


function initInputProcessors(this::RTSPlayerGameInput)
        this.inputProcessorArray[staticGet_LEFT(Canvas) + 1] = newRTSPlayerLeftGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_NUM0(Canvas) + 1] = this.inputProcessorArray[staticGet_LEFT(Canvas) + 1]
        this.inputProcessorArray[staticGet_RIGHT(Canvas) + 1] = newRTSPlayerRightGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_POUND(Canvas) + 1] = this.inputProcessorArray[staticGet_RIGHT(Canvas) + 1]
        this.removeInputProcessorArray[staticGet_KEY_NUM1(Canvas) + 1] = newRTSPlayerFireGameInputProcessor(this)
        this.removeInputProcessorArray[staticGet_KEY_NUM3(Canvas) + 1] = this.removeInputProcessorArray[staticGet_KEY_NUM1(Canvas) + 1]
        this.removeInputProcessorArray[staticGet_KEY_NUM3(Canvas) + 1] = this.removeInputProcessorArray[staticGet_KEY_NUM1(Canvas) + 1]
        this.removeInputProcessorArray[staticGet_LEFT(Canvas) + 1] = this.removeInputProcessorArray[staticGet_KEY_NUM1(Canvas) + 1]
        this.removeInputProcessorArray[staticGet_RIGHT(Canvas) + 1] = this.removeInputProcessorArray[staticGet_KEY_NUM1(Canvas) + 1]
        this.removeInputProcessorArray[staticGet_KEY_NUM0(Canvas) + 1] = this.removeInputProcessorArray[staticGet_KEY_NUM1(Canvas) + 1]
        this.removeInputProcessorArray[staticGet_KEY_POUND(Canvas) + 1] = this.removeInputProcessorArray[staticGet_KEY_NUM1(Canvas) + 1]
        AllBinary.init(GameInputProcessorUtil, this.inputProcessorArray)
        AllBinary.init(GameInputProcessorUtil, this.removeInputProcessorArray)
        nothing
end


function processInput(this::RTSPlayerGameInput, layerManager)
        try
            AllBinary.processMotionInput(this, layerManager)
            local size::Int32 = AllBinary.size(this.inputList)
            local key::Int32 = Int32(0)
            let
                local index::Int32 = Int32(0)
                while index < size
                try
                local gameKeyEvent = (AllBinary.get(this.inputList, index))
                key = AllBinary.getKey(gameKeyEvent)
                AllBinary.processInputKey(AllBinary.getScrollPlayerGameInput(this), key)
                AllBinary.processInputKey(AllBinary.getSelectedBuildingPlayerGameInput(this), key)
                AllBinary.processEvent(this.inputProcessorArray[key + 1], layerManager, gameKeyEvent)
                AllBinary.processEvent(this.removeInputProcessorArray[key + 1], layerManager, gameKeyEvent)
                finally
                    index += Int32(1)
                end
                end
            end
            if AllBinary.isIsSingleKeyProcessing(this)
                AllBinary.clear(this)
            else
                AllBinary.update(this)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e)
        end
        nothing
end


function processMotionInput(this::RTSPlayerGameInput, layerManager)
        nothing
        nothing
end


function select(this::RTSPlayerGameInput, motionGestureEvent)
        local point = AllBinary.getCurrentPoint(motionGestureEvent)
        local geographicMapCompositeInterface = (AllBinary.getLayerManager(this.gameCanvas))
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local x::Int32 = AllBinary.getX(point) + AllBinary.getXP(allBinaryTiledLayer)
        local y::Int32 = AllBinary.getY(point) + AllBinary.getYP(allBinaryTiledLayer)
        local geographicMapCellPosition = AllBinary.getCellPositionAtXYNoThrow(geographicMapInterface, x, y)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
            local layer = AllBinary.getLayerInterface(this.layerPositionFinderInterface, geographicMapCellPosition)
            if layer === staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
                layer = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            else
                geographicMapCellPosition = AllBinary.getCellPositionAtXY(geographicMapInterface, AllBinary.getXP(layer), AllBinary.getYP(layer))
            end
            local foundRTSLayer = (layer)
            AllBinary.setSelectedRTSLayer(this, foundRTSLayer, geographicMapCellPosition)
        else
            local commonLabels = AllBinary.getInstance(CommonLabels)
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(newStringMaker(), "Off Of Map -"), commonLabels.WIDTH_LABEL), ((AllBinary.getWidth(allBinaryTiledLayer)) % Int32)), commonLabels.HEIGHT_LABEL), ((AllBinary.getHeight(allBinaryTiledLayer)) % Int32))), this, "select")
        end
        nothing
end


function setSelectedRTSLayer(this::RTSPlayerGameInput, rtsLayer, geographicMapCellPosition)
        AllBinary.setSelectedRTSLayer(AllBinary.getSelectedBuildingPlayerGameInput(this), rtsLayer)
        nothing
end


function paint(this::RTSPlayerGameInput, graphics)
        local geographicMapCellPosition = AllBinary.getSelectedGeographicCellPosition(AllBinary.getSelectedRtsFormInput(this))
        local geographicMapCompositeInterface = (AllBinary.getLayerManager(this.gameCanvas))
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        AllBinary.setColor(graphics, AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).GREEN))
        local list = AllBinary.getPaintSelectedRTSLayersList(AllBinary.getSelectedBuildingPlayerGameInput(this))
        local width::Int32 = Int32(0)
        local height::Int32 = Int32(0)
        if AllBinary.size(list) > Int32(0)
            let
                local index::Int32 = AllBinary.size(list) - Int32(1)
                while index >= Int32(0)
                try
                local rtsLayer = (AllBinary.get(list, index))
                width = AllBinary.getWidth(rtsLayer)
                height = AllBinary.getHeight(rtsLayer)
                AllBinary.drawRect(graphics, AllBinary.getXP(rtsLayer) - AllBinary.getXP(allBinaryTiledLayer), AllBinary.getYP(rtsLayer) - AllBinary.getYP(allBinaryTiledLayer), width, height)
                finally
                    index -= Int32(1)
                end
                end
            end
        elseif geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local point = AllBinary.getPoint(geographicMapCellPosition)
            width = AllBinary.getCellWidth(allBinaryTiledLayer)
            height = AllBinary.getCellHeight(allBinaryTiledLayer)
            AllBinary.drawRect(graphics, AllBinary.getX(point) - AllBinary.getXP(allBinaryTiledLayer), AllBinary.getY(point) - AllBinary.getYP(allBinaryTiledLayer), width, height)
        end
        nothing
end


function updatePaintable(this::RTSPlayerGameInput)
        nothing
        nothing
end


function getSelectedBuildingPlayerGameInput(this::RTSPlayerGameInput)
        return this.selectedRTSLayerPlayerGameInput
end


function getSelectedRtsFormInput(this::RTSPlayerGameInput)
        return this.selectedRtsFormInput
end


function setSelectedRtsFormInput(this::RTSPlayerGameInput, selectedRtsFormInput)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), "RTSFormInput: "), AllBinary.toString(AllBinary.getInstance(StringUtil), selectedRtsFormInput))), this, "setSelectedRtsFormInput")
        this.selectedRtsFormInput = selectedRtsFormInput
        nothing
end


function getRtsPlayerLayerInterface(this::RTSPlayerGameInput)
        return this.rtsPlayerLayerInterface
end


function getRTSLayerInfoPaintable(this::RTSPlayerGameInput)
        return this.towerInfoPaintable
end


function getMotionGestureInputList(this::RTSPlayerGameInput)
        return this.motionGestureInputList
end


function getGameCanvas(this::RTSPlayerGameInput)
        return this.gameCanvas
end


function isIsSingleKeyProcessing(this::RTSPlayerGameInput)
        return this.isSingleKeyProcessing
end


function getScrollPlayerGameInput(this::RTSPlayerGameInput)
        return this.scrollPlayerGameInput
end

