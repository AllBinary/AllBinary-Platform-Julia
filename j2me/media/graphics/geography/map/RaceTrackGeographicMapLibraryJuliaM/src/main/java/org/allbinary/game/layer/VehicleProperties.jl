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
# java-import org.allbinary.game.physics.velocity.VelocityProperties

mutable struct VehicleProperties <: JObject
    velocityProperties_pVehicleProperties::Any
    vehicleFrictionProperties_pVehicleProperties::Any
    VehicleProperties() = new(nothing, nothing)
end


function initFieldsVehicleProperties(this::VehicleProperties)
    
    
    nothing
end


function initVehicleProperties(this::VehicleProperties, velocityProperties::jOverloadType(:VelocityProperties), vehicleFrictionProperties::jOverloadType(:VehicleFrictionProperties))
        initFieldsVehicleProperties(this)
        this.velocityProperties_pVehicleProperties = velocityProperties
        this.vehicleFrictionProperties_pVehicleProperties = vehicleFrictionProperties
        nothing
end

function newVehicleProperties(velocityProperties::jOverloadType(:VelocityProperties), vehicleFrictionProperties::jOverloadType(:VehicleFrictionProperties))
    initializeJavaClass(VehicleProperties)
    this = VehicleProperties()
    initVehicleProperties(this, velocityProperties, vehicleFrictionProperties)
    this
end


function getVehicleFrictionProperties(this::VehicleProperties)
        return this.vehicleFrictionProperties_pVehicleProperties
end


function setVehicleFrictionProperties(this::VehicleProperties, vehicleFrictionProperties::jOverloadType(:VehicleFrictionProperties))
        this.vehicleFrictionProperties_pVehicleProperties = vehicleFrictionProperties
        nothing
end


function getVelocityProperties(this::VehicleProperties)
        return this.velocityProperties_pVehicleProperties
end

