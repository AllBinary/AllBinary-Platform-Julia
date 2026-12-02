# Generated Code Do Not Modify
# package org.allbinary.game.collision
# java-import org.allbinary.layer.AllBinaryLayer

mutable struct CollisionProcessor <: JObject
    CollisionProcessor() = new()
end


function initFieldsCollisionProcessor(this::CollisionProcessor)
    nothing
end

function initCollisionProcessor(this::CollisionProcessor)
    initFieldsCollisionProcessor(this)
end

function newCollisionProcessor()
    this = CollisionProcessor()
    initCollisionProcessor(this)
    this
end


function isCollision(this::CollisionProcessor, myLayer::jOverloadType(:AllBinaryLayer), myLayer2::jOverloadType(:AllBinaryLayer))
        return false
end

