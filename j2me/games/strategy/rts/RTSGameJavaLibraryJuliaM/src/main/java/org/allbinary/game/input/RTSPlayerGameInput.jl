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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.input.form.RTSFormInput
# java-import org.allbinary.game.layer.RTSLayer
# java-import org.allbinary.game.layer.RTSLayerInfoPaintable
# java-import org.allbinary.game.layer.RTSPlayerLayerInterface
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.InputFeatureFactory
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.input.form.NullRTSFormInputFactory
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.game.layer.NullRTSLayer
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.event.DisplayChangeEvent
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.media.audio.SecondaryPlayerQueueFactory
# java-import org.allbinary.media.audio.SelectSound
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
# java-import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory
# java-import org.allbinary.string.CommonLabels

# extends PlayerGameInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSPlayerGameInput <: JObject
    inputProcessorArray::Any
    removeInputProcessorArray::Any
    inputList_pRTSPlayerGameInput::Any
    isSingleKeyProcessing_pRTSPlayerGameInput::Bool
    gameCanvas_pRTSPlayerGameInput::Any
    motionGestureInputList_pRTSPlayerGameInput::Any
    scrollPlayerGameInput_pRTSPlayerGameInput::Any
    selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput::Any
    towerInfoPaintable_pRTSPlayerGameInput::Any
    rtsPlayerLayerInterface_pRTSPlayerGameInput::Any
    layerPositionFinderInterface_pRTSPlayerGameInput::Any
    selectedRtsFormInput_pRTSPlayerGameInput::Any
    RTSPlayerGameInput() = new(nothing, nothing, nothing, false, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsRTSPlayerGameInput(this::RTSPlayerGameInput)
    this.inputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    this.removeInputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    
    this.isSingleKeyProcessing_pRTSPlayerGameInput = AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_REPEAT_PRESS) || AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(InputFeatureFactory).SINGLE_KEY_PRESS)
    
    this.motionGestureInputList_pRTSPlayerGameInput = AllBinary.newBasicArrayListD()
    
    
    
    
    
    this.selectedRtsFormInput_pRTSPlayerGameInput = AllBinary.getInstance(NullRTSFormInputFactory)
    nothing
end


function initRTSPlayerGameInput(this::RTSPlayerGameInput, gameCanvas::jOverloadType(:AllBinaryGameCanvas), inputList::jOverloadType(:BasicArrayList), playerInputId, towerInfoPaintable::jOverloadType(:RTSLayerInfoPaintable), rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerPositionFinderInterface::jOverloadType(:LayerPositionFinderInterface), selectRTSLayerVisitorFactoryInterface::jOverloadType(:SelectRTSLayerVisitorFactoryInterface))
        jInitBase(:PlayerGameInput, this, inputList, AllBinary.newBasicArrayListD(), playerInputId)
        initFieldsRTSPlayerGameInput(this)
        AllBinary.initInputProcessors(this)
        this.gameCanvas_pRTSPlayerGameInput = gameCanvas
        this.inputList_pRTSPlayerGameInput = inputList
        this.towerInfoPaintable_pRTSPlayerGameInput = towerInfoPaintable
        this.rtsPlayerLayerInterface_pRTSPlayerGameInput = rtsPlayerLayerInterface
        this.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput = AllBinary.newSelectedRTSLayersPlayerGameInput(AllBinary.getRTSLayerInfoPaintable(this), AllBinary.getRtsPlayerLayerInterface(this), this.inputList_pRTSPlayerGameInput, playerInputId, selectRTSLayerVisitorFactoryInterface)
        if this.rtsPlayerLayerInterface_pRTSPlayerGameInput !== staticGet_NULL_RTS_LAYER(NullRTSLayer)
            AllBinary.setSelectedRtsFormInput(this, AllBinary.getRTSFormInput(this.rtsPlayerLayerInterface_pRTSPlayerGameInput))
        end
        local geographicMapCompositeInterface = (AllBinary.getLayerManager(this.gameCanvas_pRTSPlayerGameInput))
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
        this.scrollPlayerGameInput_pRTSPlayerGameInput = AllBinary.newScrollMapPlayerGameInput(geographicMapInterface, this.inputList_pRTSPlayerGameInput, playerInputId)
        this.layerPositionFinderInterface_pRTSPlayerGameInput = layerPositionFinderInterface
        nothing
