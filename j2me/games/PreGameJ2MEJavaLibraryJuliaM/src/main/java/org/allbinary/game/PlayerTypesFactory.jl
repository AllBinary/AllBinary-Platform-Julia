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
# package org.allbinary.game

mutable struct PlayerTypesFactory <: JObject
    PLAYER_TYPE_ONE::Any
    PLAYER_TYPE_TWO::Any
    PLAYER_TYPE_THREE::Any
    PlayerTypesFactory() = new(nothing, nothing, nothing)
end

const PlayerTypesFactory_SINGLETONValue = Ref{Any}(nothing)
const PlayerTypesFactory_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{PlayerTypesFactory})
    if !PlayerTypesFactory_SINGLETONSet[]
        PlayerTypesFactory_SINGLETONSet[] = true
        PlayerTypesFactory_SINGLETONValue[] = AllBinary.newPlayerTypesFactory()
    end
    PlayerTypesFactory_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{PlayerTypesFactory}, value)
    PlayerTypesFactory_SINGLETONSet[] = true
    PlayerTypesFactory_SINGLETONValue[] = value
end

function initFieldsPlayerTypesFactory(this::PlayerTypesFactory)
    this.PLAYER_TYPE_ONE = AllBinary.newPlayerType("Player Type One", (0 % Int32))
    this.PLAYER_TYPE_TWO = AllBinary.newPlayerType("Player Type Two", (1 % Int32))
    this.PLAYER_TYPE_THREE = AllBinary.newPlayerType("Player Type Three", (2 % Int32))
    nothing
end

function initPlayerTypesFactory(this::PlayerTypesFactory)
    initFieldsPlayerTypesFactory(this)
end

function newPlayerTypesFactory()
    this = PlayerTypesFactory()
    initPlayerTypesFactory(this)
    this
end


function getInstance(::Type{PlayerTypesFactory})
        return staticGet_SINGLETON(PlayerTypesFactory)
end

