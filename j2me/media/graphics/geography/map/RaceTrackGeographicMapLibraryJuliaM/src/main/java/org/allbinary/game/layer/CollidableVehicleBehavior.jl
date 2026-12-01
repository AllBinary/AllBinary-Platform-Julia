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

# extends CollidableDestroyableDamageableBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableVehicleBehavior <: JObject
    totalImpactVelocity::Int64
    halfImpactVelocityX::Int64
    halfImpactVelocityY::Int64
    CollidableVehicleBehavior() = new()
end


function initFieldsCollidableVehicleBehavior(this::CollidableVehicleBehavior)
    this.totalImpactVelocity = Int64(0)
    this.halfImpactVelocityX = Int64(0)
    this.halfImpactVelocityY = Int64(0)
    this.totalImpactVelocity = Int64(0)
    this.halfImpactVelocityX = Int64(0)
    this.halfImpactVelocityY = Int64(0)
    nothing
end


function initCollidableVehicleBehavior(this::CollidableVehicleBehavior, collidable)
        initCollidableDestroyableDamageableBehavior(this, collidable)
        initFieldsCollidableVehicleBehavior(this)
        nothing
end

function newCollidableVehicleBehavior(collidable)
    this = CollidableVehicleBehavior()
    initCollidableVehicleBehavior(this, collidable)
    this
end


function collide(this::CollidableVehicleBehavior, ownerLayer, collidableInterfaceCompositeInterface)
        local collisionTypeFactory = AllBinary.getInstance(CollisionTypeFactory)
        local collisionType = AllBinary.getCollisionTypeWith(AllBinary.getCollidableInferface(collidableInterfaceCompositeInterface), ownerLayer)
        if collisionType === collisionTypeFactory.PICKUP
            local collidableDestroyableDamageableLayer = ((ownerLayer))
            AllBinary.doPickupLayer(AllBinary.getPickupBehavior(collidableDestroyableDamageableLayer), (collidableInterfaceCompositeInterface))
        elseif collisionType === collisionTypeFactory.COLLISION
            AllBinary.collide(this, ownerLayer, collidableInterfaceCompositeInterface)
        else
            AllBinary.collideVehicle(this, ownerLayer, (collidableInterfaceCompositeInterface))
        end
        nothing
end


function collideInterface(this::CollidableVehicleBehavior, ownerLayer, collidableInterfaceCompositeInterface)
        AllBinary.log(ForcedLogUtil, "Don't Use Interface Version It Is Slower", this)
        nothing
end


function collideVehicle(this::CollidableVehicleBehavior, ownerLayer, vehiclePropertiesCompositeInterface)
        local ownerVehicleLayerInterface = ((ownerLayer))
        local ownerVehicleProperties = AllBinary.getVehicleProperties(ownerVehicleLayerInterface)
        local vehicleProperties = AllBinary.getVehicleProperties(vehiclePropertiesCompositeInterface)
        local impactVelocityX::Int64 = AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(ownerVehicleProperties))) - AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(vehicleProperties)))
        local impactVelocityY::Int64 = AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(ownerVehicleProperties))) - AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(vehicleProperties)))
        if impactVelocityX != Int64(0)
            this.halfImpactVelocityX = (impactVelocityX >> Int32(1))
            AllBinary.addlong(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(ownerVehicleProperties)), this.halfImpactVelocityX)
            AllBinary.addlong(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(vehicleProperties)), this.halfImpactVelocityX)
        else
            nothing
        end
        if impactVelocityY != Int64(0)
            this.halfImpactVelocityY = (impactVelocityY >> Int32(1))
            AllBinary.addlong(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(ownerVehicleProperties)), this.halfImpactVelocityY)
            AllBinary.addlong(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(vehicleProperties)), this.halfImpactVelocityY)
        else
            nothing
        end
        AllBinary.collideFriction(this, ownerVehicleLayerInterface)
        AllBinary.collideFriction(this, vehiclePropertiesCompositeInterface)
        this.totalImpactVelocity = impactVelocityX + impactVelocityY
        nothing
end


function collideFriction(this::CollidableVehicleBehavior, vehiclePropertiesCompositeInterface)
        local vehicleFrictionProperties = AllBinary.getVehicleFrictionProperties(AllBinary.getVehicleProperties(vehiclePropertiesCompositeInterface))
        AllBinary.friction(AllBinary.getVehicleFrictionProperties(AllBinary.getVehicleProperties(vehiclePropertiesCompositeInterface)), AllBinary.getVelocityProperties(AllBinary.getVehicleProperties(vehiclePropertiesCompositeInterface)), AllBinary.getCrashFrictionNominator(vehicleFrictionProperties))
        nothing
end

