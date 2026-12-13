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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.input.form.RTSFormInput
# java-import org.allbinary.game.layer.MultiSelectPaintable
# java-import org.allbinary.game.layer.RTSGameStrings
# java-import org.allbinary.game.layer.RTSLayer
# java-import org.allbinary.game.layer.RTSLayerInfoPaintable
# java-import org.allbinary.game.layer.RTSPlayerLayerInterface
# java-import org.allbinary.game.state.GameStateFactory
# java-import org.allbinary.input.motion.button.EndLevelNoBuildingSelectedTouchButtonsBuilder
# java-import org.allbinary.input.motion.button.EndLevelTouchButtonsBuilder
# java-import org.allbinary.input.motion.button.NoBuildingSelectedTouchButtonsBuilder
# java-import org.allbinary.input.motion.button.RTSTouchButtonsBuilder
# java-import org.allbinary.media.audio.SelectBuildingSound
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.java.bool.BooleanFactory
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.hud.event.GameNotificationEvent
# java-import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.form.ScrollSelectionForm
# java-import org.allbinary.graphics.form.item.ABCustomItem
# java-import org.allbinary.graphics.paint.NullInitUpdatePaintable
# java-import org.allbinary.input.motion.button.TouchButtonsBuilderFactory
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
# java-import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.math.RectangleCollisionUtil
# java-import org.allbinary.media.audio.ErrorSound
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
# java-import org.allbinary.view.ViewPositionBase
# java-interfaces HumanRTSPlayerGameInput BaseMotionGestureEventListener

