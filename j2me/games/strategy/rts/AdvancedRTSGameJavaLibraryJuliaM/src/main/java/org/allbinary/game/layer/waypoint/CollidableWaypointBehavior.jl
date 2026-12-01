#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

# extends CollidableRTSBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CollidableWaypointBehavior <: JObject
    CollidableWaypointBehavior() = new()
end


function initFieldsCollidableWaypointBehavior(this::CollidableWaypointBehavior)
    nothing
end


function initCollidableWaypointBehavior(this::CollidableWaypointBehavior, collidable)
        initCollidableRTSBehavior(this, collidable)
        nothing
end

function newCollidableWaypointBehavior(collidable)
    this = CollidableWaypointBehavior()
    initCollidableWaypointBehavior(this, collidable)
    this
end


function isCollision(this::CollidableWaypointBehavior, ownerLayer, collisionLayer)
        return false
end


function collide(this::CollidableWaypointBehavior, ownerLayer, collisionLayer)
        nothing
        nothing
end


function isCollisionInterface(this::CollidableWaypointBehavior, ownerLayer, collidableInterface)
        return false
end


function collideInterface(this::CollidableWaypointBehavior, ownerLayer, collidableInterface)
        nothing
        nothing
end

