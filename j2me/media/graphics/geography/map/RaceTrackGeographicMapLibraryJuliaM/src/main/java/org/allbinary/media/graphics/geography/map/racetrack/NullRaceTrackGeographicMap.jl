#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack

mutable struct NullRaceTrackGeographicMap <: JObject
    NullRaceTrackGeographicMap() = new()
end

const NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPValue = Ref{Any}(nothing)
const NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPSet = Ref(false)
function staticGet_NULL_RACE_TRACK_GEOGRAPHIC_MAP(::Type{NullRaceTrackGeographicMap})
    if !NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPSet[]
        NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPSet[] = true
        NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPValue[] = newNullRaceTrackGeographicMap()
    end
    NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPValue[]
end
function staticSet_NULL_RACE_TRACK_GEOGRAPHIC_MAP(::Type{NullRaceTrackGeographicMap}, value)
    NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPSet[] = true
    NullRaceTrackGeographicMap_NULL_RACE_TRACK_GEOGRAPHIC_MAPValue[] = value
end

function initFieldsNullRaceTrackGeographicMap(this::NullRaceTrackGeographicMap)
    nothing
end

function initNullRaceTrackGeographicMap(this::NullRaceTrackGeographicMap)
    initFieldsNullRaceTrackGeographicMap(this)
end

function newNullRaceTrackGeographicMap()
    this = NullRaceTrackGeographicMap()
    initNullRaceTrackGeographicMap(this)
    this
end


function getId(this::NullRaceTrackGeographicMap)
        throw(jNewException("RuntimeException", ""))
end


function getName(this::NullRaceTrackGeographicMap)
        throw(jNewException("RuntimeException", ""))
end


function reset(this::NullRaceTrackGeographicMap)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getAllBinaryTiledLayer(this::NullRaceTrackGeographicMap)
        throw(jNewException("RuntimeException", ""))
end


function getCellPositionsAt(this::NullRaceTrackGeographicMap, layer, currentCellPositionArray, cellPositionArray)
        throw(jNewException("RuntimeException", ""))
end


function getCellPositionAtXY(this::NullRaceTrackGeographicMap, x, y)
        throw(jNewException("RuntimeException", ""))
end


function getCellPositionAtXYNoThrow(this::NullRaceTrackGeographicMap, x, y)
        throw(jNewException("RuntimeException", ""))
end


function getCellTypeFromMapCellTypeInt(this::NullRaceTrackGeographicMap, cellTypeId)
        throw(jNewException("RuntimeException", ""))
end


function getCellTypeAtXY(this::NullRaceTrackGeographicMap, x, y)
        throw(jNewException("RuntimeException", ""))
end


function getCellTypeAt(this::NullRaceTrackGeographicMap, geographicMapCellPosition)
        throw(jNewException("RuntimeException", ""))
end


function getGeographicMapCellPositionFactory(this::NullRaceTrackGeographicMap)
        throw(jNewException("RuntimeException", ""))
end


function getGeographicMapCellPositionFactoryInterface(this::NullRaceTrackGeographicMap)
        throw(jNewException("RuntimeException", ""))
end


function getForegroundBasicColor(this::NullRaceTrackGeographicMap)
        throw(jNewException("RuntimeException", ""))
end


function getBackgroundBasicColor(this::NullRaceTrackGeographicMap)
        throw(jNewException("RuntimeException", ""))
end


function getRaceTrackInfo(this::NullRaceTrackGeographicMap)
        throw(jNewException("RuntimeException", ""))
end


function setRaceTrackInfo(this::NullRaceTrackGeographicMap, aRaceTrackInfo)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getRaceTrackData(this::NullRaceTrackGeographicMap)
        throw(jNewException("RuntimeException", ""))
end


function setRaceTrackData(this::NullRaceTrackGeographicMap, raceTrackData)
        throw(jNewException("RuntimeException", ""))
        nothing
end