# extends RTSPlayerGameInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HumanRTSPlayerGameInput <: JObject
    isDragging_pHumanRTSPlayerGameInput::Bool
    gameStateFactory::Any
    rectangleCollisionUtil_pHumanRTSPlayerGameInput::Any
    touchMotionGestureFactory_pHumanRTSPlayerGameInput::Any
    PRESSED_pHumanRTSPlayerGameInput::Any
    RELEASED_pHumanRTSPlayerGameInput::Any
    touchButtonsBuilderFactory_pHumanRTSPlayerGameInput::Any
    notYoursGameNotificationEvent_pHumanRTSPlayerGameInput::Any
    selectedRtsLayer_pHumanRTSPlayerGameInput::Any
    startPoint_pHumanRTSPlayerGameInput::Any
    endPoint_pHumanRTSPlayerGameInput::Any
    POSSIBLE::Any
    AT::Any
    METHOD::Any
    ADDING::Any
    SPACE::Any
    multiSelectPaintable_pHumanRTSPlayerGameInput::Any
    HumanRTSPlayerGameInput() = new(false, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsHumanRTSPlayerGameInput(this::HumanRTSPlayerGameInput)
    this.isDragging_pHumanRTSPlayerGameInput = false
    this.gameStateFactory = AllBinary.getInstance(GameStateFactory)
    this.rectangleCollisionUtil_pHumanRTSPlayerGameInput = AllBinary.getInstance(RectangleCollisionUtil)
    this.touchMotionGestureFactory_pHumanRTSPlayerGameInput = AllBinary.getInstance(TouchMotionGestureFactory)
    this.PRESSED_pHumanRTSPlayerGameInput = this.touchMotionGestureFactory_pHumanRTSPlayerGameInput.PRESSED
    this.RELEASED_pHumanRTSPlayerGameInput = this.touchMotionGestureFactory_pHumanRTSPlayerGameInput.RELEASED
    
    
    this.selectedRtsLayer_pHumanRTSPlayerGameInput = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
    this.startPoint_pHumanRTSPlayerGameInput = AllBinary.getInstance(PointFactory).ZERO_ZERO
    this.endPoint_pHumanRTSPlayerGameInput = AllBinary.getInstance(PointFactory).ZERO_ZERO
    this.POSSIBLE = "Possible: "
    this.AT = "At: "
    this.METHOD = "makeSelection"
    this.ADDING = "Adding: "
    this.SPACE = AllBinary.getInstance(CommonSeps).SPACE
    this.multiSelectPaintable_pHumanRTSPlayerGameInput = AllBinary.newMultiSelectPaintable()
    nothing
end


function initHumanRTSPlayerGameInput(this::HumanRTSPlayerGameInput, gameCanvas::jOverloadType(:AllBinaryGameCanvas), inputList::jOverloadType(:BasicArrayList), playerInputId, towerInfoPaintable::jOverloadType(:RTSLayerInfoPaintable), rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerPositionFinderInterface::jOverloadType(:LayerPositionFinderInterface), selectRTSLayerVisitorFactoryInterface::jOverloadType(:SelectRTSLayerVisitorFactoryInterface), touchButtonsBuilderFactory::jOverloadType(:TouchButtonsBuilderFactory))
        jInitBase(:RTSPlayerGameInput, this, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
        initFieldsHumanRTSPlayerGameInput(this)
        this.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput = touchButtonsBuilderFactory
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        this.notYoursGameNotificationEvent_pHumanRTSPlayerGameInput = AllBinary.newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).NOT_YOURS, AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (2 % Int32)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        AllBinary.addListenerInterface(AllBinary.getInstance(BasicMotionGesturesHandler), this)
        nothing
end

function newHumanRTSPlayerGameInput(gameCanvas::jOverloadType(:AllBinaryGameCanvas), inputList::jOverloadType(:BasicArrayList), playerInputId, towerInfoPaintable::jOverloadType(:RTSLayerInfoPaintable), rtsPlayerLayerInterface::jOverloadType(:RTSPlayerLayerInterface), layerPositionFinderInterface::jOverloadType(:LayerPositionFinderInterface), selectRTSLayerVisitorFactoryInterface::jOverloadType(:SelectRTSLayerVisitorFactoryInterface), touchButtonsBuilderFactory::jOverloadType(:TouchButtonsBuilderFactory))
    initializeJavaClass(HumanRTSPlayerGameInput)
    this = HumanRTSPlayerGameInput()
    initHumanRTSPlayerGameInput(this, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory)
    this
end


function setAllBinaryGameLayerManager(this::HumanRTSPlayerGameInput, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager))
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
        AllBinary.setBasicColorP(this.notYoursGameNotificationEvent_pHumanRTSPlayerGameInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
        nothing
end


function processDraggingMotionInput(this::HumanRTSPlayerGameInput, layerManager::jOverloadType(:AllBinaryLayerManager))
        local motionGestureEvent = (AllBinary.get(AllBinary.getMotionGestureInputList(this), AllBinary.size(AllBinary.getMotionGestureInputList(this)) - (1 % Int32)))
        local motionGestureInput = AllBinary.getMotionGesture(motionGestureEvent)
        local rtsFormInput = AllBinary.getSelectedRtsFormInput(this)
        if motionGestureInput === this.PRESSED_pHumanRTSPlayerGameInput
            point = AllBinary.getCurrentPoint(motionGestureEvent)
            if AllBinary.isInForm(AllBinary.getCurrentScrollSelectionForm(AllBinary.getRtsPlayerLayerInterface(this)), point)
                this.isDragging_pHumanRTSPlayerGameInput = AllBinary.processSticky(rtsFormInput, AllBinary.getSelectedRtsLayer(this), AllBinary.getRtsPlayerLayerInterface(this), layerManager, point)
            end
        elseif motionGestureInput === this.RELEASED_pHumanRTSPlayerGameInput
            local point = AllBinary.getCurrentPoint(motionGestureEvent)
            if AllBinary.isInForm(AllBinary.getCurrentScrollSelectionForm(AllBinary.getRtsPlayerLayerInterface(this)), point)
                AllBinary.processAtPoint(rtsFormInput, AllBinary.getSelectedRtsLayer(this), AllBinary.getRtsPlayerLayerInterface(this), layerManager, point)
            elseif AllBinary.isStickyItemSelected(rtsFormInput)
                local previousRtsFormInput = rtsFormInput
                AllBinary.select(this, motionGestureEvent)
                AllBinary.selectAllPreselected(AllBinary.getSelectedBuildingPlayerGameInput(this))
                AllBinary.processAtPoint(previousRtsFormInput, AllBinary.getSelectedRtsLayer(this), AllBinary.getRtsPlayerLayerInterface(this), layerManager, point)
                AllBinary.deselectAllPreselected(AllBinary.getSelectedBuildingPlayerGameInput(this))
            else
                AllBinary.select(this, motionGestureEvent)
            end
            AllBinary.setStickyItemSelected(rtsFormInput, false)
            AllBinary.setSelectedStickyItem(rtsFormInput, AllBinary.getNullInstance(ABCustomItem))
            AllBinary.setSelectedStickyItemIndex(rtsFormInput, -(1 % Int32))
            return true
        end
        return false
end


function makeSelection(this::HumanRTSPlayerGameInput)
        local rtsLayerList = AllBinary.getPlayerOwnedRTSLayers(AllBinary.getRtsPlayerLayerInterface(this)).rtsLayerList
        local rectX1::Int32 = AllBinary.getX(this.startPoint_pHumanRTSPlayerGameInput)
        local rectY1::Int32 = AllBinary.getY(this.startPoint_pHumanRTSPlayerGameInput)
        local rectX2::Int32 = AllBinary.getX(this.endPoint_pHumanRTSPlayerGameInput)
        local rectY2::Int32 = AllBinary.getY(this.endPoint_pHumanRTSPlayerGameInput)
        if rectX1 > rectX2
            rectX2 = rectX1
            rectX1 = AllBinary.getX(this.endPoint_pHumanRTSPlayerGameInput)
        end
        if rectY1 > rectY2
            rectY2 = rectY1
            rectY1 = AllBinary.getY(this.endPoint_pHumanRTSPlayerGameInput)
        end
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, this.AT)
        AllBinary.appendint(stringBuffer, rectX1)
        AllBinary.append(stringBuffer, this.SPACE)
        AllBinary.appendint(stringBuffer, rectY1)
        AllBinary.append(stringBuffer, this.SPACE)
        AllBinary.appendint(stringBuffer, rectX2)
        AllBinary.append(stringBuffer, this.SPACE)
        AllBinary.appendint(stringBuffer, rectY2)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.METHOD)
        local rtsLayer = nothing
        let
            local index::Int32 = AllBinary.size(rtsLayerList) - (1 % Int32)
            while index >= (0 % Int32)
            try
            rtsLayer = (AllBinary.get(rtsLayerList, index))
            AllBinary.delete(stringBuffer, (0 % Int32), AllBinary.length(stringBuffer))
            local viewPosition = AllBinary.getViewPosition(rtsLayer)
            AllBinary.append(stringBuffer, this.POSSIBLE)
            AllBinary.append(stringBuffer, AllBinary.getName(rtsLayer))
            AllBinary.append(stringBuffer, this.SPACE)
            AllBinary.append(stringBuffer, this.AT)
            AllBinary.appendint(stringBuffer, jNarrow(Int32, (jAdd(AllBinary.getX(viewPosition), AllBinary.getHalfWidth(rtsLayer)))))
            AllBinary.append(stringBuffer, this.SPACE)
            AllBinary.appendint(stringBuffer, jNarrow(Int32, (jAdd(AllBinary.getY(viewPosition), AllBinary.getHalfHeight(rtsLayer)))))
            AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.METHOD)
            if AllBinary.isInside(this.rectangleCollisionUtil_pHumanRTSPlayerGameInput, rectX1, rectY1, rectX2, rectY2, jAdd(AllBinary.getX(viewPosition), AllBinary.getHalfWidth(rtsLayer)), jAdd(AllBinary.getY(viewPosition), AllBinary.getHalfHeight(rtsLayer)))
                AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.ADDING), AllBinary.getName(rtsLayer))), this, this.METHOD)
                AllBinary.select(rtsLayer)
                AllBinary.addSelectedRTSLayer(AllBinary.getSelectedBuildingPlayerGameInput(this), rtsLayer)
            end
            finally
                index -= Int32(1)
            end
            end
        end
        local gameLayer = AllBinary.getLastSelectedRtsLayer(AllBinary.getSelectedBuildingPlayerGameInput(this))
        if gameLayer !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            local lastRTSLayer = (gameLayer)
            if AllBinary.getScrollSelectionForm(lastRTSLayer) != AllBinary.getNullScrollSelectionForm(ScrollSelectionForm)
                AllBinary.updateForm(this, AllBinary.getScrollSelectionForm(lastRTSLayer), AllBinary.getRTSFormInput(lastRTSLayer))
                AllBinary.setSelectedRtsLayer(this, lastRTSLayer)
            end
        end
        AllBinary.updatePaintable(this)
        nothing
