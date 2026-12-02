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
# package org.allbinary.input.motion.button
# java-import org.allbinary.game.input.CompleteMotionGestureInputEvent
# java-import org.allbinary.game.input.CompleteMotionGestureInputEventHandler
# java-import org.allbinary.game.input.CompleteMotionGestureInputEventListenerInterface
# java-import org.allbinary.game.input.GameKey
# java-import org.allbinary.game.input.mapping.InputMappingInterface
# java-import org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.paint.ProcessPaintable
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.time.TimeDelayHelper
# java-interfaces TouchButtonsPaintableComposite CompleteMotionGestureInputEventListenerInterface

# extends ProcessPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TouchButtonsPaintableComposite <: JObject
    logUtil::Any
    commonStrings::Any
    inputMappingInterface::Any
    touchButtonsPaintable::Any
    timeHelper::Any
    released::Bool
    METHOD_NAME::Any
    RELEASE::Any
    FAST_REPEAT::Any
    IGNORE::Any
    TouchButtonsPaintableComposite() = new(nothing, nothing, nothing, nothing, nothing, false, nothing, nothing, nothing, nothing)
end


function initFieldsTouchButtonsPaintableComposite(this::TouchButtonsPaintableComposite)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    
    this.timeHelper = AllBinary.newTimeDelayHelper((250 % Int32))
    this.released = true
    this.METHOD_NAME = "onCompleteMotionGestureInputEvent"
    this.RELEASE = "Ignoring: MotionGestureInput Release"
    this.FAST_REPEAT = "Ignoring: MotionGestureInput Repeated To Quickly"
    this.IGNORE = "Ignoring: Until Released"
    nothing
end


function initTouchButtonsPaintableComposite(this::TouchButtonsPaintableComposite, inputMappingInterface::jOverloadType(:InputMappingInterface), basicColor::jOverloadType(:BasicColor))
        jInitBase(:ProcessPaintable, this)
        initFieldsTouchButtonsPaintableComposite(this)
        this.inputMappingInterface = inputMappingInterface
        AllBinary.addListenerInterface(AllBinary.getInstance(CompleteMotionGestureInputEventHandler), this)
        this.touchButtonsPaintable = AllBinary.newTouchButtonsMappingPaintable(basicColor)
        nothing
end

function newTouchButtonsPaintableComposite(inputMappingInterface::jOverloadType(:InputMappingInterface), basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(TouchButtonsPaintableComposite)
    this = TouchButtonsPaintableComposite()
    initTouchButtonsPaintableComposite(this, inputMappingInterface, basicColor)
    this
end


function onEvent(this::TouchButtonsPaintableComposite, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onCompleteMotionGestureInputEvent(this::TouchButtonsPaintableComposite, completeMotionGestureInputEvent::jOverloadType(:CompleteMotionGestureInputEvent))
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, "onCompleteMotionGestureInputEvent")
            local touchMotionGestureFactory = AllBinary.getInstance(TouchMotionGestureFactory)
            local gameKeyCompleteMotionGestureInputEvent = (completeMotionGestureInputEvent)
            local gameKey = AllBinary.getGameKey(gameKeyCompleteMotionGestureInputEvent)
            local motionGestureInput = AllBinary.getMotionGestureInput(completeMotionGestureInputEvent)
            if motionGestureInput === touchMotionGestureFactory.RELEASED
                AllBinary.putF(this.logUtil, this.RELEASE, this, this.METHOD_NAME)
                this.released = true
                return
            end
            if motionGestureInput === AllBinary.getInstance(TouchMotionGestureFactory).NO_MOTION && !AllBinary.isTimeTNT(this.timeHelper)
                AllBinary.putF(this.logUtil, this.FAST_REPEAT, this, this.METHOD_NAME)
                return
            end
            if !this.released
                AllBinary.putF(this.logUtil, this.IGNORE, this, this.METHOD_NAME)
                return
            end
            this.released = false
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "GameKey: "), AllBinary.toString(AllBinary.getInstance(StringUtil), gameKey)), " MotionGestureInput: "), AllBinary.toString(AllBinary.getInstance(StringUtil), motionGestureInput))), this, this.METHOD_NAME)
            AllBinary.processInputMapping(this.inputMappingInterface, gameKey, motionGestureInput)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.METHOD_NAME, e)
        end
        nothing
end


function process(this::TouchButtonsPaintableComposite)
        AllBinary.removeListener(AllBinary.getInstance(CompleteMotionGestureInputEventHandler), this)
        nothing
end

