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
mutable struct EmptyRaceRaceTrackGeographicMapCellTypeFactory <: JObject
    EmptyRaceRaceTrackGeographicMapCellTypeFactory() = new()
end

const EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCValue = Ref{Any}(nothing)
const EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{EmptyRaceRaceTrackGeographicMapCellTypeFactory})
    if !EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCSet[]
        EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCSet[] = true
        EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCValue[] = newEmptyRaceRaceTrackGeographicMapCellTypeFactory()
    end
    EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCValue[]
end
function staticSet_instanceC(::Type{EmptyRaceRaceTrackGeographicMapCellTypeFactory}, value)
    EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCSet[] = true
    EmptyRaceRaceTrackGeographicMapCellTypeFactory_instanceCValue[] = value
end

function initFieldsEmptyRaceRaceTrackGeographicMapCellTypeFactory(this::EmptyRaceRaceTrackGeographicMapCellTypeFactory)
    nothing
end


function getInstance(::Type{EmptyRaceRaceTrackGeographicMapCellTypeFactory})
        return staticGet_instanceC(EmptyRaceRaceTrackGeographicMapCellTypeFactory)
end


function initEmptyRaceRaceTrackGeographicMapCellTypeFactory(this::EmptyRaceRaceTrackGeographicMapCellTypeFactory)
        initRaceTrackGeographicMapCellTypeFactory(this)
        initFieldsEmptyRaceRaceTrackGeographicMapCellTypeFactory(this)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        this.EMPTY_CELL_TYPE = newRaceTrackGeographicMapCellType(commonStrings.EMPTY, Int32(0), AllBinary.getInstance(PathFindingNodeCostInfoData).MAX_NODE_COST, Int32(1))
        this.EASY_CELL_TYPE = newRaceTrackGeographicMapCellType("Easy", Int32(19), Int32(1), Int32(0))
        this.FINISH_LINE_ROAD_CELL_TYPE = this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        nothing
end

function newEmptyRaceRaceTrackGeographicMapCellTypeFactory()
    this = EmptyRaceRaceTrackGeographicMapCellTypeFactory()
    initEmptyRaceRaceTrackGeographicMapCellTypeFactory(this)
    this
end