end


function processSelectionBoxMotionInput(this::HumanRTSPlayerGameInput, layerManager::jOverloadType(:AllBinaryLayerManager))
        let
            local index::Int32 = AllBinary.size(AllBinary.getMotionGestureInputList(this)) - (1 % Int32)
            while index >= (0 % Int32)
            try
            local motionGestureEvent = (AllBinary.get(AllBinary.getMotionGestureInputList(this), index))
            local motionGestureInput = AllBinary.getMotionGesture(motionGestureEvent)
            local point = AllBinary.getCurrentPoint(motionGestureEvent)
            if motionGestureInput === this.touchMotionGestureFactory_pHumanRTSPlayerGameInput.PRESSED
                this.startPoint_pHumanRTSPlayerGameInput = point
                this.endPoint_pHumanRTSPlayerGameInput = point
            elseif motionGestureInput === this.touchMotionGestureFactory_pHumanRTSPlayerGameInput.RELEASED
                this.endPoint_pHumanRTSPlayerGameInput = point
                AllBinary.makeSelection(this)
                this.startPoint_pHumanRTSPlayerGameInput = AllBinary.getInstance(PointFactory).ZERO_ZERO
                this.endPoint_pHumanRTSPlayerGameInput = AllBinary.getInstance(PointFactory).ZERO_ZERO
            else
                this.endPoint_pHumanRTSPlayerGameInput = point
            end
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function processMotionInput(this::HumanRTSPlayerGameInput, layerManager::jOverloadType(:AllBinaryLayerManager))
        if AllBinary.size(AllBinary.getMotionGestureInputList(this)) > (0 % Int32)
            local endDrag::Bool = AllBinary.processDraggingMotionInput(this, layerManager)
            if !this.isDragging_pHumanRTSPlayerGameInput
                AllBinary.processSelectionBoxMotionInput(this, layerManager)
            end
            if endDrag
                this.isDragging_pHumanRTSPlayerGameInput = false
            end
        end
        AllBinary.clear(AllBinary.getMotionGestureInputList(this))
        nothing
