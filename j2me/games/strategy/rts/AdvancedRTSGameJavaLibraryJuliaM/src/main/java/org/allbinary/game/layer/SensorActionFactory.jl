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
# package org.allbinary.game.layer

mutable struct SensorActionFactory <: JObject
    ATTACK::Any
    EVADE::Any
    SensorActionFactory() = new()
end

const SensorActionFactory_instanceValue = Ref{Any}(nothing)
const SensorActionFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{SensorActionFactory})
    if !SensorActionFactory_instanceSet[]
        SensorActionFactory_instanceSet[] = true
        SensorActionFactory_instanceValue[] = newSensorActionFactory()
    end
    SensorActionFactory_instanceValue[]
end
function staticSet_instance(::Type{SensorActionFactory}, value)
    SensorActionFactory_instanceSet[] = true
    SensorActionFactory_instanceValue[] = value
end

function initFieldsSensorActionFactory(this::SensorActionFactory)
    this.ATTACK = nothing
    this.EVADE = nothing
    this.ATTACK = newSensorAction("Attack")
    this.EVADE = newSensorAction("Evade")
    nothing
end


function getInstance(::Type{SensorActionFactory})
        return staticGet_instance(SensorActionFactory)
end


function initSensorActionFactory(this::SensorActionFactory)
        initFieldsSensorActionFactory(this)
        nothing
        nothing
end

function newSensorActionFactory()
    this = SensorActionFactory()
    initSensorActionFactory(this)
    this
end

