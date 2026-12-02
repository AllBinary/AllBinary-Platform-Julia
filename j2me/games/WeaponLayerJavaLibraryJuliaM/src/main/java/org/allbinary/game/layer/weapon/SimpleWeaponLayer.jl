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
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.animation.NullIndexedAnimationFactory
# java-import org.allbinary.game.combat.damage.ExplosionResources
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.physics.movement.Movement
# java-import org.allbinary.view.ViewPositionBase

# extends WeaponLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SimpleWeaponLayer <: JObject
    SimpleWeaponLayer() = new()
end


function initFieldsSimpleWeaponLayer(this::SimpleWeaponLayer)
    nothing
end


function createDestroyed(::Type{SimpleWeaponLayer})
        return AllBinary.getInstanceAnimation(AllBinary.getProcedural(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.getInstance(ExplosionResources).THIRD_EXPLOSION_RESOURCE), AllBinary.getInstance(AllBinary.getFactoryInstance(NullIndexedAnimationFactory), (0 % Int32)))
end


function initSimpleWeaponLayer(this::SimpleWeaponLayer, name, remoteInfo::jOverloadType(:RemoteInfo), multiPlayerType, movement::jOverloadType(:Movement), animationInterface::jOverloadType(:Animation), destroyedAnimationInterface::jOverloadType(:Animation), rectangle::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase))
        jInitBase(:WeaponLayer, this, name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition)
        AllBinary.setCollidableInferface(this, AllBinary.newCollidableWeaponBehavior(true))
        nothing
end

function newSimpleWeaponLayer(name, remoteInfo::jOverloadType(:RemoteInfo), multiPlayerType, movement::jOverloadType(:Movement), animationInterface::jOverloadType(:Animation), destroyedAnimationInterface::jOverloadType(:Animation), rectangle::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase))
    initializeJavaClass(SimpleWeaponLayer)
    this = SimpleWeaponLayer()
    initSimpleWeaponLayer(this, name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition)
    this
end

