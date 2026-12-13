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
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory

mutable struct RaceTrackRoadsGeographicMapCellHistoryFactory <: JObject
    RaceTrackRoadsGeographicMapCellHistoryFactory() = new()
end

const RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistoryValue = Ref{Any}(nothing)
const RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistorySet = Ref(false)
function staticGet_geographicMapCellHistory(::Type{RaceTrackRoadsGeographicMapCellHistoryFactory})
    if !RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistorySet[]
        RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistorySet[] = true
        RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistoryValue[] = AllBinary.newGeographicMapCellHistory()
    end
    RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistoryValue[]
end
function staticSet_geographicMapCellHistory(::Type{RaceTrackRoadsGeographicMapCellHistoryFactory}, value)
    RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistorySet[] = true
    RaceTrackRoadsGeographicMapCellHistoryFactory_geographicMapCellHistoryValue[] = value
end

function initFieldsRaceTrackRoadsGeographicMapCellHistoryFactory(this::RaceTrackRoadsGeographicMapCellHistoryFactory)
    nothing
end


function initRaceTrackRoadsGeographicMapCellHistoryFactory(this::RaceTrackRoadsGeographicMapCellHistoryFactory)
        initFieldsRaceTrackRoadsGeographicMapCellHistoryFactory(this)
        nothing
        nothing
end

function newRaceTrackRoadsGeographicMapCellHistoryFactory()
    initializeJavaClass(RaceTrackRoadsGeographicMapCellHistoryFactory)
    this = RaceTrackRoadsGeographicMapCellHistoryFactory()
    initRaceTrackRoadsGeographicMapCellHistoryFactory(this)
    this
end


function getInstance(::Type{RaceTrackRoadsGeographicMapCellHistoryFactory})
        return staticGet_geographicMapCellHistory(RaceTrackRoadsGeographicMapCellHistoryFactory)
end

