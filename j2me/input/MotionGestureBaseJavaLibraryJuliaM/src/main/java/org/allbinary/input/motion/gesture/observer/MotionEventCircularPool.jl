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
# java-import org.allbinary.game.input.InputFactory
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.logic.util.event.AllBinaryEventCircularPool

mutable struct MotionEventCircularPool <: JObject
    MIN::Int32
    eventPool::Any
    MotionEventCircularPool() = new(Int32(0), nothing)
end


function initFieldsMotionEventCircularPool(this::MotionEventCircularPool)
    this.MIN = AllBinary.getId(AllBinary.getInstance(TouchMotionGestureFactory).LAST_MOTION)
    this.eventPool = AllBinary.newAllBinaryEventCircularPool((AllBinary.getInstance(InputFactory).MAX - (1 % Int32)) - this.MIN)
    nothing
end


function createPool(::Type{MotionEventCircularPool}, id)
        return AllBinary.newMotionEventCircularPool(id)
end


function initMotionEventCircularPool(this::MotionEventCircularPool, id)
        initFieldsMotionEventCircularPool(this)
        AllBinary.initAllBinaryEventCircularPool(this.eventPool, AllBinary.newMotionEventFactory(this.eventPool, id))
        nothing
end

function newMotionEventCircularPool(id)
    initializeJavaClass(MotionEventCircularPool)
    this = MotionEventCircularPool()
    initMotionEventCircularPool(this, id)
    this
end


function getInstance(this::MotionEventCircularPool, motionGestureInput::jOverloadType(:MotionGestureInput))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        return (AllBinary.getInstance(this.eventPool, AllBinary.getId(motionGestureInput) - this.MIN))
        finally
            Base.unlock(jLock)
        end
    end
end