end


function setSelectedRtsFormInput(this::HumanRTSPlayerGameInput, selectedRtsFormInput::jOverloadType(:RTSFormInput))
        local logUtil = AllBinary.getInstance(LogUtil)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), AllBinary.getInstance(CommonLabels).START), AllBinary.toString(AllBinary.getInstance(StringUtil), selectedRtsFormInput))), this, "setSelectedRtsFormInput")
        jSuperInvoke(AllBinary.setSelectedRtsFormInput, RTSPlayerGameInput, this, selectedRtsFormInput)
        AllBinary.setSelectedRtsLayer(this, AllBinary.getNullInstance(CollidableDestroyableDamageableLayer))
        nothing
end


function updateFormForLayer(this::HumanRTSPlayerGameInput, rtsLayer::jOverloadType(:RTSLayer))
        local scrollSelectionForm = AllBinary.getScrollSelectionForm(rtsLayer)
        if scrollSelectionForm !== AllBinary.getNullScrollSelectionForm(ScrollSelectionForm) && AllBinary.getGroupInterface(AllBinary.getRtsPlayerLayerInterface(this))[(0 % Int32) + 1] == AllBinary.getGroupInterface(rtsLayer)[(0 % Int32) + 1]
            AllBinary.updateForm(this, scrollSelectionForm, AllBinary.getRTSFormInput(rtsLayer))
            AllBinary.setSelectedRTSLayer(AllBinary.getSelectedBuildingPlayerGameInput(this), AllBinary.getNullInstance(CollidableDestroyableDamageableLayer))
            AllBinary.setSelectedRtsLayer(this, rtsLayer)
        else
            AllBinary.setCurrentScrollSelectionForm(AllBinary.getRtsPlayerLayerInterface(this), AllBinary.getBuildingScrollSelectionForm(AllBinary.getRtsPlayerLayerInterface(this)))
            AllBinary.setSelectedRtsFormInput(this, AllBinary.getRTSFormInput(AllBinary.getRtsPlayerLayerInterface(this)))
            AllBinary.setSelectedRTSLayer(AllBinary.getSelectedBuildingPlayerGameInput(this), AllBinary.getNullInstance(CollidableDestroyableDamageableLayer))
        end
        nothing
