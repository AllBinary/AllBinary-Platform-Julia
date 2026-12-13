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
mutable struct NormalRaceTrackGeographicMapCellTypeFactory <: JObject
    NormalRaceTrackGeographicMapCellTypeFactory() = new()
end

const NormalRaceTrackGeographicMapCellTypeFactory_instanceCValue = Ref{Any}(nothing)
const NormalRaceTrackGeographicMapCellTypeFactory_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{NormalRaceTrackGeographicMapCellTypeFactory})
    if !NormalRaceTrackGeographicMapCellTypeFactory_instanceCSet[]
        NormalRaceTrackGeographicMapCellTypeFactory_instanceCSet[] = true
        NormalRaceTrackGeographicMapCellTypeFactory_instanceCValue[] = AllBinary.newNormalRaceTrackGeographicMapCellTypeFactory()
    end
    NormalRaceTrackGeographicMapCellTypeFactory_instanceCValue[]
end
function staticSet_instanceC(::Type{NormalRaceTrackGeographicMapCellTypeFactory}, value)
    NormalRaceTrackGeographicMapCellTypeFactory_instanceCSet[] = true
    NormalRaceTrackGeographicMapCellTypeFactory_instanceCValue[] = value
end

function initFieldsNormalRaceTrackGeographicMapCellTypeFactory(this::NormalRaceTrackGeographicMapCellTypeFactory)
    nothing
end


function getInstance(::Type{NormalRaceTrackGeographicMapCellTypeFactory})
        return staticGet_instanceC(NormalRaceTrackGeographicMapCellTypeFactory)
end


function initNormalRaceTrackGeographicMapCellTypeFactory(this::NormalRaceTrackGeographicMapCellTypeFactory)
        jInitBase(:RaceTrackGeographicMapCellTypeFactory, this)
        initFieldsNormalRaceTrackGeographicMapCellTypeFactory(this)
        this.EMPTY_CELL_TYPE = AllBinary.getInstance(EmptyRaceRaceTrackGeographicMapCellTypeFactory).EMPTY_CELL_TYPE
        this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        nothing
end

function newNormalRaceTrackGeographicMapCellTypeFactory()
    initializeJavaClass(NormalRaceTrackGeographicMapCellTypeFactory)
    this = NormalRaceTrackGeographicMapCellTypeFactory()
    initNormalRaceTrackGeographicMapCellTypeFactory(this)
    this
end

