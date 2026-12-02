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
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.physics.movement.Movement
# java-import org.allbinary.view.ViewPositionBase

# extends WeaponLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DamageWeaponLayer <: JObject
    DamageWeaponLayer() = new()
end


function initFieldsDamageWeaponLayer(this::DamageWeaponLayer)
    nothing
end


function initDamageWeaponLayer(this::DamageWeaponLayer, name, remoteInfo::jOverloadType(:RemoteInfo), movement::jOverloadType(:Movement), animationInterface::jOverloadType(:Animation), destroyedAnimationInterface::jOverloadType(:Animation), rectangle::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase), username, actorSessionId, id, multiPlayerType)
        jInitBase(:WeaponLayer, this, name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition)
        AllBinary.setCollidableInferface(this, AllBinary.newCollidableDamageWeaponBehavior(true))
        nothing
end

function newDamageWeaponLayer(name, remoteInfo::jOverloadType(:RemoteInfo), movement::jOverloadType(:Movement), animationInterface::jOverloadType(:Animation), destroyedAnimationInterface::jOverloadType(:Animation), rectangle::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase), username, actorSessionId, id, multiPlayerType)
    initializeJavaClass(DamageWeaponLayer)
    this = DamageWeaponLayer()
    initDamageWeaponLayer(this, name, remoteInfo, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition, username, actorSessionId, id, multiPlayerType)
    this
end