end

function newRTSPlayerGameInput(gameCanvas::jOverloadType(:AllBinaryGameCanvas), inputList::jOverloadType(:BasicArrayList), playerInputId, towerInfoPaintable::jOverloadType(:RTSLayerInfoPaintable), rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerPositionFinderInterface::jOverloadType(:LayerPositionFinderInterface), selectRTSLayerVisitorFactoryInterface::jOverloadType(:SelectRTSLayerVisitorFactoryInterface))
    initializeJavaClass(RTSPlayerGameInput)
    this = RTSPlayerGameInput()
    initRTSPlayerGameInput(this, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
    this
end


function setAllBinaryGameLayerManager(this::RTSPlayerGameInput, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        AllBinary.setAllBinaryGameLayerManager(this.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput, allBinaryGameLayerManager)
        if this.selectedRtsFormInput_pRTSPlayerGameInput !== AllBinary.getInstance(NullRTSFormInputFactory)
            AllBinary.setAllBinaryGameLayerManager(this.selectedRtsFormInput_pRTSPlayerGameInput, allBinaryGameLayerManager)
        end
        nothing
end


function onDisplayChangeEvent(this::RTSPlayerGameInput, displayChangeEvent::jOverloadType(:DisplayChangeEvent))
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, "onDisplayChangeEvent")
            AllBinary.update(AllBinary.getRTSLayerInfoPaintable(this))
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "onDisplayChangeEvent", e)
        end
        nothing
end


function left(this::RTSPlayerGameInput)
        AllBinary.processInputKey(AllBinary.getCurrentScrollSelectionForm(this.rtsPlayerLayerInterface_pRTSPlayerGameInput), staticGet_LEFT(Canvas))
        nothing
end


function right(this::RTSPlayerGameInput)
        AllBinary.processInputKey(AllBinary.getCurrentScrollSelectionForm(this.rtsPlayerLayerInterface_pRTSPlayerGameInput), staticGet_RIGHT(Canvas))
        nothing
end


function initInputProcessors(this::RTSPlayerGameInput)
        this.inputProcessorArray[staticGet_LEFT(Canvas) + 1] = AllBinary.newRTSPlayerLeftGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_NUM0(Canvas) + 1] = this.inputProcessorArray[staticGet_LEFT(Canvas) + 1]
        this.inputProcessorArray[staticGet_RIGHT(Canvas) + 1] = AllBinary.newRTSPlayerRightGameInputProcessor(this)
        this.inputProcessorArray[staticGet_KEY_POUND(Canvas) + 1] = this.inputProcessorArray[staticGet_RIGHT(Canvas) + 1]
        this.removeInputProcessorArray[staticGet_KEY_NUM1(Canvas) + 1] = AllBinary.newRTSPlayerFireGameInputProcessor(this)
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


function processInput(this::RTSPlayerGameInput, layerManager::jOverloadType(:AllBinaryLayerManager))
        try
            AllBinary.processMotionInput(this, layerManager)
            local size::Int32 = AllBinary.size(this.inputList_pRTSPlayerGameInput)
            local key::Int32 = (0 % Int32)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                local gameKeyEvent = (AllBinary.get(this.inputList_pRTSPlayerGameInput, index))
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


function processMotionInput(this::RTSPlayerGameInput, layerManager::jOverloadType(:AllBinaryLayerManager))
        nothing
        nothing
end


