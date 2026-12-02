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
# package org.allbinary.game.input.motion.action
# java-import org.allbinary.game.input.CompleteMotionGestureInputEvent
# java-import org.allbinary.game.input.CompleteMotionGestureInputEventListener
# java-import org.allbinary.game.input.event.DownGameKeyEventHandler
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.input.event.UpGameKeyEventHandler
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.string.CommonStrings

# extends CompleteMotionGestureInputEventListener: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GameKeyFromMotionGestureEventListener <: JObject
    logUtil::Any
    previousGameKeyEvent::Any
    GameKeyFromMotionGestureEventListener() = new(nothing, nothing)
end


function initFieldsGameKeyFromMotionGestureEventListener(this::GameKeyFromMotionGestureEventListener)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.previousGameKeyEvent = staticGet_NONE(GameKeyEvent)
    nothing
end

function initGameKeyFromMotionGestureEventListener(this::GameKeyFromMotionGestureEventListener)
    jInitBase(:CompleteMotionGestureInputEventListener, this)
    initFieldsGameKeyFromMotionGestureEventListener(this)
end

function newGameKeyFromMotionGestureEventListener()
    this = GameKeyFromMotionGestureEventListener()
    initGameKeyFromMotionGestureEventListener(this)
    this
end


function onEvent(this::GameKeyFromMotionGestureEventListener, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onCompleteMotionGestureInputEvent(this::GameKeyFromMotionGestureEventListener, completeMotionGestureInputEvent::jOverloadType(:CompleteMotionGestureInputEvent))
        try
            local gameKeyCompleteMotionGestureInputEvent = (completeMotionGestureInputEvent)
            local gameKeyEvent = AllBinary.getGameKeyEvent(gameKeyCompleteMotionGestureInputEvent)
            if gameKeyEvent !== this.previousGameKeyEvent
                if this.previousGameKeyEvent !== staticGet_NONE(GameKeyEvent)
                    AllBinary.fireEvent(AllBinary.getInstance(UpGameKeyEventHandler), this.previousGameKeyEvent)
                end
                this.previousGameKeyEvent = gameKeyEvent
                if gameKeyEvent !== nothing && gameKeyEvent !== staticGet_NONE(GameKeyEvent)
                    AllBinary.fireEvent(AllBinary.getInstance(DownGameKeyEventHandler), gameKeyEvent)
                end
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, "onCompleteMotionGestureInputEvent", e)
        end
        nothing
end

