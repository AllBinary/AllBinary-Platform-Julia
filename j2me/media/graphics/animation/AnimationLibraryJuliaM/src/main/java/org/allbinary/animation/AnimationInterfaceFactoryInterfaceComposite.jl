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
# java-interfaces AnimationInterfaceFactoryInterfaceComposite AnimationInterfaceFactoryInterface

mutable struct AnimationInterfaceFactoryInterfaceComposite <: JObject
    animationInterfaceFactoryInterfaceArray::Any
    AnimationInterfaceFactoryInterfaceComposite() = new(nothing)
end


function initFieldsAnimationInterfaceFactoryInterfaceComposite(this::AnimationInterfaceFactoryInterfaceComposite)
    
    nothing
end


function initAnimationInterfaceFactoryInterfaceComposite(this::AnimationInterfaceFactoryInterfaceComposite, basicAnimationInterfaceFactoryInterfaceArray)
        initFieldsAnimationInterfaceFactoryInterfaceComposite(this)
        this.animationInterfaceFactoryInterfaceArray = basicAnimationInterfaceFactoryInterfaceArray
        nothing
end

function newAnimationInterfaceFactoryInterfaceComposite(basicAnimationInterfaceFactoryInterfaceArray)
    initializeJavaClass(AnimationInterfaceFactoryInterfaceComposite)
    this = AnimationInterfaceFactoryInterfaceComposite()
    initAnimationInterfaceFactoryInterfaceComposite(this, basicAnimationInterfaceFactoryInterfaceArray)
    this
end


function getInstance(this::AnimationInterfaceFactoryInterfaceComposite, instanceId)
        return AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
end


function getAnimationInterfaceFactoryInterfaceArray(this::AnimationInterfaceFactoryInterfaceComposite)
        return this.animationInterfaceFactoryInterfaceArray
end


function setInitialScale(this::AnimationInterfaceFactoryInterfaceComposite, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end

