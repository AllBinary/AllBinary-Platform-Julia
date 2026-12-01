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
# package org.allbinary.game.layer

mutable struct VehicleProperties <: JObject
    velocityProperties::Any
    vehicleFrictionProperties::Any
    VehicleProperties() = new()
end


function initFieldsVehicleProperties(this::VehicleProperties)
    this.velocityProperties = nothing
    this.vehicleFrictionProperties = nothing
    
    
    nothing
end


function initVehicleProperties(this::VehicleProperties, velocityProperties, vehicleFrictionProperties)
        initFieldsVehicleProperties(this)
        this.velocityProperties = velocityProperties
        this.vehicleFrictionProperties = vehicleFrictionProperties
        nothing
end

function newVehicleProperties(velocityProperties, vehicleFrictionProperties)
    this = VehicleProperties()
    initVehicleProperties(this, velocityProperties, vehicleFrictionProperties)
    this
end


function getVehicleFrictionProperties(this::VehicleProperties)
        return this.vehicleFrictionProperties
end


function setVehicleFrictionProperties(this::VehicleProperties, vehicleFrictionProperties)
        this.vehicleFrictionProperties = vehicleFrictionProperties
        nothing
end


function getVelocityProperties(this::VehicleProperties)
        return this.velocityProperties
end

