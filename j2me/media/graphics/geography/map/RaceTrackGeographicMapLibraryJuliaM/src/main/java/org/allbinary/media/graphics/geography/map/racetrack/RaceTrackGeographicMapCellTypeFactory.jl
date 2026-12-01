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

# extends GeographicMapCellTypeFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackGeographicMapCellTypeFactory <: JObject
    EMPTY_CELL_TYPE::Any
    EASY_CELL_TYPE::Any
    BOTTOM_LEFT_TURN_ROAD_CELL_TYPE::Any
    BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE::Any
    TOP_LEFT_TURN_ROAD_CELL_TYPE::Any
    TOP_RIGHT_TURN_ROAD_CELL_TYPE::Any
    HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE::Any
    VERTICAL_STRAIGHT_ROAD_CELL_TYPE::Any
    START_LINE_ROAD_CELL_TYPE::Any
    DEFAULT_FINISH_LINE_ROAD_CELL_TYPE::Any
    FINISH_LINE_ROAD_CELL_TYPE::Any
    RaceTrackGeographicMapCellTypeFactory() = new()
end

const RaceTrackGeographicMapCellTypeFactory_instanceCValue = Ref{Any}(nothing)
const RaceTrackGeographicMapCellTypeFactory_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{RaceTrackGeographicMapCellTypeFactory})
    if !RaceTrackGeographicMapCellTypeFactory_instanceCSet[]
        RaceTrackGeographicMapCellTypeFactory_instanceCSet[] = true
        RaceTrackGeographicMapCellTypeFactory_instanceCValue[] = newRaceTrackGeographicMapCellTypeFactory()
    end
    RaceTrackGeographicMapCellTypeFactory_instanceCValue[]
end
function staticSet_instanceC(::Type{RaceTrackGeographicMapCellTypeFactory}, value)
    RaceTrackGeographicMapCellTypeFactory_instanceCSet[] = true
    RaceTrackGeographicMapCellTypeFactory_instanceCValue[] = value
end

function initFieldsRaceTrackGeographicMapCellTypeFactory(this::RaceTrackGeographicMapCellTypeFactory)
    this.EMPTY_CELL_TYPE = nothing
    this.EASY_CELL_TYPE = nothing
    this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = nothing
    this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = nothing
    this.TOP_LEFT_TURN_ROAD_CELL_TYPE = nothing
    this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = nothing
    this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = nothing
    this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = nothing
    this.START_LINE_ROAD_CELL_TYPE = nothing
    this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = nothing
    this.FINISH_LINE_ROAD_CELL_TYPE = nothing
    this.EMPTY_CELL_TYPE = newGeographicMapCellType(Int32(0), -Int32(1))
    this.EASY_CELL_TYPE = this.EMPTY_CELL_TYPE
    
    
    
    
    
    
    
    
    this.FINISH_LINE_ROAD_CELL_TYPE = staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE(GeographicMapCellType)
    nothing
end


function getInstance(::Type{RaceTrackGeographicMapCellTypeFactory})
        return staticGet_instanceC(RaceTrackGeographicMapCellTypeFactory)
end


function initRaceTrackGeographicMapCellTypeFactory(this::RaceTrackGeographicMapCellTypeFactory)
        initGeographicMapCellTypeFactory(this)
        initFieldsRaceTrackGeographicMapCellTypeFactory(this)
        local raceTrackGeographicMapCellTypes = AllBinary.getInstance(RaceTrackGeographicMapCellTypes)
        this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
        this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
        this.TOP_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_LEFT_TURN_ROAD_CELL_TYPE
        this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.TOP_RIGHT_TURN_ROAD_CELL_TYPE
        this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
        this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.VERTICAL_STRAIGHT_ROAD_CELL_TYPE
        this.START_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.START_LINE_ROAD_CELL_TYPE
        this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        nothing
end

function newRaceTrackGeographicMapCellTypeFactory()
    this = RaceTrackGeographicMapCellTypeFactory()
    initRaceTrackGeographicMapCellTypeFactory(this)
    this
end


function getStartType(this::RaceTrackGeographicMapCellTypeFactory)
        return AllBinary.getType(this.START_LINE_ROAD_CELL_TYPE)
end


function getEndType(this::RaceTrackGeographicMapCellTypeFactory)
        return AllBinary.getType(this.FINISH_LINE_ROAD_CELL_TYPE)
end


function getEmptyType(this::RaceTrackGeographicMapCellTypeFactory)
        return AllBinary.getType(this.EMPTY_CELL_TYPE)
end


function isPath(this::RaceTrackGeographicMapCellTypeFactory, cellType)
        if cellType !== this.EMPTY_CELL_TYPE && cellType !== this.EASY_CELL_TYPE
            return true
        end
        return false
end

