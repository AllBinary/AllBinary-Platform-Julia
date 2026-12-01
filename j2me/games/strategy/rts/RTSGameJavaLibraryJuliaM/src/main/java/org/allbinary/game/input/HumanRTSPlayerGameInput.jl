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

# extends RTSPlayerGameInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HumanRTSPlayerGameInput <: JObject
    isDragging::Bool
    gameStateFactory::Any
    rectangleCollisionUtil::Any
    touchMotionGestureFactory::Any
    PRESSED::Any
    RELEASED::Any
    touchButtonsBuilderFactory::Any
    notYoursGameNotificationEvent::Any
    selectedRtsLayer::Any
    startPoint::Any
    endPoint::Any
    POSSIBLE::Any
    AT::Any
    METHOD::Any
    ADDING::Any
    SPACE::Any
    multiSelectPaintable::Any
    HumanRTSPlayerGameInput() = new()
end


function initFieldsHumanRTSPlayerGameInput(this::HumanRTSPlayerGameInput)
    this.isDragging = false
    this.gameStateFactory = nothing
    this.rectangleCollisionUtil = nothing
    this.touchMotionGestureFactory = nothing
    this.PRESSED = nothing
    this.RELEASED = nothing
    this.touchButtonsBuilderFactory = nothing
    this.notYoursGameNotificationEvent = nothing
    this.selectedRtsLayer = nothing
    this.startPoint = nothing
    this.endPoint = nothing
    this.POSSIBLE = nothing
    this.AT = nothing
    this.METHOD = nothing
    this.ADDING = nothing
    this.SPACE = nothing
    this.multiSelectPaintable = nothing
    this.isDragging = false
    this.gameStateFactory = AllBinary.getInstance(GameStateFactory)
    this.rectangleCollisionUtil = AllBinary.getInstance(RectangleCollisionUtil)
    this.touchMotionGestureFactory = AllBinary.getInstance(TouchMotionGestureFactory)
    this.PRESSED = this.touchMotionGestureFactory.PRESSED
    this.RELEASED = this.touchMotionGestureFactory.RELEASED
    
    
    this.selectedRtsLayer = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
    this.startPoint = AllBinary.getInstance(PointFactory).ZERO_ZERO
    this.endPoint = AllBinary.getInstance(PointFactory).ZERO_ZERO
    this.POSSIBLE = "Possible: "
    this.AT = "At: "
    this.METHOD = "makeSelection"
    this.ADDING = "Adding: "
    this.SPACE = AllBinary.getInstance(CommonSeps).SPACE
    this.multiSelectPaintable = newMultiSelectPaintable()
    nothing
end


function initHumanRTSPlayerGameInput(this::HumanRTSPlayerGameInput, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory)
        initRTSPlayerGameInput(this, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
        initFieldsHumanRTSPlayerGameInput(this)
        this.touchButtonsBuilderFactory = touchButtonsBuilderFactory
        local basicColorFactory = AllBinary.getInstance(BasicColorFactory)
        this.notYoursGameNotificationEvent = newGameNotificationEvent(this, AllBinary.getInstance(RTSGameStrings).NOT_YOURS, AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(2)), basicColorFactory.PINK, AllBinary.getInstance(BooleanFactory).FALSE)
        AllBinary.addListenerInterface(AllBinary.getInstance(BasicMotionGesturesHandler), this)
        nothing
end

function newHumanRTSPlayerGameInput(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory)
    this = HumanRTSPlayerGameInput()
    initHumanRTSPlayerGameInput(this, gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory)
    this
end


function setAllBinaryGameLayerManager(this::HumanRTSPlayerGameInput, allBinaryGameLayerManager)
        local geographicMapCompositeInterface = (allBinaryGameLayerManager)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        AllBinary.setBasicColorP(this.notYoursGameNotificationEvent, AllBinary.getForegroundBasicColor(geographicMapInterface))
        nothing
end


