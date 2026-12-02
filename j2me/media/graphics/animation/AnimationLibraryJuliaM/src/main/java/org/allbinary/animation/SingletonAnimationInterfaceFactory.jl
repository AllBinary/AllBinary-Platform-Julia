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
# package org.allbinary.animation
# java-import org.allbinary.media.ScaleProperties
# java-interfaces SingletonAnimationInterfaceFactory AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface

mutable struct SingletonAnimationInterfaceFactory <: JObject
    animationInterface::Any
    SingletonAnimationInterfaceFactory() = new(nothing)
end


function initFieldsSingletonAnimationInterfaceFactory(this::SingletonAnimationInterfaceFactory)
    
    nothing
end


function initSingletonAnimationInterfaceFactory(this::SingletonAnimationInterfaceFactory, animationInterface::jOverloadType(:Animation))
        initFieldsSingletonAnimationInterfaceFactory(this)
        this.animationInterface = animationInterface
        nothing
end

function newSingletonAnimationInterfaceFactory(animationInterface::jOverloadType(:Animation))
    initializeJavaClass(SingletonAnimationInterfaceFactory)
    this = SingletonAnimationInterfaceFactory()
    initSingletonAnimationInterfaceFactory(this, animationInterface)
    this
end


function getInstance(this::SingletonAnimationInterfaceFactory, instanceId)
        return this.animationInterface
end


function getInstanceAnimation(this::SingletonAnimationInterfaceFactory, animationInterface::jOverloadType(:Animation))
        return this.animationInterface
end


function setInitialScale(this::SingletonAnimationInterfaceFactory, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end

