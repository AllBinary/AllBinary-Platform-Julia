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
# java-import javax.microedition.lcdui.Command
# java-import org.allbinary.game.commands.GameCommandsFactory
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.InputFeatureFactory
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.input.event.GameKeyEventFactory
# java-import org.allbinary.game.layer.SWTUtil
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.displayable.MyCanvas
# java-import org.allbinary.graphics.form.CommandCurrentSelectionForm
# java-import org.allbinary.graphics.form.ScrollSelectionForm
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.media.audio.PrimaryPlayerQueueFactory
# java-import org.allbinary.media.audio.SelectSound
# java-import org.allbinary.thread.PrimaryThreadPool
# java-import org.allbinary.time.TimeDelayHelper
# java-import org.allbinary.util.BasicArrayList

#In general allow scrolling of the menu and selection the center item
# extends BasicMenuInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CommandFormInputProcessor <: JObject
    MOTION_GESTURE_SOURCE_ID::Int32
    CLICK_DELAY::Int32
    clickTimeHelper::Any
    DOUBLE_CLICK_DELAY::Int32
    doubleClickTimeHelper::Any
    isSingleKeyProcessing::Bool
    form::Any
    hasPressed::Bool
    PROCESS_COMMAND::Any
    NAME_LABEL::Any
    CommandFormInputProcessor() = new(Int32(0), Int32(0), nothing, Int32(0), nothing, false, nothing, false, nothing, nothing)
end


function initFieldsCommandFormInputProcessor(this::CommandFormInputProcessor)
    this.MOTION_GESTURE_SOURCE_ID = AllBinary.getInstance(GameKeyEventFactory).MOTION_GESTURE_SOURCE_ID
    this.CLICK_DELAY = (150 % Int32)
    this.clickTimeHelper = AllBinary.newTimeDelayHelper(this.CLICK_DELAY)
    this.DOUBLE_CLICK_DELAY = (1200 % Int32)
    this.doubleClickTimeHelper = AllBinary.newTimeDelayHelper(this.DOUBLE_CLICK_DELAY)
    this.isSingleKeyProcessing = AllBinary.isSingleKeyProcessing(AllBinary.getInstance(InputFeatureFactory))
    
    this.hasPressed = false
    this.PROCESS_COMMAND = "processCommand"
    this.NAME_LABEL = " ScrollSelectionForm: "
    nothing
end


function initCommandFormInputProcessor(this::CommandFormInputProcessor, gameKeyEventList::jOverloadType(:BasicArrayList), playerInputId, gameCanvas::jOverloadType(:MyCanvas), form::jOverloadType(:ScrollSelectionForm))
        jInitBase(:BasicMenuInputProcessor, this, gameKeyEventList, playerInputId, gameCanvas)
        initFieldsCommandFormInputProcessor(this)
        this.form = form
        nothing
end

function newCommandFormInputProcessor(gameKeyEventList::jOverloadType(:BasicArrayList), playerInputId, gameCanvas::jOverloadType(:MyCanvas), form::jOverloadType(:ScrollSelectionForm))
    initializeJavaClass(CommandFormInputProcessor)
    this = CommandFormInputProcessor()
    initCommandFormInputProcessor(this, gameKeyEventList, playerInputId, gameCanvas, form)
    this
end


function processInput(this::CommandFormInputProcessor, key)
        if key == staticGet_LEFT(Canvas) || key == staticGet_RIGHT(Canvas) || key == staticGet_UP(Canvas) || key == staticGet_DOWN(Canvas)
            AllBinary.add(AllBinary.getInstance(PrimaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
            AllBinary.processInputKey(this.form, key)
            return (1 % Int32)
        elseif key == staticGet_FIRE(Canvas)
            AllBinary.add(AllBinary.getInstance(PrimaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
            return AllBinary.processCommand(this)
        end
        return (0 % Int32)
end


function processCommand(this::CommandFormInputProcessor)
        local commandCurrentSelectionForm = (this.form)
        local command = AllBinary.getSelectedCommand(commandCurrentSelectionForm)
        AllBinary.putF(this.logUtil, AllBinary.toString(command), this, this.PROCESS_COMMAND)
        local features = AllBinary.getInstance(Features)
        local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
        if staticGet_isSWT(SWTUtil) && AllBinary.isFeature(features, openGLFeatureFactory.OPENGL) && command !== AllBinary.getInstance(GameCommandsFactory).EXIT_COMMAND
            AllBinary.run(AllBinary.newCommandRunnable(this, command))
        else
            AllBinary.runTask(AllBinary.getInstance(PrimaryThreadPool), AllBinary.newCommandRunnable(this, command))
        end
        if command === AllBinary.getInstance(GameCommandsFactory).QUIT_COMMAND
            return -(1 % Int32)
        else
            return (1 % Int32)
        end
end


function processInputList(this::CommandFormInputProcessor)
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
                key = AllBinary.getKey(gameKeyEvent)
                if AllBinary.getSourceId(gameKeyEvent) != this.MOTION_GESTURE_SOURCE_ID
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
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e)
            return -(1 % Int32)
        end
end


function processMotionInputs(this::CommandFormInputProcessor)
        local lastIndex::Int32 = AllBinary.size(this.motionGestureEventList) - (1 % Int32)
        if lastIndex >= (0 % Int32)
            local motionGestureEvent = (this.motionGestureEventList.objectArray[lastIndex + 1])
            AllBinary.processMotionInput(this, motionGestureEvent)
        end
        AllBinary.clear(this.motionGestureEventList)
        return lastIndex
end


function processMotionInput(this::CommandFormInputProcessor, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        local touchMotionGestureFactory = AllBinary.getInstance(TouchMotionGestureFactory)
        local motionGestureInput = AllBinary.getMotionGesture(motionGestureEvent)
        if motionGestureInput === touchMotionGestureFactory.RELEASED
            local point = AllBinary.getCurrentPoint(motionGestureEvent)
            if AllBinary.isInForm(this.form, point)
                local index::Int32 = AllBinary.getSelectedIndexForPoint(this.form, point)
                if index != -(1 % Int32)
                    AllBinary.add(AllBinary.getInstance(PrimaryPlayerQueueFactory), AllBinary.getInstance(SelectSound))
                    if index == AllBinary.getSelectedIndex(this.form)
                        if AllBinary.isTimeTNT(this.clickTimeHelper)
                            AllBinary.processCommand(this)
                        end
                    else
                        AllBinary.setSelectedIndex(this.form, index)
                    end
                else
                    nothing
                end
            end
            if this.hasPressed
                if !AllBinary.isTimeTNT(this.doubleClickTimeHelper)
                    AllBinary.putF(this.logUtil, "Double Press", this, this.gameInputStrings.PROCESS_MOTION_INPUT)
                    AllBinary.processCommand(this)
                end
                this.doubleClickTimeHelper.delay = this.DOUBLE_CLICK_DELAY
                AllBinary.setStartTimeTNT(this.doubleClickTimeHelper)
            end
            this.hasPressed = false
        elseif motionGestureInput === touchMotionGestureFactory.PRESSED
            this.doubleClickTimeHelper.delay = (0 % Int32)
            this.hasPressed = true
        end
        nothing
end


function toString(this::CommandFormInputProcessor)
        return AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), jSuperInvoke(AllBinary.toString, BasicMenuInputProcessor, this)), this.NAME_LABEL), AllBinary.toString(this.form)))
end

