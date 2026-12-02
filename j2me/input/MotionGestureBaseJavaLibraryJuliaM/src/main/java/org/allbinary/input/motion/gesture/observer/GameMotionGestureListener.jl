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
# package org.allbinary.input.motion.gesture.observer
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-interfaces GameMotionGestureListener MotionGestureEventListener

mutable struct GameMotionGestureListener <: JObject
    logUtil::Any
    commonStrings::Any
    motionGestureCollection::Any
    touchGestureCollection::Any
    signed::Any
    GameMotionGestureListener() = new(nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGameMotionGestureListener(this::GameMotionGestureListener)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.motionGestureCollection = AllBinary.newBasicArrayListD()
    this.touchGestureCollection = AllBinary.newBasicArrayListD()
    
    nothing
end


function initGameMotionGestureListener(this::GameMotionGestureListener, signed::jOverloadType(:CompleteMotionGestureListenerInterface))
        initFieldsGameMotionGestureListener(this)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.signed = signed
        nothing
end

function newGameMotionGestureListener(signed::jOverloadType(:CompleteMotionGestureListenerInterface))
    initializeJavaClass(GameMotionGestureListener)
    this = GameMotionGestureListener()
    initGameMotionGestureListener(this, signed)
    this
end


function onEvent(this::GameMotionGestureListener, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, this.commonStrings.NOT_IMPLEMENTED, this)
        nothing
end


function onUpMotionGestureEvent(this::GameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onDownMotionGestureEvent(this::GameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onLeftMotionGestureEvent(this::GameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onRightMotionGestureEvent(this::GameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onDiagonalDownRightMotionGestureEvent(this::GameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onDiagonalDownLeftMotionGestureEvent(this::GameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onDiagonalUpRightMotionGestureEvent(this::GameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onDiagonalUpLeftMotionGestureEvent(this::GameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.onMotionGestureEvent(this, ev)
        nothing
end


function onPressedMotionGestureEvent(this::GameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        AllBinary.add(this.touchGestureCollection, AllBinary.getMotionGesture(ev))
        nothing
end


function released(this::GameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        try
            AllBinary.add(this.touchGestureCollection, AllBinary.getMotionGesture(ev))
            AllBinary.onMotionGestureCompleted(this.signed, this.touchGestureCollection)
            AllBinary.clear(this.touchGestureCollection)
        catch e
            local stringBuffer = AllBinary.newStringMaker()
            AllBinary.append(stringBuffer, this.commonStrings.EXCEPTION_LABEL)
            AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), AllBinary.getMotionGesture(ev)))
            AllBinary.put(this.logUtil, AllBinary.toString(stringBuffer), this, "release", e)
        end
        nothing
end


function onScrolledMotionGestureEvent(this::GameMotionGestureListener, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        nothing
        nothing
end


function onMotionGestureEvent(this::GameMotionGestureListener, ev::jOverloadType(:MotionGestureEvent))
        try
            local motionGestureInput = AllBinary.getMotionGesture(ev)
            if motionGestureInput === AllBinary.getInstance(TouchMotionGestureFactory).PRESSED
                AllBinary.onPressedMotionGestureEvent(this, ev)
            elseif motionGestureInput === AllBinary.getInstance(TouchMotionGestureFactory).RELEASED
                AllBinary.released(this, ev)
            else
                AllBinary.add(this.motionGestureCollection, motionGestureInput)
                AllBinary.onMotionGestureCompleted(this.signed, this.motionGestureCollection)
                AllBinary.clear(this.motionGestureCollection)
                AllBinary.clear(this.touchGestureCollection)
            end
        catch e
            local stringBuffer = AllBinary.newStringMaker()
            AllBinary.append(stringBuffer, this.commonStrings.EXCEPTION_LABEL)
            AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), AllBinary.getMotionGesture(ev)))
            AllBinary.put(this.logUtil, AllBinary.toString(stringBuffer), this, "onMotionGestureEvent", e)
        end
        nothing
end

