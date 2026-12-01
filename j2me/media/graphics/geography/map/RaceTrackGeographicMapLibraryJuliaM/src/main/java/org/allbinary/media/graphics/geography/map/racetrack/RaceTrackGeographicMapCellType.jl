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

# extends GeographicMapCellType: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackGeographicMapCellType <: JObject
    name::Any
    travelCost::Int32
    RaceTrackGeographicMapCellType() = new()
end


function initFieldsRaceTrackGeographicMapCellType(this::RaceTrackGeographicMapCellType)
    this.name = nothing
    this.travelCost = Int32(0)
    
    
    nothing
end


function initRaceTrackGeographicMapCellType(this::RaceTrackGeographicMapCellType, name, type_, travelCost, reset)
        initGeographicMapCellType(this, type_, reset)
        initFieldsRaceTrackGeographicMapCellType(this)
        this.name = name
        this.travelCost = travelCost
        nothing
end

function newRaceTrackGeographicMapCellType(name, type_, travelCost, reset)
    this = RaceTrackGeographicMapCellType()
    initRaceTrackGeographicMapCellType(this, name, type_, travelCost, reset)
    this
end


function getTravelCost(this::RaceTrackGeographicMapCellType)
        return this.travelCost
end

