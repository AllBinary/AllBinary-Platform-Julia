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
# package org.allbinary.game.layer.special
# java-import org.allbinary.game.collision.CollidableBaseBehavior
# java-import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
# java-import org.allbinary.game.combat.damage.DamageUtil
# java-import org.allbinary.game.layer.CollidableCompositeLayer
# java-import org.allbinary.logic.communication.log.ForcedLogUtil

# extends CollidableBaseBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableDestroyableDamageableBehavior <: JObject
    damageUtil::Any
    CollidableDestroyableDamageableBehavior() = new(nothing)
end


function initFieldsCollidableDestroyableDamageableBehavior(this::CollidableDestroyableDamageableBehavior)
    this.damageUtil = AllBinary.getInstance(DamageUtil)
    nothing
end


function initCollidableDestroyableDamageableBehavior(this::CollidableDestroyableDamageableBehavior, collidable)
        jInitBase(:CollidableBaseBehavior, this, collidable)
        initFieldsCollidableDestroyableDamageableBehavior(this)
        nothing
end

function newCollidableDestroyableDamageableBehavior(collidable)
    initializeJavaClass(CollidableDestroyableDamageableBehavior)
    this = CollidableDestroyableDamageableBehavior()
    initCollidableDestroyableDamageableBehavior(this, collidable)
    this
end


function isCollision(this::CollidableDestroyableDamageableBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collisionLayer::jOverloadType(:CollidableCompositeLayer))
        if AllBinary.getGroupInterface(ownerLayer)[(0 % Int32) + 1] != AllBinary.getGroupInterface(collisionLayer)[(0 % Int32) + 1]
            return jSuperInvoke(AllBinary.isCollision, CollidableBaseBehavior, this, ownerLayer, collisionLayer)
        end
        return false
end


function collide(this::CollidableDestroyableDamageableBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableCompositeLayer))
        local ownerCollidableDestroyableDamageableLayer = (ownerLayer)
        local collidableDestroyableDamageableLayer = (collidableInterfaceCompositeInterface)
        AllBinary.damage(ownerCollidableDestroyableDamageableLayer, AllBinary.getDamage(collidableDestroyableDamageableLayer, (0 % Int32)), (0 % Int32))
        nothing
end


function isCollisionInterface(this::CollidableDestroyableDamageableBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableInterfaceCompositeInterface))
        AllBinary.log(ForcedLogUtil, "No Longer Used", this)
        return false
end


function collideInterface(this::CollidableDestroyableDamageableBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableInterfaceCompositeInterface))
        AllBinary.log(ForcedLogUtil, "No Longer Used", this)
        nothing
end

