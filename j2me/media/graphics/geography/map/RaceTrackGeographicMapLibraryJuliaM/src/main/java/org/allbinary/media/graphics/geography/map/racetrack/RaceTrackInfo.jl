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
# package org.allbinary.media.graphics.geography.map.racetrack
# java-import org.allbinary.graphics.color.BasicColor

mutable struct RaceTrackInfo <: JObject
    id_pRaceTrackInfo::Any
    name_pRaceTrackInfo::Any
    raceTrackFrictionProperties_pRaceTrackInfo::Any
    foregroundBasicColor_pRaceTrackInfo::Any
    backgroundBasicColor_pRaceTrackInfo::Any
    qualifyTime_pRaceTrackInfo::Int32
    worstContinuePosition_pRaceTrackInfo::Int32
    totalLaps_pRaceTrackInfo::Int32
    RaceTrackInfo() = new(nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0))
end


function initFieldsRaceTrackInfo(this::RaceTrackInfo)
    
    
    
    
    
    
    
    
    nothing
end


function initRaceTrackInfo(this::RaceTrackInfo, id::jOverloadType(:Integer), name, raceTrackFrictionProperties::jOverloadType(:RaceTrackFrictionProperties), foregroundBasicColor::jOverloadType(:BasicColor), backgroundBasicColor::jOverloadType(:BasicColor), qualifyTime, worstContinuePosition, totalLaps)
        initFieldsRaceTrackInfo(this)
        this.id_pRaceTrackInfo = id
        this.name_pRaceTrackInfo = name
        this.raceTrackFrictionProperties_pRaceTrackInfo = raceTrackFrictionProperties
        this.backgroundBasicColor_pRaceTrackInfo = backgroundBasicColor
        this.foregroundBasicColor_pRaceTrackInfo = foregroundBasicColor
        this.qualifyTime_pRaceTrackInfo = qualifyTime
        this.worstContinuePosition_pRaceTrackInfo = worstContinuePosition
        this.totalLaps_pRaceTrackInfo = totalLaps
        nothing
end

function newRaceTrackInfo(id::jOverloadType(:Integer), name, raceTrackFrictionProperties::jOverloadType(:RaceTrackFrictionProperties), foregroundBasicColor::jOverloadType(:BasicColor), backgroundBasicColor::jOverloadType(:BasicColor), qualifyTime, worstContinuePosition, totalLaps)
    initializeJavaClass(RaceTrackInfo)
    this = RaceTrackInfo()
    initRaceTrackInfo(this, id, name, raceTrackFrictionProperties, foregroundBasicColor, backgroundBasicColor, qualifyTime, worstContinuePosition, totalLaps)
    this
end


function getId(this::RaceTrackInfo)
        return this.id_pRaceTrackInfo
end


function setId(this::RaceTrackInfo, id::jOverloadType(:Integer))
        this.id_pRaceTrackInfo = id
        nothing
end


function getName(this::RaceTrackInfo)
        return this.name_pRaceTrackInfo
end


function setName(this::RaceTrackInfo, name)
        this.name_pRaceTrackInfo = name
        nothing
end


function getQualifyTime(this::RaceTrackInfo)
        return this.qualifyTime_pRaceTrackInfo
end


function setQualifyTime(this::RaceTrackInfo, qualifyTime)
        this.qualifyTime_pRaceTrackInfo = qualifyTime
        nothing
end


function getWorstContinuePosition(this::RaceTrackInfo)
        return this.worstContinuePosition_pRaceTrackInfo
end


function setWorstContinuePosition(this::RaceTrackInfo, worstContinuePosition)
        this.worstContinuePosition_pRaceTrackInfo = worstContinuePosition
        nothing
end


function getTotalLaps(this::RaceTrackInfo)
        return this.totalLaps_pRaceTrackInfo
end


function setTotalLaps(this::RaceTrackInfo, totalLaps)
        this.totalLaps_pRaceTrackInfo = totalLaps
        nothing
end


function getForegroundBasicColor(this::RaceTrackInfo)
        return this.foregroundBasicColor_pRaceTrackInfo
end


function setForegroundBasicColor(this::RaceTrackInfo, foregroundBasicColor::jOverloadType(:BasicColor))
        this.foregroundBasicColor_pRaceTrackInfo = foregroundBasicColor
        nothing
end


function getBackgroundBasicColor(this::RaceTrackInfo)
        return this.backgroundBasicColor_pRaceTrackInfo
end


function setBackgroundBasicColor(this::RaceTrackInfo, backgroundBasicColor::jOverloadType(:BasicColor))
        this.backgroundBasicColor_pRaceTrackInfo = backgroundBasicColor
        nothing
end


function getRaceTrackFrictionProperties(this::RaceTrackInfo)
        return this.raceTrackFrictionProperties_pRaceTrackInfo
end


function setRaceTrackFrictionProperties(this::RaceTrackInfo, raceTrackFrictionProperties::jOverloadType(:RaceTrackFrictionProperties))
        this.raceTrackFrictionProperties_pRaceTrackInfo = raceTrackFrictionProperties
        nothing
end

