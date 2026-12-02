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
# package org.allbinary.game.layer.weapon
# java-import org.allbinary.game.collision.CollidableHelperFactory
# java-import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
# java-import org.allbinary.game.collision.CollisionHelper
# java-import org.allbinary.game.collision.CollisionType
# java-import org.allbinary.game.collision.CollisionTypeFactory
# java-import org.allbinary.game.combat.damage.DamageableInterface
# java-import org.allbinary.game.layer.CollidableCompositeLayer
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior
# java-import org.allbinary.layer.AllBinaryLayer

# extends CollidableDestroyableDamageableBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableDamageWeaponBehavior <: JObject
    collided::Bool
    collisionHelper::Any
    CollidableDamageWeaponBehavior() = new(false, nothing)
end


function initFieldsCollidableDamageWeaponBehavior(this::CollidableDamageWeaponBehavior)
    
    
    nothing
end


function initCollidableDamageWeaponBehavior(this::CollidableDamageWeaponBehavior, collidable)
        jInitBase(:CollidableDestroyableDamageableBehavior, this, collidable)
        initFieldsCollidableDamageWeaponBehavior(this)
        AllBinary.setCollided(this, false)
        AllBinary.setCollidable(this, true)
        this.collisionHelper = AllBinary.getInstance(CollidableHelperFactory)
        nothing
end

function newCollidableDamageWeaponBehavior(collidable)
    initializeJavaClass(CollidableDamageWeaponBehavior)
    this = CollidableDamageWeaponBehavior()
    initCollidableDamageWeaponBehavior(this, collidable)
    this
end


function init(this::CollidableDamageWeaponBehavior, sourceLayerInterface::jOverloadType(:AllBinaryLayer))
        AllBinary.setCollided(this, false)
        AllBinary.setOwnerLayerInterface(this.collisionHelper, sourceLayerInterface)
        nothing
end


function isCollision(this::CollidableDamageWeaponBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collisionLayer::jOverloadType(:CollidableCompositeLayer))
        if AllBinary.isCollidable(this.collisionHelper, collisionLayer)
            if AllBinary.getGroupInterface(ownerLayer)[(0 % Int32) + 1] != AllBinary.getGroupInterface(collisionLayer)[(0 % Int32) + 1]
                return jSuperInvoke(AllBinary.isCollision, CollidableDestroyableDamageableBehavior, this, ownerLayer, collisionLayer)
            end
        end
        return false
end


function collide(this::CollidableDamageWeaponBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collisionLayer::jOverloadType(:CollidableCompositeLayer))
        jSuperInvoke(AllBinary.collide, CollidableDestroyableDamageableBehavior, this, ownerLayer, collisionLayer)
        this.collided = true
        nothing
end


function isCollisionInterface(this::CollidableDamageWeaponBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableInterfaceCompositeInterface))
        if AllBinary.isCollidable(this.collisionHelper, (collidableInterfaceCompositeInterface))
            local layerInterface = (collidableInterfaceCompositeInterface)
            if AllBinary.getGroupInterface(ownerLayer)[(0 % Int32) + 1] != AllBinary.getGroupInterface(layerInterface)[(0 % Int32) + 1]
                if AllBinary.isCollision(this.layerCollisionUtil, ownerLayer, layerInterface)
                    return true
                end
            end
        end
        return false
end


function collideInterface(this::CollidableDamageWeaponBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableInterfaceCompositeInterface))
        AllBinary.process(this.damageUtil, (ownerLayer), (collidableInterfaceCompositeInterface))
        this.collided = true
        nothing
end


function getCollisionTypeWith(this::CollidableDamageWeaponBehavior, layerInterface::jOverloadType(:AllBinaryLayer))
        return AllBinary.getInstance(CollisionTypeFactory).COLLISION
end


function isCollided(this::CollidableDamageWeaponBehavior)
        return this.collided
end


function setCollided(this::CollidableDamageWeaponBehavior, collided)
        this.collided = collided
        nothing
end