end


function updateForm(this::HumanRTSPlayerGameInput, scrollSelectionForm::jOverloadType(:ScrollSelectionForm), rtfFormInput::jOverloadType(:RTSFormInput))
        AllBinary.setCurrentScrollSelectionForm(AllBinary.getRtsPlayerLayerInterface(this), scrollSelectionForm)
        AllBinary.setSelectedRtsFormInput(this, rtfFormInput)
        nothing
end


function setSelectedRTSLayer(this::HumanRTSPlayerGameInput, rtSLayer::jOverloadType(:CollidableDestroyableDamageableLayer), geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        if rtSLayer !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer) && AllBinary.getGroupInterface(AllBinary.getRtsPlayerLayerInterface(this))[(0 % Int32) + 1] != AllBinary.getGroupInterface(rtSLayer)[(0 % Int32) + 1]
            AllBinary.add(AllBinary.getRtsPlayerLayerInterface(this), AllBinary.getInstance(ErrorSound))
            AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.notYoursGameNotificationEvent_pHumanRTSPlayerGameInput)
            return
        end
        local gameCanvas = AllBinary.getGameCanvas(this)
        if rtSLayer !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
            AllBinary.add(AllBinary.getRtsPlayerLayerInterface(this), AllBinary.getInstance(SelectBuildingSound))
            local rtsLayer = (rtSLayer)
            AllBinary.select(rtsLayer)
            AllBinary.updateFormForLayer(this, rtsLayer)
            if AllBinary.getGameState(gameCanvas) == this.gameStateFactory.PLAYING_GAME_STATE
                if AllBinary.isSelfUpgradeable(rtsLayer)
                    AllBinary.updateCurrentTouchInputFactory(gameCanvas, AllBinary.newRTSTouchButtonsBuilder())
                else
                    AllBinary.updateCurrentTouchInputFactory(gameCanvas, AllBinary.newNoBuildingSelectedTouchButtonsBuilder())
                end
            else
                local endLevelTouchButtonsBuilder = AllBinary.newEndLevelTouchButtonsBuilder()
                if this.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput !== nothing
                    AllBinary.add(endLevelTouchButtonsBuilder, AllBinary.getInstance(this.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput))
                end
                AllBinary.updateCurrentTouchInputFactory(gameCanvas, endLevelTouchButtonsBuilder)
            end
        else
            AllBinary.putF(this.logUtil, "Set Player Default Form", this, "setSelectedRTSLayer")
            AllBinary.setCurrentScrollSelectionForm(AllBinary.getRtsPlayerLayerInterface(this), AllBinary.getBuildingScrollSelectionForm(AllBinary.getRtsPlayerLayerInterface(this)))
            AllBinary.setSelectedRtsFormInput(this, AllBinary.getRTSFormInput(AllBinary.getRtsPlayerLayerInterface(this)))
            AllBinary.setSelectedRTSLayer(AllBinary.getSelectedBuildingPlayerGameInput(this), AllBinary.getNullInstance(CollidableDestroyableDamageableLayer))
            if AllBinary.getGameState(gameCanvas) == this.gameStateFactory.PLAYING_GAME_STATE
                AllBinary.updateCurrentTouchInputFactory(gameCanvas, AllBinary.newNoBuildingSelectedTouchButtonsBuilder())
            else
                local endLevelNoBuildingSelectedTouchButtonsBuilder = AllBinary.newEndLevelNoBuildingSelectedTouchButtonsBuilder()
                if this.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput !== nothing
                    AllBinary.add(endLevelNoBuildingSelectedTouchButtonsBuilder, AllBinary.getInstance(this.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput))
                end
                AllBinary.updateCurrentTouchInputFactory(gameCanvas, endLevelNoBuildingSelectedTouchButtonsBuilder)
            end
        end
        AllBinary.setSelectedGeographicCellPosition(AllBinary.getSelectedRtsFormInput(this), geographicMapCellPosition)
        AllBinary.setSelectedRTSLayer(AllBinary.getSelectedBuildingPlayerGameInput(this), rtSLayer)
        AllBinary.updatePaintable(this)
        nothing
