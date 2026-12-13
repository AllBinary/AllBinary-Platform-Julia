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
# package org.allbinary.game.ag.ai.scroller
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.game.ai.BasicAI
# java-import org.allbinary.game.input.GameInput
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.time.TimeDelayHelper

# extends BasicAI: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TimedFireAI <: JObject
    maxFireDelayTimeHelper::Any
    delay_pTimedFireAI::Int32
    TimedFireAI() = new(nothing, Int32(0))
end

const TimedFireAI_TIMEValue = Ref{Any}(nothing)
const TimedFireAI_TIMESet = Ref(false)
function staticGet_TIME(::Type{TimedFireAI})
    if !TimedFireAI_TIMESet[]
        TimedFireAI_TIMESet[] = true
        TimedFireAI_TIMEValue[] = AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), (1 % Int32))
    end
    TimedFireAI_TIMEValue[]
end
function staticSet_TIME(::Type{TimedFireAI}, value)
    TimedFireAI_TIMESet[] = true
    TimedFireAI_TIMEValue[] = value
end

function initFieldsTimedFireAI(this::TimedFireAI)
    this.maxFireDelayTimeHelper = AllBinary.newTimeDelayHelper((0 % Int32))
    
    nothing
end


function initTimedFireAI(this::TimedFireAI, delay, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
        jInitBase(:BasicAI, this, ownerLayerInterface, gameInput)
        initFieldsTimedFireAI(this)
        this.delay_pTimedFireAI = delay
        nothing
end

function newTimedFireAI(delay, ownerLayerInterface::jOverloadType(:AllBinaryLayer), gameInput::jOverloadType(:GameInput))
    initializeJavaClass(TimedFireAI)
    this = TimedFireAI()
    initTimedFireAI(this, delay, ownerLayerInterface, gameInput)
    this
end


function processAI(this::TimedFireAI, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        local timeFiredInterface = (AllBinary.getOwnerLayerInterface(this))
        if AllBinary.isTime(this.maxFireDelayTimeHelper, AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime) && jAdd(AllBinary.getLastFireTime(timeFiredInterface), this.maxFireDelayTimeHelper.delay) < AllBinary.getStartTime(this.maxFireDelayTimeHelper)
            jSuperInvoke(AllBinary.processKeyAI, BasicAI, this, staticGet_KEY_NUM1(Canvas))
            this.maxFireDelayTimeHelper.delay = this.delay_pTimedFireAI
        end
        nothing
end

