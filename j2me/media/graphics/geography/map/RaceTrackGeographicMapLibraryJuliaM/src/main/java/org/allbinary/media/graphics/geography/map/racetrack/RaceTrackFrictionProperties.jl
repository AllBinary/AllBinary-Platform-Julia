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

mutable struct RaceTrackFrictionProperties <: JObject
    ROAD_FRICTION_NOMINATOR::Int32
    GROUND_FRICTION_NOMINATOR::Int32
    RaceTrackFrictionProperties() = new()
end


function initFieldsRaceTrackFrictionProperties(this::RaceTrackFrictionProperties)
    this.ROAD_FRICTION_NOMINATOR = Int32(0)
    this.GROUND_FRICTION_NOMINATOR = Int32(0)
    
    
    nothing
end


function initRaceTrackFrictionProperties(this::RaceTrackFrictionProperties, roadFriction, groundFriction)
        initFieldsRaceTrackFrictionProperties(this)
        this.ROAD_FRICTION_NOMINATOR = AllBinary.getFrictionDenominator(FrictionData) - roadFriction
        this.GROUND_FRICTION_NOMINATOR = AllBinary.getFrictionDenominator(FrictionData) - groundFriction
        nothing
end

function newRaceTrackFrictionProperties(roadFriction, groundFriction)
    this = RaceTrackFrictionProperties()
    initRaceTrackFrictionProperties(this, roadFriction, groundFriction)
    this
end


function getRoadFrictionNominator(this::RaceTrackFrictionProperties)
        return this.ROAD_FRICTION_NOMINATOR
end


function getGroundFrictionNominator(this::RaceTrackFrictionProperties)
        return this.GROUND_FRICTION_NOMINATOR
end