end


function updatePaintable(this::HumanRTSPlayerGameInput)
        local list = AllBinary.getSelectedBasicArrayList(AllBinary.getSelectedBuildingPlayerGameInput(this))
        if AllBinary.size(list) > (1 % Int32)
            local geographicMapCompositeInterface = (AllBinary.getGameCanvas(this))
            local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
            AllBinary.setBasicColorP(this.multiSelectPaintable_pHumanRTSPlayerGameInput, AllBinary.getForegroundBasicColor(geographicMapInterface))
            AllBinary.update(this.multiSelectPaintable_pHumanRTSPlayerGameInput, list)
            AllBinary.updateRTSLayerInfoSelection(AllBinary.getRTSLayerInfoPaintable(this), this.multiSelectPaintable_pHumanRTSPlayerGameInput)
        elseif AllBinary.size(list) == (1 % Int32)
            local rtsLayer = (AllBinary.get(list, (0 % Int32)))
            AllBinary.updateRTSLayerInfoSelection(AllBinary.getRTSLayerInfoPaintable(this), AllBinary.createHudPaintable(rtsLayer))
        else
            AllBinary.updateRTSLayerInfoInit(AllBinary.getRTSLayerInfoPaintable(this), AllBinary.getInstance(NullInitUpdatePaintable))
        end
        nothing
end


function paint(this::HumanRTSPlayerGameInput, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paint, RTSPlayerGameInput, this, graphics)
        if this.startPoint_pHumanRTSPlayerGameInput !== AllBinary.getInstance(PointFactory).ZERO_ZERO && this.endPoint_pHumanRTSPlayerGameInput !== AllBinary.getInstance(PointFactory).ZERO_ZERO
            AllBinary.setColor(graphics, AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).RED))
            local rectX1::Int32 = AllBinary.getX(this.startPoint_pHumanRTSPlayerGameInput)
            local rectY1::Int32 = AllBinary.getY(this.startPoint_pHumanRTSPlayerGameInput)
            local rectX2::Int32 = AllBinary.getX(this.endPoint_pHumanRTSPlayerGameInput)
            local rectY2::Int32 = AllBinary.getY(this.endPoint_pHumanRTSPlayerGameInput)
            if rectX1 > rectX2
                rectX2 = rectX1
                rectX1 = AllBinary.getX(this.endPoint_pHumanRTSPlayerGameInput)
            end
            if rectY1 > rectY2
                rectY2 = rectY1
                rectY1 = AllBinary.getY(this.endPoint_pHumanRTSPlayerGameInput)
            end
            AllBinary.drawRect(graphics, rectX1, rectY1, rectX2 - rectX1, rectY2 - rectY1)
        end
        nothing
end


function onMotionGestureEvent(this::HumanRTSPlayerGameInput, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        AllBinary.add(AllBinary.getMotionGestureInputList(this), motionGestureEvent)
        nothing
end


function onScrolledMotionGestureEvent(this::HumanRTSPlayerGameInput, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        nothing
        nothing
end


function getSelectedRtsLayer(this::HumanRTSPlayerGameInput)
        return this.selectedRtsLayer_pHumanRTSPlayerGameInput
end


function setSelectedRtsLayer(this::HumanRTSPlayerGameInput, selectedRtsLayer::jOverloadType(:CollidableDestroyableDamageableLayer))
        this.selectedRtsLayer_pHumanRTSPlayerGameInput = selectedRtsLayer
        nothing
end

