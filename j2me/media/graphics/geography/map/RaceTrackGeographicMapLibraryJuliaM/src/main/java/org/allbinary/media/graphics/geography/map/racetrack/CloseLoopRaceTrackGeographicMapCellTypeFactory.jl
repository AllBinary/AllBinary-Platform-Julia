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

# extends RaceTrackGeographicMapCellTypeFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CloseLoopRaceTrackGeographicMapCellTypeFactory <: JObject
    CloseLoopRaceTrackGeographicMapCellTypeFactory() = new()
end

const CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCValue = Ref{Any}(nothing)
const CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{CloseLoopRaceTrackGeographicMapCellTypeFactory})
    if !CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCSet[]
        CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCSet[] = true
        CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCValue[] = AllBinary.newCloseLoopRaceTrackGeographicMapCellTypeFactory()
    end
    CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCValue[]
end
function staticSet_instanceC(::Type{CloseLoopRaceTrackGeographicMapCellTypeFactory}, value)
    CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCSet[] = true
    CloseLoopRaceTrackGeographicMapCellTypeFactory_instanceCValue[] = value
end

function initFieldsCloseLoopRaceTrackGeographicMapCellTypeFactory(this::CloseLoopRaceTrackGeographicMapCellTypeFactory)
    nothing
end


function getInstance(::Type{CloseLoopRaceTrackGeographicMapCellTypeFactory})
        return staticGet_instanceC(CloseLoopRaceTrackGeographicMapCellTypeFactory)
end


function initCloseLoopRaceTrackGeographicMapCellTypeFactory(this::CloseLoopRaceTrackGeographicMapCellTypeFactory)
        jInitBase(:RaceTrackGeographicMapCellTypeFactory, this)
        initFieldsCloseLoopRaceTrackGeographicMapCellTypeFactory(this)
        this.EMPTY_CELL_TYPE = AllBinary.getInstance(EmptyRaceRaceTrackGeographicMapCellTypeFactory).EMPTY_CELL_TYPE
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE
        this.FINISH_LINE_ROAD_CELL_TYPE = this.START_LINE_ROAD_CELL_TYPE
        nothing
end

function newCloseLoopRaceTrackGeographicMapCellTypeFactory()
    initializeJavaClass(CloseLoopRaceTrackGeographicMapCellTypeFactory)
    this = CloseLoopRaceTrackGeographicMapCellTypeFactory()
    initCloseLoopRaceTrackGeographicMapCellTypeFactory(this)
    this
end

