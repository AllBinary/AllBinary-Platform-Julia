#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.game.input.GameInputStrings
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.displayable.MyCanvas
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.math.RectangleCollisionUtil
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.time.TimeDelayHelper
# java-import org.allbinary.util.BasicArrayList

# extends BasicMenuInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PopupMenuInputProcessor <: JObject
    rectangleCollisionUtil::Any
    CLICK_DELAY::Int32
    clickTimeHelper::Any
    rectangle::Any
    PopupMenuInputProcessor() = new(nothing, Int32(0), nothing, nothing)
end


function initFieldsPopupMenuInputProcessor(this::PopupMenuInputProcessor)
    this.rectangleCollisionUtil = AllBinary.getInstance(RectangleCollisionUtil)
    this.CLICK_DELAY = (120 % Int32)
    this.clickTimeHelper = AllBinary.newTimeDelayHelper(this.CLICK_DELAY)
    
    nothing
end


function initPopupMenuInputProcessor(this::PopupMenuInputProcessor, gameKeyEventList::jOverloadType(:BasicArrayList), playerInputId, gameCanvas::jOverloadType(:MyCanvas), rectangle::jOverloadType(:Rectangle))
        jInitBase(:BasicMenuInputProcessor, this, gameKeyEventList, playerInputId, gameCanvas)
        initFieldsPopupMenuInputProcessor(this)
        this.rectangle = rectangle
        nothing
end

function newPopupMenuInputProcessor(gameKeyEventList::jOverloadType(:BasicArrayList), playerInputId, gameCanvas::jOverloadType(:MyCanvas), rectangle::jOverloadType(:Rectangle))
    initializeJavaClass(PopupMenuInputProcessor)
    this = PopupMenuInputProcessor()
    initPopupMenuInputProcessor(this, gameKeyEventList, playerInputId, gameCanvas, rectangle)
    this
end


function init(this::PopupMenuInputProcessor, rectangle::jOverloadType(:Rectangle))
        this.rectangle = rectangle
        nothing
end


function processInput(this::PopupMenuInputProcessor, key)
        if key == staticGet_KEY_STAR(Canvas)
            local gameCanvas = (AllBinary.getCanvas(this))
            AllBinary.toggleMenu(gameCanvas)
            return (1 % Int32)
        end
        return (0 % Int32)
end


function processInputList(this::PopupMenuInputProcessor)
        try
            local motionInputsIndex::Int32 = AllBinary.processMotionInputs(this)
            local list = AllBinary.getGameKeyEventList(this)
            local size::Int32 = AllBinary.size(list)
            local key::Int32 = (0 % Int32)
            local gameKeyEvent = nothing
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                gameKeyEvent = (list.objectArray[index + 1])
                if gameKeyEvent !== nothing
                    key = AllBinary.getKey(gameKeyEvent)
                    if AllBinary.processInput(this, key) == (1 % Int32)
                        break
                    end
                end
                finally
                    index += Int32(1)
                end
                end
            end
            AllBinary.clear(this)
            if size > (0 % Int32) || motionInputsIndex >= (0 % Int32)
                return (1 % Int32)
            else
                return -(1 % Int32)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, AllBinary.getInstance(GameInputStrings).PROCESS_INPUT, e)
            return -(1 % Int32)
        end
end


function processMotionInputs(this::PopupMenuInputProcessor)
        local lastIndex::Int32 = AllBinary.size(this.motionGestureEventList) - (1 % Int32)
        if lastIndex >= (0 % Int32)
            local motionGestureEvent = (this.motionGestureEventList.objectArray[lastIndex + 1])
            AllBinary.processMotionInput(this, motionGestureEvent)
        end
        AllBinary.clear(this.motionGestureEventList)
        return lastIndex
end


function processMotionInput(this::PopupMenuInputProcessor, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        if motionGestureEvent === nothing
            AllBinary.putF(this.logUtil, "Exception: Bug", this, this.gameInputStrings.PROCESS_MOTION_INPUT)
            return
        end
        local touchMotionGestureFactory = AllBinary.getInstance(TouchMotionGestureFactory)
        local motionGestureInput = AllBinary.getMotionGesture(motionGestureEvent)
        if motionGestureInput === touchMotionGestureFactory.RELEASED
            local point = AllBinary.getCurrentPoint(motionGestureEvent)
            local rectPoint = AllBinary.getPoint(this.rectangle)
            if AllBinary.isInside(this.rectangleCollisionUtil, AllBinary.getX(rectPoint), AllBinary.getY(rectPoint), jAdd(AllBinary.getMaxX(this.rectangle), (20 % Int32)), AllBinary.getMaxY(this.rectangle), AllBinary.getX(point), AllBinary.getY(point))
                if AllBinary.isTimeTNT(this.clickTimeHelper)
                    local gameCanvas = (AllBinary.getCanvas(this))
                    AllBinary.toggleMenu(gameCanvas)
                end
            end
        end
        nothing
end