function processDraggingMotionInput(this::HumanRTSPlayerGameInput, layerManager)
        local motionGestureEvent = (AllBinary.get(AllBinary.getMotionGestureInputList(this), AllBinary.size(AllBinary.getMotionGestureInputList(this)) - Int32(1)))
        local motionGestureInput = AllBinary.getMotionGesture(motionGestureEvent)
        local rtsFormInput = AllBinary.getSelectedRtsFormInput(this)
        if motionGestureInput === this.PRESSED
            point = AllBinary.getCurrentPoint(motionGestureEvent)
            if AllBinary.isInForm(AllBinary.getCurrentScrollSelectionForm(AllBinary.getRtsPlayerLayerInterface(this)), point)
                this.isDragging = AllBinary.processSticky(rtsFormInput, AllBinary.getSelectedRtsLayer(this), AllBinary.getRtsPlayerLayerInterface(this), layerManager, point)
            end
        elseif motionGestureInput === this.RELEASED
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
            AllBinary.setSelectedStickyItemIndex(rtsFormInput, -Int32(1))
            return true
        end
        return false
end


function makeSelection(this::HumanRTSPlayerGameInput)
        local rtsLayerList = AllBinary.getPlayerOwnedRTSLayers(AllBinary.getRtsPlayerLayerInterface(this)).rtsLayerList
        local rectX1::Int32 = AllBinary.getX(this.startPoint)
        local rectY1::Int32 = AllBinary.getY(this.startPoint)
        local rectX2::Int32 = AllBinary.getX(this.endPoint)
        local rectY2::Int32 = AllBinary.getY(this.endPoint)
        if rectX1 > rectX2
            rectX2 = rectX1
            rectX1 = AllBinary.getX(this.endPoint)
        end
        if rectY1 > rectY2
            rectY2 = rectY1
            rectY1 = AllBinary.getY(this.endPoint)
        end
        local stringBuffer = newStringMaker()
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
            local index::Int32 = AllBinary.size(rtsLayerList) - Int32(1)
            while index >= Int32(0)
            try
            rtsLayer = (AllBinary.get(rtsLayerList, index))
            AllBinary.delete(stringBuffer, Int32(0), AllBinary.length(stringBuffer))
            local viewPosition = AllBinary.getViewPosition(rtsLayer)
            AllBinary.append(stringBuffer, this.POSSIBLE)
            AllBinary.append(stringBuffer, AllBinary.getName(rtsLayer))
            AllBinary.append(stringBuffer, this.SPACE)
            AllBinary.append(stringBuffer, this.AT)
            AllBinary.appendint(stringBuffer, (((AllBinary.getX(viewPosition) + AllBinary.getHalfWidth(rtsLayer))) % Int32))
            AllBinary.append(stringBuffer, this.SPACE)
            AllBinary.appendint(stringBuffer, (((AllBinary.getY(viewPosition) + AllBinary.getHalfHeight(rtsLayer))) % Int32))
            AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.METHOD)
            if AllBinary.isInside(this.rectangleCollisionUtil, rectX1, rectY1, rectX2, rectY2, AllBinary.getX(viewPosition) + AllBinary.getHalfWidth(rtsLayer), AllBinary.getY(viewPosition) + AllBinary.getHalfHeight(rtsLayer))
                AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), this.ADDING), AllBinary.getName(rtsLayer))), this, this.METHOD)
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


