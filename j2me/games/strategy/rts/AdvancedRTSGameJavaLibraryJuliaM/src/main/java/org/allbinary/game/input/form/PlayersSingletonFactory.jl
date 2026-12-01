#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.input.form

mutable struct PlayersSingletonFactory <: JObject
    PlayersSingletonFactory() = new()
end

const PlayersSingletonFactory_totalValue = Ref{Any}(nothing)
const PlayersSingletonFactory_totalSet = Ref(false)
function staticGet_total(::Type{PlayersSingletonFactory})
    if !PlayersSingletonFactory_totalSet[]
        PlayersSingletonFactory_totalSet[] = true
        PlayersSingletonFactory_totalValue[] = Int32(0)
    end
    PlayersSingletonFactory_totalValue[]
end
function staticSet_total(::Type{PlayersSingletonFactory}, value)
    PlayersSingletonFactory_totalSet[] = true
    PlayersSingletonFactory_totalValue[] = value
end

function initFieldsPlayersSingletonFactory(this::PlayersSingletonFactory)
    nothing
end

function initPlayersSingletonFactory(this::PlayersSingletonFactory)
    initFieldsPlayersSingletonFactory(this)
end

function newPlayersSingletonFactory()
    this = PlayersSingletonFactory()
    initPlayersSingletonFactory(this)
    this
end

