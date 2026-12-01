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
# package org.allbinary.game.layer.hud

mutable struct LapInfo <: JObject
    numberOfLaps::Int32
    totalLaps::Int32
    LapInfo() = new()
end

const LapInfo_NULL_LAP_INFOValue = Ref{Any}(nothing)
const LapInfo_NULL_LAP_INFOSet = Ref(false)
function staticGet_NULL_LAP_INFO(::Type{LapInfo})
    if !LapInfo_NULL_LAP_INFOSet[]
        LapInfo_NULL_LAP_INFOSet[] = true
        LapInfo_NULL_LAP_INFOValue[] = newLapInfo(-Int32(1))
    end
    LapInfo_NULL_LAP_INFOValue[]
end
function staticSet_NULL_LAP_INFO(::Type{LapInfo}, value)
    LapInfo_NULL_LAP_INFOSet[] = true
    LapInfo_NULL_LAP_INFOValue[] = value
end

function initFieldsLapInfo(this::LapInfo)
    this.numberOfLaps = Int32(0)
    this.totalLaps = Int32(0)
    
    
    nothing
end


function initLapInfo(this::LapInfo, totalLaps)
        initFieldsLapInfo(this)
        this.totalLaps = totalLaps
        this.numberOfLaps = Int32(1)
        nothing
end

function newLapInfo(totalLaps)
    this = LapInfo()
    initLapInfo(this, totalLaps)
    this
end


function add(this::LapInfo)
        this.numberOfLaps += Int32(1)
        nothing
end


function getCurrentLap(this::LapInfo)
        return this.numberOfLaps
end


function getTotalLaps(this::LapInfo)
        return this.totalLaps
end


function isDone(this::LapInfo)
        if this.numberOfLaps >= this.totalLaps
            return true
        end
        return false
end


function toString(this::LapInfo)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "isDone: ")
        AllBinary.appendboolean(stringBuffer, AllBinary.isDone(this))
        AllBinary.append(stringBuffer, " CurrentLap: ")
        AllBinary.appendint(stringBuffer, AllBinary.getCurrentLap(this))
        AllBinary.append(stringBuffer, " Total Laps: ")
        AllBinary.appendint(stringBuffer, AllBinary.getTotalLaps(this))
        return AllBinary.toString(stringBuffer)
end

