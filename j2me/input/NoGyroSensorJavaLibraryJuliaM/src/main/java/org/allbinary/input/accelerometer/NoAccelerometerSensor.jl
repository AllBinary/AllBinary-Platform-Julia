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
# package org.allbinary.input.accelerometer
# java-import org.allbinary.input.gyro.AllBinaryOrientationSensor
# java-import org.allbinary.logic.math.Orientation

# extends AllBinaryOrientationSensor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NoAccelerometerSensor <: JObject
    NoAccelerometerSensor() = new()
end


function initFieldsNoAccelerometerSensor(this::NoAccelerometerSensor)
    nothing
end


function initNoAccelerometerSensor(this::NoAccelerometerSensor)
        jInitBase(:AllBinaryOrientationSensor, this)
        initFieldsNoAccelerometerSensor(this)
        nothing
        nothing
end

function newNoAccelerometerSensor()
    initializeJavaClass(NoAccelerometerSensor)
    this = NoAccelerometerSensor()
    initNoAccelerometerSensor(this)
    this
end


function getOrientation(this::NoAccelerometerSensor)
        return staticGet_NONE(Orientation)
end


function onSensorChange(this::NoAccelerometerSensor)
        nothing
        nothing
end

