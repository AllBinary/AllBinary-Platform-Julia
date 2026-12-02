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
# java-import org.allbinary.game.input.CompleteMotionGestureInputEventHandler
# java-import org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent
# java-import org.allbinary.game.input.motion.action.GameKeyFromMotionGestureEventListener
# java-import org.allbinary.input.motion.gesture.MotionGestureToMotionGestureActionAssociation
# java-import org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration
# java-import org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-interfaces ResolveCompleteMotionGestureListener CompleteMotionGestureListenerInterface

mutable struct ResolveCompleteMotionGestureListener <: JObject
    logUtil::Any
    ResolveCompleteMotionGestureListener() = new(nothing)
end


function initFieldsResolveCompleteMotionGestureListener(this::ResolveCompleteMotionGestureListener)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end


function initResolveCompleteMotionGestureListener(this::ResolveCompleteMotionGestureListener)
        initFieldsResolveCompleteMotionGestureListener(this)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, "MotionGesture to CompleteMotionGesture Reciever", this, commonStrings.CONSTRUCTOR)
        AllBinary.addListener(AllBinary.getInstance(CompleteMotionGestureInputEventHandler), AllBinary.newGameKeyFromMotionGestureEventListener())
        nothing
end

function newResolveCompleteMotionGestureListener()
    initializeJavaClass(ResolveCompleteMotionGestureListener)
    this = ResolveCompleteMotionGestureListener()
    initResolveCompleteMotionGestureListener(this)
    this
end


function onMotionGestureCompleted(this::ResolveCompleteMotionGestureListener, list::jOverloadType(:BasicArrayList))
        local configuration = AllBinary.getInstance(MotionGestureConfigurationFactory)
        local commandActionsList = AllBinary.getAssociateCommandActionsList(configuration)
        local size::Int32 = AllBinary.size(commandActionsList)
        let
            local index::Int32 = size - (1 % Int32)
            while index >= (0 % Int32)
            try
            local association = (commandActionsList.objectArray[index + 1])
            if AllBinary.isMotionGestureArrayEquals(association, list) == true
                local completeMotionGestureInputEvent = (AllBinary.getCommandAction(association))
                AllBinary.fireEvent(AllBinary.getInstance(CompleteMotionGestureInputEventHandler), completeMotionGestureInputEvent)
                break
            end
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end