function processSelectionBoxMotionInput(this::HumanRTSPlayerGameInput, layerManager)
        let
            local index::Int32 = AllBinary.size(AllBinary.getMotionGestureInputList(this)) - Int32(1)
            while index >= Int32(0)
            try
            local motionGestureEvent = (AllBinary.get(AllBinary.getMotionGestureInputList(this), index))
            local motionGestureInput = AllBinary.getMotionGesture(motionGestureEvent)
            local point = AllBinary.getCurrentPoint(motionGestureEvent)
            if motionGestureInput === this.touchMotionGestureFactory.PRESSED
                this.startPoint = point
                this.endPoint = point
            elseif motionGestureInput === this.touchMotionGestureFactory.RELEASED
                this.endPoint = point
                AllBinary.makeSelection(this)
                this.startPoint = AllBinary.getInstance(PointFactory).ZERO_ZERO
                this.endPoint = AllBinary.getInstance(PointFactory).ZERO_ZERO
            else
                this.endPoint = point
            end
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function processMotionInput(this::HumanRTSPlayerGameInput, layerManager)
        if AllBinary.size(AllBinary.getMotionGestureInputList(this)) > Int32(0)
            local endDrag::Bool = AllBinary.processDraggingMotionInput(this, layerManager)
            if !this.isDragging
                AllBinary.processSelectionBoxMotionInput(this, layerManager)
            end
            if endDrag
                this.isDragging = false
            end
        end
        AllBinary.clear(AllBinary.getMotionGestureInputList(this))
        nothing
end


function setSelectedRtsFormInput(this::HumanRTSPlayerGameInput, selectedRtsFormInput)
        local logUtil = AllBinary.getInstance(LogUtil)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(newStringMaker(), AllBinary.getInstance(CommonLabels).START), AllBinary.toString(AllBinary.getInstance(StringUtil), selectedRtsFormInput))), this, "setSelectedRtsFormInput")
        AllBinary.setSelectedRtsFormInput(this, selectedRtsFormInput)
        AllBinary.setSelectedRtsLayer(this, AllBinary.getNullInstance(CollidableDestroyableDamageableLayer))
        nothing
end


function updateFormForLayer(this::HumanRTSPlayerGameInput, rtsLayer)
        local scrollSelectionForm = AllBinary.getScrollSelectionForm(rtsLayer)
        if scrollSelectionForm !== AllBinary.getNullScrollSelectionForm(ScrollSelectionForm) && AllBinary.getGroupInterface(AllBinary.getRtsPlayerLayerInterface(this))[Int32(0) + 1] == AllBinary.getGroupInterface(rtsLayer)[Int32(0) + 1]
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


function updateForm(this::HumanRTSPlayerGameInput, scrollSelectionForm, rtfFormInput)
        AllBinary.setCurrentScrollSelectionForm(AllBinary.getRtsPlayerLayerInterface(this), scrollSelectionForm)
        AllBinary.setSelectedRtsFormInput(this, rtfFormInput)
        nothing
end


