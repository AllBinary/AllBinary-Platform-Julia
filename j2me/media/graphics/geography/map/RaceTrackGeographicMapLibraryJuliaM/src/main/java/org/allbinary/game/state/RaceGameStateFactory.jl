#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.state

mutable struct RaceGameStateFactory <: JObject
    START_GAME_STATE::Any
    YELLOW_LIGHT_GAME_STATE::Any
    RED_LIGHT_GAME_STATE::Any
    RaceGameStateFactory() = new()
end

const RaceGameStateFactory_instanceValue = Ref{Any}(nothing)
const RaceGameStateFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{RaceGameStateFactory})
    if !RaceGameStateFactory_instanceSet[]
        RaceGameStateFactory_instanceSet[] = true
        RaceGameStateFactory_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    RaceGameStateFactory_instanceValue[]
end
function staticSet_instance(::Type{RaceGameStateFactory}, value)
    RaceGameStateFactory_instanceSet[] = true
    RaceGameStateFactory_instanceValue[] = value
end

function initFieldsRaceGameStateFactory(this::RaceGameStateFactory)
    this.START_GAME_STATE = nothing
    this.YELLOW_LIGHT_GAME_STATE = nothing
    this.RED_LIGHT_GAME_STATE = nothing
    this.START_GAME_STATE = AllBinary.createGameState(AllBinary.getInstance(GameStateFactory), "START_GAME_STATE")
    this.YELLOW_LIGHT_GAME_STATE = AllBinary.createGameState(AllBinary.getInstance(GameStateFactory), "YELLOW_LIGHT_GAME_STATE")
    this.RED_LIGHT_GAME_STATE = AllBinary.createGameState(AllBinary.getInstance(GameStateFactory), "RED_LIGHT_GAME_STATE")
    nothing
end

function initRaceGameStateFactory(this::RaceGameStateFactory)
    initFieldsRaceGameStateFactory(this)
end

function newRaceGameStateFactory()
    this = RaceGameStateFactory()
    initRaceGameStateFactory(this)
    this
end


function getInstance(::Type{RaceGameStateFactory})
        if staticGet_instance(RaceGameStateFactory) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(RaceGameStateFactory, newRaceGameStateFactory())
        end
        return (staticGet_instance(RaceGameStateFactory))
end

