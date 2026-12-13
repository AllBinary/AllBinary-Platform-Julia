#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import org.allbinary.game.collision.CollisionType
# java-import org.allbinary.game.collision.CollisionTypeFactory
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior

# extends CollidableDestroyableDamageableBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableRTSBehavior <: JObject
    CollidableRTSBehavior() = new()
end


function initFieldsCollidableRTSBehavior(this::CollidableRTSBehavior)
    nothing
end


function initCollidableRTSBehavior(this::CollidableRTSBehavior, collidable)
        jInitBase(:CollidableDestroyableDamageableBehavior, this, collidable)
        nothing
end

function newCollidableRTSBehavior(collidable)
    initializeJavaClass(CollidableRTSBehavior)
    this = CollidableRTSBehavior()
    initCollidableRTSBehavior(this, collidable)
    this
end


function isCollision(this::CollidableRTSBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableCompositeLayer))
        local collisionTypeFactory = AllBinary.getInstance(CollisionTypeFactory)
        local collisionType = AllBinary.getCollisionTypeWith(AllBinary.getCollidableInferface(collidableInterfaceCompositeInterface), ownerLayer)
        if collisionType === collisionTypeFactory.PICKUP
            nothing
        elseif collisionType === collisionTypeFactory.COLLISION
            return jSuperInvoke(AllBinary.isCollision, CollidableDestroyableDamageableBehavior, this, ownerLayer, collidableInterfaceCompositeInterface)
        else
            if AllBinary.getX2(collidableInterfaceCompositeInterface) <= AllBinary.getXP(ownerLayer) || AllBinary.getY2(collidableInterfaceCompositeInterface) <= AllBinary.getYP(ownerLayer) || AllBinary.getYP(collidableInterfaceCompositeInterface) >= AllBinary.getY2(ownerLayer) || AllBinary.getXP(collidableInterfaceCompositeInterface) >= AllBinary.getX2(ownerLayer)
                return false
            else
                return true
            end
        end
        return false
end


function collide(this::CollidableRTSBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableCompositeLayer))
        local collisionTypeFactory = AllBinary.getInstance(CollisionTypeFactory)
        local collisionType = AllBinary.getCollisionTypeWith(AllBinary.getCollidableInferface(collidableInterfaceCompositeInterface), ownerLayer)
        if collisionType === collisionTypeFactory.PICKUP
            nothing
        elseif collisionType === collisionTypeFactory.COLLISION
            jSuperInvoke(AllBinary.collide, CollidableDestroyableDamageableBehavior, this, ownerLayer, collidableInterfaceCompositeInterface)
        else
            AllBinary.collideNone(this, ownerLayer, collidableInterfaceCompositeInterface)
        end
        nothing
end


function collideNone(this::CollidableRTSBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterface::jOverloadType(:CollidableCompositeLayer))
        nothing
        nothing
end