function setSelectedRTSLayer(this::HumanRTSPlayerGameInput, rtSLayer, geographicMapCellPosition)
        if rtSLayer !== AllBinary.getNullInstance(CollidableDestroyableDamageableLayer) && AllBinary.getGroupInterface(AllBinary.getRtsPlayerLayerInterface(this))[Int32(0) + 1] != AllBinary.getGroupInterface(rtSLayer)[Int32(0) + 1]
            AllBinary.add(AllBinary.getRtsPlayerLayerInterface(this), AllBinary.getInstance(ErrorSound))
            AllBinary.fireEvent(AllBinary.getInstance(GameNotificationEventHandler), this.notYoursGameNotificationEvent)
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
                    AllBinary.updateCurrentTouchInputFactory(gameCanvas, newRTSTouchButtonsBuilder())
                else
                    AllBinary.updateCurrentTouchInputFactory(gameCanvas, newNoBuildingSelectedTouchButtonsBuilder())
                end
            else
                local endLevelTouchButtonsBuilder = newEndLevelTouchButtonsBuilder()
                if this.touchButtonsBuilderFactory !== nothing
                    AllBinary.add(endLevelTouchButtonsBuilder, AllBinary.getInstance(this.touchButtonsBuilderFactory))
                end
                AllBinary.updateCurrentTouchInputFactory(gameCanvas, endLevelTouchButtonsBuilder)
            end
        else
            AllBinary.putF(this.logUtil, "Set Player Default Form", this, "setSelectedRTSLayer")
            AllBinary.setCurrentScrollSelectionForm(AllBinary.getRtsPlayerLayerInterface(this), AllBinary.getBuildingScrollSelectionForm(AllBinary.getRtsPlayerLayerInterface(this)))
            AllBinary.setSelectedRtsFormInput(this, AllBinary.getRTSFormInput(AllBinary.getRtsPlayerLayerInterface(this)))
            AllBinary.setSelectedRTSLayer(AllBinary.getSelectedBuildingPlayerGameInput(this), AllBinary.getNullInstance(CollidableDestroyableDamageableLayer))
            if AllBinary.getGameState(gameCanvas) == this.gameStateFactory.PLAYING_GAME_STATE
                AllBinary.updateCurrentTouchInputFactory(gameCanvas, newNoBuildingSelectedTouchButtonsBuilder())
            else
                local endLevelNoBuildingSelectedTouchButtonsBuilder = newEndLevelNoBuildingSelectedTouchButtonsBuilder()
                if this.touchButtonsBuilderFactory !== nothing
                    AllBinary.add(endLevelNoBuildingSelectedTouchButtonsBuilder, AllBinary.getInstance(this.touchButtonsBuilderFactory))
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
        if AllBinary.size(list) > Int32(1)
            local geographicMapCompositeInterface = (AllBinary.getGameCanvas(this))
            local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
            AllBinary.setBasicColorP(this.multiSelectPaintable, AllBinary.getForegroundBasicColor(geographicMapInterface))
            AllBinary.update(this.multiSelectPaintable, list)
            AllBinary.updateRTSLayerInfoSelection(AllBinary.getRTSLayerInfoPaintable(this), this.multiSelectPaintable)
        elseif AllBinary.size(list) == Int32(1)
            local rtsLayer = (AllBinary.get(list, Int32(0)))
            AllBinary.updateRTSLayerInfoSelection(AllBinary.getRTSLayerInfoPaintable(this), AllBinary.createHudPaintable(rtsLayer))
        else
            AllBinary.updateRTSLayerInfoInit(AllBinary.getRTSLayerInfoPaintable(this), AllBinary.getInstance(NullInitUpdatePaintable))
        end
        nothing
end


function paint(this::HumanRTSPlayerGameInput, graphics)
        AllBinary.paint(this, graphics)
        if this.startPoint !== AllBinary.getInstance(PointFactory).ZERO_ZERO && this.endPoint !== AllBinary.getInstance(PointFactory).ZERO_ZERO
            AllBinary.setColor(graphics, AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).RED))
            local rectX1::Int32 = AllBinary.getX(this.startPoint)
            local rectY1::Int32 = AllBinary.getY(this.startPoint)
            local rectX2::Int32 = AllBinary.getX(this.endPoint)
            local rectY2::Int32 = AllBinary.getY(this.endPoint)
            if rectX1 > rectX2
                rectX2 = rectX1
                rectX1 = AllBinary.getX(this.endPoint)
            end
            if rectY1 > rectY2
                rectY2 = rectY1
                rectY1 = AllBinary.getY(this.endPoint)
            end
            AllBinary.drawRect(graphics, rectX1, rectY1, rectX2 - rectX1, rectY2 - rectY1)
        end
        nothing
end


function onMotionGestureEvent(this::HumanRTSPlayerGameInput, motionGestureEvent)
        AllBinary.add(AllBinary.getMotionGestureInputList(this), motionGestureEvent)
        nothing
end


function onScrolledMotionGestureEvent(this::HumanRTSPlayerGameInput, motionGestureEvent)
        nothing
        nothing
end


function getSelectedRtsLayer(this::HumanRTSPlayerGameInput)
        return this.selectedRtsLayer
end


function setSelectedRtsLayer(this::HumanRTSPlayerGameInput, selectedRtsLayer)
        this.selectedRtsLayer = selectedRtsLayer
        nothing
end