function select(this::RTSPlayerGameInput, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        local point = AllBinary.getCurrentPoint(motionGestureEvent)
        local geographicMapCompositeInterface = (AllBinary.getLayerManager(this.gameCanvas_pRTSPlayerGameInput))
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local x::Int32 = jAdd(AllBinary.getX(point), AllBinary.getXP(allBinaryTiledLayer))
        local y::Int32 = jAdd(AllBinary.getY(point), AllBinary.getYP(allBinaryTiledLayer))
        local geographicMapCellPosition = AllBinary.getCellPositionAtXYNoThrow(geographicMapInterface, x, y)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
            local layer = AllBinary.getLayerInterface(this.layerPositionFinderInterface_pRTSPlayerGameInput, geographicMapCellPosition)
            if layer === staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
                layer = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            else
                geographicMapCellPosition = AllBinary.getCellPositionAtXY(geographicMapInterface, AllBinary.getXP(layer), AllBinary.getYP(layer))
            end
            local foundRTSLayer = (layer)
            AllBinary.setSelectedRTSLayer(this, foundRTSLayer, geographicMapCellPosition)
        else
            local commonLabels = AllBinary.getInstance(CommonLabels)
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Off Of Map -"), commonLabels.WIDTH_LABEL), jNarrow(Int32, AllBinary.getWidth(allBinaryTiledLayer))), commonLabels.HEIGHT_LABEL), jNarrow(Int32, AllBinary.getHeight(allBinaryTiledLayer)))), this, "select")
        end
        nothing
end


function setSelectedRTSLayer(this::RTSPlayerGameInput, rtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer), geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        AllBinary.setSelectedRTSLayer(AllBinary.getSelectedBuildingPlayerGameInput(this), rtsLayer)
        nothing
end


function paint(this::RTSPlayerGameInput, graphics::jOverloadType(:Graphics))
        local geographicMapCellPosition = AllBinary.getSelectedGeographicCellPosition(AllBinary.getSelectedRtsFormInput(this))
        local geographicMapCompositeInterface = (AllBinary.getLayerManager(this.gameCanvas_pRTSPlayerGameInput))
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        AllBinary.setColor(graphics, AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).GREEN))
        local list = AllBinary.getPaintSelectedRTSLayersList(AllBinary.getSelectedBuildingPlayerGameInput(this))
        local width::Int32 = (0 % Int32)
        local height::Int32 = (0 % Int32)
        if AllBinary.size(list) > (0 % Int32)
            let
                local index::Int32 = AllBinary.size(list) - (1 % Int32)
                while index >= (0 % Int32)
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
        return this.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput
end


function getSelectedRtsFormInput(this::RTSPlayerGameInput)
        return this.selectedRtsFormInput_pRTSPlayerGameInput
end


function setSelectedRtsFormInput(this::RTSPlayerGameInput, selectedRtsFormInput::jOverloadType(:RTSFormInput))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "RTSFormInput: "), AllBinary.toString(AllBinary.getInstance(StringUtil), selectedRtsFormInput))), this, "setSelectedRtsFormInput")
        this.selectedRtsFormInput_pRTSPlayerGameInput = selectedRtsFormInput
        nothing
end


function getRtsPlayerLayerInterface(this::RTSPlayerGameInput)
        return this.rtsPlayerLayerInterface_pRTSPlayerGameInput
end


function getRTSLayerInfoPaintable(this::RTSPlayerGameInput)
        return this.towerInfoPaintable_pRTSPlayerGameInput
end


function getMotionGestureInputList(this::RTSPlayerGameInput)
        return this.motionGestureInputList_pRTSPlayerGameInput
end


function getGameCanvas(this::RTSPlayerGameInput)
        return this.gameCanvas_pRTSPlayerGameInput
end


function isIsSingleKeyProcessing(this::RTSPlayerGameInput)
        return this.isSingleKeyProcessing_pRTSPlayerGameInput
end


function getScrollPlayerGameInput(this::RTSPlayerGameInput)
        return this.scrollPlayerGameInput_pRTSPlayerGameInput
end

