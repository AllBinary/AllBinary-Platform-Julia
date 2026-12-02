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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.CollidableCompositeLayer
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonLabels
# java-import org.allbinary.string.CommonStrings
# java-interfaces CollidableBaseBehavior CollidableInterface

mutable struct CollidableBaseBehavior <: JObject
    logUtil::Any
    commonStrings::Any
    layerCollisionUtil::Any
    collidable::Bool
    CollidableBaseBehavior() = new(nothing, nothing, nothing, false)
end


function initFieldsCollidableBaseBehavior(this::CollidableBaseBehavior)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.layerCollisionUtil = AllBinary.getInstance(LayerCollisionUtil)
    this.collidable = true
    nothing
end


function initCollidableBaseBehavior(this::CollidableBaseBehavior, collidable)
        initFieldsCollidableBaseBehavior(this)
        this.collidable = collidable
        nothing
end

function newCollidableBaseBehavior(collidable)
    initializeJavaClass(CollidableBaseBehavior)
    this = CollidableBaseBehavior()
    initCollidableBaseBehavior(this, collidable)
    this
end


function update(this::CollidableBaseBehavior)
        nothing
        nothing
end


function getName(this::CollidableBaseBehavior)
        return getName(getClass(this))
end


function setCollidable(this::CollidableBaseBehavior, collidable)
        this.collidable = collidable
        nothing
end


function isCollidable(this::CollidableBaseBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer))
        return this.collidable
end


function collide(this::CollidableBaseBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), allbinaryCollidableLayer::jOverloadType(:CollidableCompositeLayer))
        throw(jNewException("Exception", AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.commonStrings.NOT_IMPLEMENTED), AllBinary.getInstance(CommonLabels).COLON_SEP), getName(getClass(this))))))
        nothing
end


function isCollision(this::CollidableBaseBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collisionLayer::jOverloadType(:CollidableCompositeLayer))
        return AllBinary.isCollision(this.layerCollisionUtil, ownerLayer, collisionLayer)
end


function isCollisionInterface(this::CollidableBaseBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableInterfaceCompositeInterface))
        return AllBinary.isCollision(this.layerCollisionUtil, ownerLayer, (collidableInterfaceCompositeInterface))
end


function collideInterface(this::CollidableBaseBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableInterfaceCompositeInterface))
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
        nothing
end


function paint(this::CollidableBaseBehavior, ownerLayer::jOverloadType(:CollidableCompositeLayer), graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function getCollisionTypeWith(this::CollidableBaseBehavior, layerInterface::jOverloadType(:AllBinaryLayer))
        return AllBinary.getInstance(CollisionTypeFactory).NONE
end

