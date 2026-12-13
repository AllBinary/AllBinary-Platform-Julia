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
# java-import org.allbinary.game.layer.pickup.PickedUpLayerInterface
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
# java-import org.allbinary.game.collision.CollisionType
# java-import org.allbinary.game.collision.CollisionTypeFactory
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer

# extends CollidableDestroyableDamageableBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableVehicleBehavior <: JObject
    totalImpactVelocity::Int64
    halfImpactVelocityX_pCollidableVehicleBehavior::Int64
    halfImpactVelocityY_pCollidableVehicleBehavior::Int64
    CollidableVehicleBehavior() = new(Int64(0), Int64(0), Int64(0))
end


function initFieldsCollidableVehicleBehavior(this::CollidableVehicleBehavior)
    this.totalImpactVelocity = Int64(0)
    
    
    nothing
end


function initCollidableVehicleBehavior(this::CollidableVehicleBehavior, collidable)
        jInitBase(:CollidableDestroyableDamageableBehavior, this, collidable)
        initFieldsCollidableVehicleBehavior(this)
        nothing
end

function newCollidableVehicleBehavior(collidable)
    initializeJavaClass(CollidableVehicleBehavior)
    this = CollidableVehicleBehavior()
    initCollidableVehicleBehavior(this, collidable)
    this
end


function collide(this::CollidableVehicleBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableCompositeLayer))
        local collisionTypeFactory = AllBinary.getInstance(CollisionTypeFactory)
        local collisionType = AllBinary.getCollisionTypeWith(AllBinary.getCollidableInferface(collidableInterfaceCompositeInterface), ownerLayer)
        if collisionType === collisionTypeFactory.PICKUP
            local collidableDestroyableDamageableLayer = ((ownerLayer))
            AllBinary.doPickupLayer(AllBinary.getPickupBehavior(collidableDestroyableDamageableLayer), (collidableInterfaceCompositeInterface))
        elseif collisionType === collisionTypeFactory.COLLISION
            jSuperInvoke(AllBinary.collide, CollidableDestroyableDamageableBehavior, this, ownerLayer, collidableInterfaceCompositeInterface)
        else
            AllBinary.collideVehicle(this, ownerLayer, (collidableInterfaceCompositeInterface))
        end
        nothing
end


function collideInterface(this::CollidableVehicleBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableInterfaceCompositeInterface))
        AllBinary.log(ForcedLogUtil, "Don't Use Interface Version It Is Slower", this)
        nothing
end


function collideVehicle(this::CollidableVehicleBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), vehiclePropertiesCompositeInterface::jOverloadType(:VehiclePropertiesCompositeInterface))
        local ownerVehicleLayerInterface = ((ownerLayer))
        local ownerVehicleProperties = AllBinary.getVehicleProperties(ownerVehicleLayerInterface)
        local vehicleProperties = AllBinary.getVehicleProperties(vehiclePropertiesCompositeInterface)
        local impactVelocityX::Int64 = AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(ownerVehicleProperties))) - AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(vehicleProperties)))
        local impactVelocityY::Int64 = AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(ownerVehicleProperties))) - AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(vehicleProperties)))
        if impactVelocityX != (0 % Int64)
            this.halfImpactVelocityX_pCollidableVehicleBehavior = (impactVelocityX >> (1 % Int32))
            AllBinary.addlong(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(ownerVehicleProperties)), this.halfImpactVelocityX_pCollidableVehicleBehavior)
            AllBinary.addlong(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(vehicleProperties)), this.halfImpactVelocityX_pCollidableVehicleBehavior)
        else
            nothing
        end
        if impactVelocityY != (0 % Int64)
            this.halfImpactVelocityY_pCollidableVehicleBehavior = (impactVelocityY >> (1 % Int32))
            AllBinary.addlong(AllBinary.getVelocityYBasicDecimalP(AllBinary.getVelocityProperties(ownerVehicleProperties)), this.halfImpactVelocityY_pCollidableVehicleBehavior)
            AllBinary.addlong(AllBinary.getVelocityXBasicDecimalP(AllBinary.getVelocityProperties(vehicleProperties)), this.halfImpactVelocityY_pCollidableVehicleBehavior)
        else
            nothing
        end
        AllBinary.collideFriction(this, ownerVehicleLayerInterface)
        AllBinary.collideFriction(this, vehiclePropertiesCompositeInterface)
        this.totalImpactVelocity = impactVelocityX + impactVelocityY
        nothing
end


function collideFriction(this::CollidableVehicleBehavior, vehiclePropertiesCompositeInterface::jOverloadType(:VehiclePropertiesCompositeInterface))
        local vehicleFrictionProperties = AllBinary.getVehicleFrictionProperties(AllBinary.getVehicleProperties(vehiclePropertiesCompositeInterface))
        AllBinary.friction(AllBinary.getVehicleFrictionProperties(AllBinary.getVehicleProperties(vehiclePropertiesCompositeInterface)), AllBinary.getVelocityProperties(AllBinary.getVehicleProperties(vehiclePropertiesCompositeInterface)), AllBinary.getCrashFrictionNominator(vehicleFrictionProperties))
        nothing
end

