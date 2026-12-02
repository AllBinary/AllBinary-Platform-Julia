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
# java-import org.allbinary.game.input.event.DownGameKeyEventHandler
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.input.event.UpGameKeyEventHandler
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.math.RectangleCollisionUtil
# java-import org.allbinary.util.BasicArrayList

mutable struct TouchButtonRecognizer <: JObject
    logUtil::Any
    rectangleCollisionUtil::Any
    upGameKeyEventHandler::Any
    downGameKeyEventHandler::Any
    lastPressedTouchButtonInput::Any
    currentlyPressedTouchButtonSingleton::Any
    releaseHelper::Any
    TouchButtonRecognizer() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsTouchButtonRecognizer(this::TouchButtonRecognizer)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.rectangleCollisionUtil = AllBinary.getInstance(RectangleCollisionUtil)
    this.upGameKeyEventHandler = AllBinary.getInstance(UpGameKeyEventHandler)
    this.downGameKeyEventHandler = AllBinary.getInstance(DownGameKeyEventHandler)
    this.lastPressedTouchButtonInput = AllBinary.getInstance(BasicTouchInputFactory).NONE
    this.currentlyPressedTouchButtonSingleton = AllBinary.getInstance(CurrentlyPressedTouchButtonSingleton)
    
    nothing
end


function initTouchButtonRecognizer(this::TouchButtonRecognizer)
        initFieldsTouchButtonRecognizer(this)
        if AllBinary.isMultiTouch(AllBinary.getInstance(TouchScreenFactory))
            this.releaseHelper = AllBinary.newMultitouchReleaseHelper(this)
        else
            this.releaseHelper = AllBinary.newReleaseHelper(this)
        end
        nothing
end

function newTouchButtonRecognizer()
    initializeJavaClass(TouchButtonRecognizer)
    this = TouchButtonRecognizer()
    initTouchButtonRecognizer(this)
    this
end


function processRelease(this::TouchButtonRecognizer, touchButtonInput::jOverloadType(:TouchButtonInput), deviceId)
        AllBinary.release(this.releaseHelper, touchButtonInput, deviceId)
        local gameKeyEvent = AllBinary.getGameKeyEvent(touchButtonInput)
        AllBinary.fireEvent(this.upGameKeyEventHandler, gameKeyEvent)
        AllBinary.fireEvent(AllBinary.getInstanceForDevice(this.upGameKeyEventHandler, deviceId), gameKeyEvent)
        AllBinary.remove(this.currentlyPressedTouchButtonSingleton, touchButtonInput)
        nothing
end


function releaseTouchButtonInput(this::TouchButtonRecognizer, x, y, deviceId)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local touchButtonInput = this.lastPressedTouchButtonInput
        if AllBinary.contains(this.currentlyPressedTouchButtonSingleton, touchButtonInput)
            this.lastPressedTouchButtonInput = AllBinary.getInstance(BasicTouchInputFactory).NONE
            AllBinary.processRelease(this, touchButtonInput, deviceId)
            return true
        else
            local list = AllBinary.getList(AllBinary.getInstance(TouchButtonFactory))
            local rectangle = nothing
            local point = nothing
            local touchButton = nothing
            let
                local index::Int32 = AllBinary.size(list) - (1 % Int32)
                while index >= (0 % Int32)
                try
                touchButton = (list.objectArray[index + 1])
                rectangle = AllBinary.getRectangle(touchButton)
                point = AllBinary.getPoint(rectangle)
                if AllBinary.isInside(this.rectangleCollisionUtil, AllBinary.getX(point), AllBinary.getY(point), AllBinary.getMaxX(rectangle), AllBinary.getMaxY(rectangle), x, y)
                    touchButtonInput = AllBinary.getTouchButtonInput(touchButton)
                    AllBinary.processRelease(this, touchButtonInput, deviceId)
                    return true
                end
                finally
                    index -= Int32(1)
                end
                end
            end
        end
        return false
        finally
            Base.unlock(jLock)
        end
    end
end


function pressTouchButtonInput(this::TouchButtonRecognizer, x, y, deviceId)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local list = AllBinary.getList(AllBinary.getInstance(TouchButtonFactory))
        local rectangle = nothing
        local point = nothing
        local touchButton = nothing
        local touchButtonInput = nothing
        local gameKeyEvent = nothing
        let
            local index::Int32 = AllBinary.size(list) - (1 % Int32)
            while index >= (0 % Int32)
            try
            touchButton = (list.objectArray[index + 1])
            rectangle = AllBinary.getRectangle(touchButton)
            point = AllBinary.getPoint(rectangle)
            if AllBinary.isInside(this.rectangleCollisionUtil, AllBinary.getX(point), AllBinary.getY(point), AllBinary.getMaxX(rectangle), AllBinary.getMaxY(rectangle), x, y)
                touchButtonInput = AllBinary.getTouchButtonInput(touchButton)
                if !AllBinary.contains(this.currentlyPressedTouchButtonSingleton, touchButtonInput)
                    AllBinary.release(this.releaseHelper, touchButtonInput, deviceId)
                    this.lastPressedTouchButtonInput = touchButtonInput
                    AllBinary.add(this.currentlyPressedTouchButtonSingleton, touchButtonInput)
                    gameKeyEvent = AllBinary.getGameKeyEvent(touchButtonInput)
                    AllBinary.fireEvent(this.downGameKeyEventHandler, gameKeyEvent)
                    AllBinary.fireEvent(AllBinary.getInstanceForDevice(this.downGameKeyEventHandler, deviceId), gameKeyEvent)
                end
                return true
            end
            finally
                index -= Int32(1)
            end
            end
        end
        return false
        finally
            Base.unlock(jLock)
        end
    end
end

