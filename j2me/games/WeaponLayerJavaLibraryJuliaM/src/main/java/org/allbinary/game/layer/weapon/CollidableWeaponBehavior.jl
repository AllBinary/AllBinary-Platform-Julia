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
# java-import org.allbinary.logic.NullUtil

# extends CollidableDestroyableDamageableBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableWeaponBehavior <: JObject
    collided::Bool
    collisionHelper::Any
    CollidableWeaponBehavior() = new(false, nothing)
end

const CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIORValue = Ref{Any}(nothing)
const CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIORSet = Ref(false)
function staticGet_NULL_COLLIDABLE_WEAPON_BEHAVIOR(::Type{CollidableWeaponBehavior})
    if !CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIORSet[]
        CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIORSet[] = true
        CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIORValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIORValue[]
end
function staticSet_NULL_COLLIDABLE_WEAPON_BEHAVIOR(::Type{CollidableWeaponBehavior}, value)
    CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIORSet[] = true
    CollidableWeaponBehavior_NULL_COLLIDABLE_WEAPON_BEHAVIORValue[] = value
end

function initFieldsCollidableWeaponBehavior(this::CollidableWeaponBehavior)
    
    
    nothing
end


function getNullInstance(::Type{CollidableWeaponBehavior})
        if staticGet_NULL_COLLIDABLE_WEAPON_BEHAVIOR(CollidableWeaponBehavior) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_NULL_COLLIDABLE_WEAPON_BEHAVIOR(CollidableWeaponBehavior, AllBinary.newCollidableWeaponBehavior(false))
        end
        return (staticGet_NULL_COLLIDABLE_WEAPON_BEHAVIOR(CollidableWeaponBehavior))
end


function initCollidableWeaponBehavior(this::CollidableWeaponBehavior, collidable)
        jInitBase(:CollidableDestroyableDamageableBehavior, this, collidable)
        initFieldsCollidableWeaponBehavior(this)
        AllBinary.setCollided(this, false)
        AllBinary.setCollidable(this, true)
        this.collisionHelper = AllBinary.getInstance(CollidableHelperFactory)
        nothing
end

function newCollidableWeaponBehavior(collidable)
    initializeJavaClass(CollidableWeaponBehavior)
    this = CollidableWeaponBehavior()
    initCollidableWeaponBehavior(this, collidable)
    this
end


function init(this::CollidableWeaponBehavior, sourceLayerInterface::jOverloadType(:AllBinaryLayer))
        AllBinary.setCollided(this, false)
        AllBinary.setOwnerLayerInterface(this.collisionHelper, sourceLayerInterface)
        nothing
end


function isCollision(this::CollidableWeaponBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collisionLayer::jOverloadType(:CollidableCompositeLayer))
        if AllBinary.isCollidable(this.collisionHelper, collisionLayer)
            if AllBinary.getGroupInterface(ownerLayer)[(0 % Int32) + 1] != AllBinary.getGroupInterface(collisionLayer)[(0 % Int32) + 1]
                return jSuperInvoke(AllBinary.isCollision, CollidableDestroyableDamageableBehavior, this, ownerLayer, collisionLayer)
            end
        end
        return false
end


function collide(this::CollidableWeaponBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collisionLayer::jOverloadType(:CollidableCompositeLayer))
        jSuperInvoke(AllBinary.collide, CollidableDestroyableDamageableBehavior, this, ownerLayer, collisionLayer)
        this.collided = true
        nothing
end


function isCollisionInterface(this::CollidableWeaponBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableInterfaceCompositeInterface))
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


function collideInterface(this::CollidableWeaponBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableInterfaceCompositeInterface))
        local ownerDamageableInterface = (ownerLayer)
        local damageableInterface = (collidableInterfaceCompositeInterface)
        AllBinary.process(this.damageUtil, ownerDamageableInterface, damageableInterface)
        this.collided = true
        nothing
end


function getCollisionTypeWith(this::CollidableWeaponBehavior, layerInterface::jOverloadType(:AllBinaryLayer))
        return AllBinary.getInstance(CollisionTypeFactory).COLLISION
end


function isCollided(this::CollidableWeaponBehavior)
        return this.collided
end


function setCollided(this::CollidableWeaponBehavior, collided)
        this.collided = collided
        nothing
end

