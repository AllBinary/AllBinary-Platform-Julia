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
# package org.allbinary.game.collision
# java-import org.allbinary.layer.AllBinaryLayer

# extends CollidableNeverCollideBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableAlwaysPickupNeverCollideBehavior <: JObject
    CollidableAlwaysPickupNeverCollideBehavior() = new()
end


function initFieldsCollidableAlwaysPickupNeverCollideBehavior(this::CollidableAlwaysPickupNeverCollideBehavior)
    nothing
end


function initCollidableAlwaysPickupNeverCollideBehavior(this::CollidableAlwaysPickupNeverCollideBehavior)
        jInitBase(:CollidableNeverCollideBehavior, this, true)
        nothing
end

function newCollidableAlwaysPickupNeverCollideBehavior()
    initializeJavaClass(CollidableAlwaysPickupNeverCollideBehavior)
    this = CollidableAlwaysPickupNeverCollideBehavior()
    initCollidableAlwaysPickupNeverCollideBehavior(this)
    this
end


function getCollisionTypeWith(this::CollidableAlwaysPickupNeverCollideBehavior, layerInterface::jOverloadType(:AllBinaryLayer))
        return AllBinary.getInstance(CollisionTypeFactory).PICKUP
end

