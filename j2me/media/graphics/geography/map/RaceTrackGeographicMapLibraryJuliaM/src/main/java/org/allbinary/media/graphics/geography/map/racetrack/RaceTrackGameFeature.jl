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
# java-import org.allbinary.game.configuration.feature.GameFeature

# extends GameFeature: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackGameFeature <: JObject
    RaceTrackGameFeature() = new()
end

const RaceTrackGameFeature_MINI_MAPValue = Ref{Any}(nothing)
const RaceTrackGameFeature_MINI_MAPSet = Ref(false)
function staticGet_MINI_MAP(::Type{RaceTrackGameFeature})
    if !RaceTrackGameFeature_MINI_MAPSet[]
        RaceTrackGameFeature_MINI_MAPSet[] = true
        RaceTrackGameFeature_MINI_MAPValue[] = AllBinary.newRaceTrackGameFeature("Mini Map")
    end
    RaceTrackGameFeature_MINI_MAPValue[]
end
function staticSet_MINI_MAP(::Type{RaceTrackGameFeature}, value)
    RaceTrackGameFeature_MINI_MAPSet[] = true
    RaceTrackGameFeature_MINI_MAPValue[] = value
end
const RaceTrackGameFeature_AUTO_FINISH_AIValue = Ref{Any}(nothing)
const RaceTrackGameFeature_AUTO_FINISH_AISet = Ref(false)
function staticGet_AUTO_FINISH_AI(::Type{RaceTrackGameFeature})
    if !RaceTrackGameFeature_AUTO_FINISH_AISet[]
        RaceTrackGameFeature_AUTO_FINISH_AISet[] = true
        RaceTrackGameFeature_AUTO_FINISH_AIValue[] = AllBinary.newRaceTrackGameFeature("Auto Finish AI")
    end
    RaceTrackGameFeature_AUTO_FINISH_AIValue[]
end
function staticSet_AUTO_FINISH_AI(::Type{RaceTrackGameFeature}, value)
    RaceTrackGameFeature_AUTO_FINISH_AISet[] = true
    RaceTrackGameFeature_AUTO_FINISH_AIValue[] = value
end

function initFieldsRaceTrackGameFeature(this::RaceTrackGameFeature)
    nothing
end


function initRaceTrackGameFeature(this::RaceTrackGameFeature, name)
        jInitBase(:GameFeature, this, name)
        nothing
end

function newRaceTrackGameFeature(name)
    initializeJavaClass(RaceTrackGameFeature)
    this = RaceTrackGameFeature()
    initRaceTrackGameFeature(this, name)
    this
end

