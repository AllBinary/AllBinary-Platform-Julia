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
# java-import org.allbinary.logic.string.StringMaker

mutable struct LapInfo <: JObject
    numberOfLaps_pLapInfo::Int32
    totalLaps_pLapInfo::Int32
    LapInfo() = new(Int32(0), Int32(0))
end

const LapInfo_NULL_LAP_INFOValue = Ref{Any}(nothing)
const LapInfo_NULL_LAP_INFOSet = Ref(false)
function staticGet_NULL_LAP_INFO(::Type{LapInfo})
    if !LapInfo_NULL_LAP_INFOSet[]
        LapInfo_NULL_LAP_INFOSet[] = true
        LapInfo_NULL_LAP_INFOValue[] = AllBinary.newLapInfo(-(1 % Int32))
    end
    LapInfo_NULL_LAP_INFOValue[]
end
function staticSet_NULL_LAP_INFO(::Type{LapInfo}, value)
    LapInfo_NULL_LAP_INFOSet[] = true
    LapInfo_NULL_LAP_INFOValue[] = value
end

function initFieldsLapInfo(this::LapInfo)
    
    
    nothing
end


function initLapInfo(this::LapInfo, totalLaps)
        initFieldsLapInfo(this)
        this.totalLaps_pLapInfo = totalLaps
        this.numberOfLaps_pLapInfo = (1 % Int32)
        nothing
end

function newLapInfo(totalLaps)
    initializeJavaClass(LapInfo)
    this = LapInfo()
    initLapInfo(this, totalLaps)
    this
end


function add(this::LapInfo)
        this.numberOfLaps_pLapInfo += Int32(1)
        nothing
end


function getCurrentLap(this::LapInfo)
        return this.numberOfLaps_pLapInfo
end


function getTotalLaps(this::LapInfo)
        return this.totalLaps_pLapInfo
end


function isDone(this::LapInfo)
        if this.numberOfLaps_pLapInfo >= this.totalLaps_pLapInfo
            return true
        end
        return false
end


function toString(this::LapInfo)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "isDone: ")
        AllBinary.appendboolean(stringBuffer, AllBinary.isDone(this))
        AllBinary.append(stringBuffer, " CurrentLap: ")
        AllBinary.appendint(stringBuffer, AllBinary.getCurrentLap(this))
        AllBinary.append(stringBuffer, " Total Laps: ")
        AllBinary.appendint(stringBuffer, AllBinary.getTotalLaps(this))
        return AllBinary.toString(stringBuffer)
end

