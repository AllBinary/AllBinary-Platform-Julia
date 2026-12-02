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
# package org.allbinary.game.configuration.feature

mutable struct SensorFeatureFactory <: JObject
    NO_ORIENTATION::Any
    ORIENTATION_SENSORS::Any
    SIMULATED_ORIENTATION_SENSORS::Any
    YAW::Any
    YAW_MINUS_RIGHT_PLUS_LEFT::Any
    YAW_MINUS_LEFT_PLUS_RIGHT::Any
    PITCH::Any
    ROLL::Any
    SensorFeatureFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const SensorFeatureFactory_instanceValue = Ref{Any}(nothing)
const SensorFeatureFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{SensorFeatureFactory})
    if !SensorFeatureFactory_instanceSet[]
        SensorFeatureFactory_instanceSet[] = true
        SensorFeatureFactory_instanceValue[] = AllBinary.newSensorFeatureFactory()
    end
    SensorFeatureFactory_instanceValue[]
end
function staticSet_instance(::Type{SensorFeatureFactory}, value)
    SensorFeatureFactory_instanceSet[] = true
    SensorFeatureFactory_instanceValue[] = value
end

function initFieldsSensorFeatureFactory(this::SensorFeatureFactory)
    this.NO_ORIENTATION = AllBinary.newSensorFeature("No Orientation")
    this.ORIENTATION_SENSORS = AllBinary.newSensorFeature("Orientation Sensors")
    this.SIMULATED_ORIENTATION_SENSORS = AllBinary.newSensorFeature("Simulated Orientation Sensors")
    this.YAW = AllBinary.newSensorFeature("Yaw")
    this.YAW_MINUS_RIGHT_PLUS_LEFT = AllBinary.newSensorFeature("Yaw -Right +Left")
    this.YAW_MINUS_LEFT_PLUS_RIGHT = AllBinary.newSensorFeature("Yaw -Left +Right ")
    this.PITCH = AllBinary.newSensorFeature("Pitch")
    this.ROLL = AllBinary.newSensorFeature("Roll")
    nothing
end


function getInstance(::Type{SensorFeatureFactory})
        return staticGet_instance(SensorFeatureFactory)
end


function initSensorFeatureFactory(this::SensorFeatureFactory)
        initFieldsSensorFeatureFactory(this)
        nothing
        nothing
end

function newSensorFeatureFactory()
    initializeJavaClass(SensorFeatureFactory)
    this = SensorFeatureFactory()
    initSensorFeatureFactory(this)
    this
end

