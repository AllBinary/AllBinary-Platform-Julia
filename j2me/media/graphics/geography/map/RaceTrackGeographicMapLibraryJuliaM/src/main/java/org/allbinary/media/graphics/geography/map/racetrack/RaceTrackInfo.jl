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

mutable struct RaceTrackInfo <: JObject
    id::Any
    name::Any
    raceTrackFrictionProperties::Any
    foregroundBasicColor::Any
    backgroundBasicColor::Any
    qualifyTime::Int32
    worstContinuePosition::Int32
    totalLaps::Int32
    RaceTrackInfo() = new()
end


function initFieldsRaceTrackInfo(this::RaceTrackInfo)
    this.id = nothing
    this.name = nothing
    this.raceTrackFrictionProperties = nothing
    this.foregroundBasicColor = nothing
    this.backgroundBasicColor = nothing
    this.qualifyTime = Int32(0)
    this.worstContinuePosition = Int32(0)
    this.totalLaps = Int32(0)
    
    
    
    
    
    
    
    
    nothing
end


function initRaceTrackInfo(this::RaceTrackInfo, id, name, raceTrackFrictionProperties, foregroundBasicColor, backgroundBasicColor, qualifyTime, worstContinuePosition, totalLaps)
        initFieldsRaceTrackInfo(this)
        this.id = id
        this.name = name
        this.raceTrackFrictionProperties = raceTrackFrictionProperties
        this.backgroundBasicColor = backgroundBasicColor
        this.foregroundBasicColor = foregroundBasicColor
        this.qualifyTime = qualifyTime
        this.worstContinuePosition = worstContinuePosition
        this.totalLaps = totalLaps
        nothing
end

function newRaceTrackInfo(id, name, raceTrackFrictionProperties, foregroundBasicColor, backgroundBasicColor, qualifyTime, worstContinuePosition, totalLaps)
    this = RaceTrackInfo()
    initRaceTrackInfo(this, id, name, raceTrackFrictionProperties, foregroundBasicColor, backgroundBasicColor, qualifyTime, worstContinuePosition, totalLaps)
    this
end


function getId(this::RaceTrackInfo)
        return this.id
end


function setId(this::RaceTrackInfo, id)
        this.id = id
        nothing
end


function getName(this::RaceTrackInfo)
        return this.name
end


function setName(this::RaceTrackInfo, name)
        this.name = name
        nothing
end


function getQualifyTime(this::RaceTrackInfo)
        return this.qualifyTime
end


function setQualifyTime(this::RaceTrackInfo, qualifyTime)
        this.qualifyTime = qualifyTime
        nothing
end


function getWorstContinuePosition(this::RaceTrackInfo)
        return this.worstContinuePosition
end


function setWorstContinuePosition(this::RaceTrackInfo, worstContinuePosition)
        this.worstContinuePosition = worstContinuePosition
        nothing
end


function getTotalLaps(this::RaceTrackInfo)
        return this.totalLaps
end


function setTotalLaps(this::RaceTrackInfo, totalLaps)
        this.totalLaps = totalLaps
        nothing
end


function getForegroundBasicColor(this::RaceTrackInfo)
        return this.foregroundBasicColor
end


function setForegroundBasicColor(this::RaceTrackInfo, foregroundBasicColor)
        this.foregroundBasicColor = foregroundBasicColor
        nothing
end


function getBackgroundBasicColor(this::RaceTrackInfo)
        return this.backgroundBasicColor
end


function setBackgroundBasicColor(this::RaceTrackInfo, backgroundBasicColor)
        this.backgroundBasicColor = backgroundBasicColor
        nothing
end


function getRaceTrackFrictionProperties(this::RaceTrackInfo)
        return this.raceTrackFrictionProperties
end


function setRaceTrackFrictionProperties(this::RaceTrackInfo, raceTrackFrictionProperties)
        this.raceTrackFrictionProperties = raceTrackFrictionProperties
        nothing
end

