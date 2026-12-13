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

mutable struct RaceTrackGeographicMapCellTypes <: JObject
    BOTTOM_LEFT_TURN_ROAD_CELL_TYPE::Any
    BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE::Any
    TOP_LEFT_TURN_ROAD_CELL_TYPE::Any
    TOP_RIGHT_TURN_ROAD_CELL_TYPE::Any
    HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE::Any
    VERTICAL_STRAIGHT_ROAD_CELL_TYPE::Any
    START_LINE_ROAD_CELL_TYPE::Any
    DEFAULT_FINISH_LINE_ROAD_CELL_TYPE::Any
    RaceTrackGeographicMapCellTypes() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const RaceTrackGeographicMapCellTypes_instanceValue = Ref{Any}(nothing)
const RaceTrackGeographicMapCellTypes_instanceSet = Ref(false)
function staticGet_instance(::Type{RaceTrackGeographicMapCellTypes})
    if !RaceTrackGeographicMapCellTypes_instanceSet[]
        RaceTrackGeographicMapCellTypes_instanceSet[] = true
        RaceTrackGeographicMapCellTypes_instanceValue[] = AllBinary.newRaceTrackGeographicMapCellTypes()
    end
    RaceTrackGeographicMapCellTypes_instanceValue[]
end
function staticSet_instance(::Type{RaceTrackGeographicMapCellTypes}, value)
    RaceTrackGeographicMapCellTypes_instanceSet[] = true
    RaceTrackGeographicMapCellTypes_instanceValue[] = value
end

function initFieldsRaceTrackGeographicMapCellTypes(this::RaceTrackGeographicMapCellTypes)
    
    
    
    
    
    
    
    
    nothing
end


function getInstance(::Type{RaceTrackGeographicMapCellTypes})
        return staticGet_instance(RaceTrackGeographicMapCellTypes)
end


function initRaceTrackGeographicMapCellTypes(this::RaceTrackGeographicMapCellTypes)
        initFieldsRaceTrackGeographicMapCellTypes(this)
        this.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = AllBinary.newRaceTrackGeographicMapCellType("Bottom Left Turn", (1 % Int32), (1 % Int32), (0 % Int32))
        this.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = AllBinary.newRaceTrackGeographicMapCellType("Bottom Right Turn", (2 % Int32), (1 % Int32), (0 % Int32))
        this.TOP_LEFT_TURN_ROAD_CELL_TYPE = AllBinary.newRaceTrackGeographicMapCellType("Top Left Turn", (3 % Int32), (1 % Int32), (0 % Int32))
        this.TOP_RIGHT_TURN_ROAD_CELL_TYPE = AllBinary.newRaceTrackGeographicMapCellType("Top Right Turne", (4 % Int32), (1 % Int32), (0 % Int32))
        this.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = AllBinary.newRaceTrackGeographicMapCellType("Horizontal Straight", (5 % Int32), (1 % Int32), (0 % Int32))
        this.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = AllBinary.newRaceTrackGeographicMapCellType("Vertical Straight", (6 % Int32), (1 % Int32), (0 % Int32))
        this.START_LINE_ROAD_CELL_TYPE = AllBinary.newRaceTrackGeographicMapCellType("Start Line", (7 % Int32), (1 % Int32), (0 % Int32))
        this.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = AllBinary.newRaceTrackGeographicMapCellType("Finish Line", (8 % Int32), (1 % Int32), (0 % Int32))
        nothing
end

function newRaceTrackGeographicMapCellTypes()
    initializeJavaClass(RaceTrackGeographicMapCellTypes)
    this = RaceTrackGeographicMapCellTypes()
    initRaceTrackGeographicMapCellTypes(this)
    this
end

