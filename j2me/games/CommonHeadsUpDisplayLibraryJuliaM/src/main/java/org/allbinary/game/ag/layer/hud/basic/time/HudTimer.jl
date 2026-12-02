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
# package org.allbinary.game.ag.layer.hud.basic.time
# java-import org.allbinary.logic.math.PrimitiveLongSingleton
# java-import org.allbinary.logic.math.PrimitiveLongUtil
# java-import org.allbinary.time.GameTickTimeDelayHelper
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory

mutable struct HudTimer <: JObject
    startTime::Int64
    hundredthTime::Int64
    maxTime::Int64
    modifier::Int64
    hundrethsString::Any
    totalDigits::Int32
    primitiveLongUtil::Any
    MAX::Any
    gameTickTimeDelayHelper::Any
    HudTimer() = new(Int64(0), Int64(0), Int64(0), Int64(0), nothing, Int32(0), nothing, nothing, nothing)
end


function initFieldsHudTimer(this::HudTimer)
    this.startTime = jNarrow(Int64, -(1 % Int32))
    
    
    
    this.hundrethsString = AllBinary.getInstance(PrimitiveLongSingleton).ZERO
    this.totalDigits = (1 % Int32)
    
    this.MAX = UInt16[UInt16('L'), UInt16('O'), UInt16('L')]
    this.gameTickTimeDelayHelper = AllBinary.getInstance(GameTickTimeDelayHelperFactory)
    nothing
end


function initHudTimer(this::HudTimer, maxTime)
        initFieldsHudTimer(this)
        this.primitiveLongUtil = AllBinary.createPowerOfTen(PrimitiveLongUtil, maxTime)
        this.maxTime = jNarrow(Int64, maxTime)
        nothing
end

function newHudTimer(maxTime)
    initializeJavaClass(HudTimer)
    this = HudTimer()
    initHudTimer(this, maxTime)
    this
end


function start(this::HudTimer)
        this.hundredthTime = Int64(0)
        this.startTime = this.gameTickTimeDelayHelper.startTime
        nothing
end


function get(this::HudTimer)
        return this.hundredthTime
end


function update(this::HudTimer)
        local lastLowerTime::Int64 = this.hundredthTime
        local currentTime::Int64 = ((jAdd(this.modifier, this.gameTickTimeDelayHelper.startTime)) - this.startTime)
        if currentTime < Int64(0)
            currentTime = Int64(0)
        end
        this.hundredthTime = jDivide(currentTime, Int64(100))
        if this.hundredthTime >= this.maxTime
            if this.startTime > Int64(0)
                this.hundrethsString = this.MAX
            end
        elseif lastLowerTime != this.hundredthTime
            this.hundrethsString = AllBinary.getCharArray(this.primitiveLongUtil, jNarrow(Int32, this.hundredthTime))
            this.totalDigits = AllBinary.getCurrentTotalDigits(this.primitiveLongUtil)
        end
        nothing
end


function reduce(this::HudTimer, value)
        this.modifier -= jNarrow(Int64, value)
        nothing
end


function add(this::HudTimer, value)
        this.modifier += jNarrow(Int64, value)
        nothing
end


function getTimeChars(this::HudTimer)
        return this.hundrethsString
end


function getCurrentTotalDigits(this::HudTimer)
        return this.totalDigits
end

