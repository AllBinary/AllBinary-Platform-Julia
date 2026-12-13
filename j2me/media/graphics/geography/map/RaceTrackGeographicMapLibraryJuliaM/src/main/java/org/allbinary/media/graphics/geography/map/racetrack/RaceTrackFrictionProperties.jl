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
# java-import org.allbinary.game.physics.friction.FrictionData

mutable struct RaceTrackFrictionProperties <: JObject
    ROAD_FRICTION_NOMINATOR_pRaceTrackFrictionProperties::Int32
    GROUND_FRICTION_NOMINATOR_pRaceTrackFrictionProperties::Int32
    RaceTrackFrictionProperties() = new(Int32(0), Int32(0))
end


function initFieldsRaceTrackFrictionProperties(this::RaceTrackFrictionProperties)
    
    
    nothing
end


function initRaceTrackFrictionProperties(this::RaceTrackFrictionProperties, roadFriction, groundFriction)
        initFieldsRaceTrackFrictionProperties(this)
        this.ROAD_FRICTION_NOMINATOR_pRaceTrackFrictionProperties = AllBinary.getFrictionDenominator(FrictionData) - roadFriction
        this.GROUND_FRICTION_NOMINATOR_pRaceTrackFrictionProperties = AllBinary.getFrictionDenominator(FrictionData) - groundFriction
        nothing
end

function newRaceTrackFrictionProperties(roadFriction, groundFriction)
    initializeJavaClass(RaceTrackFrictionProperties)
    this = RaceTrackFrictionProperties()
    initRaceTrackFrictionProperties(this, roadFriction, groundFriction)
    this
end


function getRoadFrictionNominator(this::RaceTrackFrictionProperties)
        return this.ROAD_FRICTION_NOMINATOR_pRaceTrackFrictionProperties
end


function getGroundFrictionNominator(this::RaceTrackFrictionProperties)
        return this.GROUND_FRICTION_NOMINATOR_pRaceTrackFrictionProperties
end

