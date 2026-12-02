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
# package org.allbinary.game.input.mapping
# java-import org.allbinary.game.input.mapping.event.InputMappingEvent
# java-import org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface
# java-import org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory
# java-import org.allbinary.input.motion.button.BasicTouchInputFactory
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventStrings
# java-interfaces MotionInputMappingEventListener InputMappingEventListenerInterface

mutable struct MotionInputMappingEventListener <: JObject
    MotionInputMappingEventListener() = new()
end


function initFieldsMotionInputMappingEventListener(this::MotionInputMappingEventListener)
    nothing
end

function initMotionInputMappingEventListener(this::MotionInputMappingEventListener)
    initFieldsMotionInputMappingEventListener(this)
end

function newMotionInputMappingEventListener()
    this = MotionInputMappingEventListener()
    initMotionInputMappingEventListener(this)
    this
end


function onEvent(this::MotionInputMappingEventListener, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onInputMappingEvent(this::MotionInputMappingEventListener, inputMappingEvent::jOverloadType(:InputMappingEvent))
        AllBinary.updateAll(AllBinary.getInstance(GameKeyCompleteMotionGestureInputEventFactory))
        AllBinary.updateAll(AllBinary.getInstance(BasicTouchInputFactory), AllBinary.getInputToGameKeyMapping(inputMappingEvent))
        nothing
end

