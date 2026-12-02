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
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-interfaces NullCompleteMotionGestureReceiver CompleteMotionGestureListenerInterface

mutable struct NullCompleteMotionGestureReceiver <: JObject
    logUtil::Any
    NullCompleteMotionGestureReceiver() = new(nothing)
end


function initFieldsNullCompleteMotionGestureReceiver(this::NullCompleteMotionGestureReceiver)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end


function initNullCompleteMotionGestureReceiver(this::NullCompleteMotionGestureReceiver)
        initFieldsNullCompleteMotionGestureReceiver(this)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, "Null Gesture Reciever", this, commonStrings.CONSTRUCTOR)
        nothing
end

function newNullCompleteMotionGestureReceiver()
    initializeJavaClass(NullCompleteMotionGestureReceiver)
    this = NullCompleteMotionGestureReceiver()
    initNullCompleteMotionGestureReceiver(this)
    this
end


function onMotionGestureCompleted(this::NullCompleteMotionGestureReceiver, list::jOverloadType(:BasicArrayList))
        nothing
        nothing
end

