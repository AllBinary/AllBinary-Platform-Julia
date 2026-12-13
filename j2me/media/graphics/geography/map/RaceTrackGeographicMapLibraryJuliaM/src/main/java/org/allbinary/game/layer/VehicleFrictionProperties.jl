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
# java-import org.allbinary.game.physics.FrictionProperties
# java-import org.allbinary.game.physics.friction.FrictionData

# extends FrictionProperties: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct VehicleFrictionProperties <: JObject
    TIRE_FRICTION_NOMINATOR_pVehicleFrictionProperties::Int32
    BRAKE_FRICTION_NOMINATOR_pVehicleFrictionProperties::Int32
    AIR_FRICTION_NOMINATOR_pVehicleFrictionProperties::Int32
    CRASH_FRICTION_NOMINATOR_pVehicleFrictionProperties::Int32
    VehicleFrictionProperties() = new(Int32(0), Int32(0), Int32(0), Int32(0))
end


function initFieldsVehicleFrictionProperties(this::VehicleFrictionProperties)
    
    
    
    
    nothing
end


function initVehicleFrictionProperties(this::VehicleFrictionProperties, tireFriction, brakeFriction, airFriction, crashFriction)
        jInitBase(:FrictionProperties, this)
        initFieldsVehicleFrictionProperties(this)
        this.TIRE_FRICTION_NOMINATOR_pVehicleFrictionProperties = AllBinary.getFrictionDenominator(FrictionData) - tireFriction
        this.BRAKE_FRICTION_NOMINATOR_pVehicleFrictionProperties = AllBinary.getFrictionDenominator(FrictionData) - brakeFriction
        this.AIR_FRICTION_NOMINATOR_pVehicleFrictionProperties = AllBinary.getFrictionDenominator(FrictionData) - airFriction
        this.CRASH_FRICTION_NOMINATOR_pVehicleFrictionProperties = AllBinary.getFrictionDenominator(FrictionData) - crashFriction
        nothing
end

function newVehicleFrictionProperties(tireFriction, brakeFriction, airFriction, crashFriction)
    initializeJavaClass(VehicleFrictionProperties)
    this = VehicleFrictionProperties()
    initVehicleFrictionProperties(this, tireFriction, brakeFriction, airFriction, crashFriction)
    this
end


function getTireFrictionNominator(this::VehicleFrictionProperties)
        return this.TIRE_FRICTION_NOMINATOR_pVehicleFrictionProperties
end


function getBrakeFrictionNominator(this::VehicleFrictionProperties)
        return this.BRAKE_FRICTION_NOMINATOR_pVehicleFrictionProperties
end


function getAirFrictionNominator(this::VehicleFrictionProperties)
        return this.AIR_FRICTION_NOMINATOR_pVehicleFrictionProperties
end


function getCrashFrictionNominator(this::VehicleFrictionProperties)
        return this.CRASH_FRICTION_NOMINATOR_pVehicleFrictionProperties
end

