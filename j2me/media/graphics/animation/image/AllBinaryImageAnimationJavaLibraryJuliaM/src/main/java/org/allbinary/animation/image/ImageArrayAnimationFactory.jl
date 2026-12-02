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
# package org.allbinary.animation.image
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.AnimationBehaviorFactory
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.media.ScaleProperties
# java-interfaces ImageArrayAnimationFactory AnimationInterfaceFactoryInterface

mutable struct ImageArrayAnimationFactory <: JObject
    dx::Int32
    dy::Int32
    imageArray::Any
    animationBehaviorFactory::Any
    ImageArrayAnimationFactory() = new(Int32(0), Int32(0), nothing, nothing)
end


function initFieldsImageArrayAnimationFactory(this::ImageArrayAnimationFactory)
    this.dx = (0 % Int32)
    this.dy = (0 % Int32)
    
    
    nothing
end


function initImageArrayAnimationFactory(this::ImageArrayAnimationFactory, imageArray, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        initFieldsImageArrayAnimationFactory(this)
        this.imageArray = imageArray
        this.animationBehaviorFactory = animationBehaviorFactory
        this.dx = dx
        this.dy = dy
        nothing
end

function newImageArrayAnimationFactory(imageArray, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(ImageArrayAnimationFactory)
    this = ImageArrayAnimationFactory()
    initImageArrayAnimationFactory(this, imageArray, dx, dy, animationBehaviorFactory)
    this
end


function getInstance(this::ImageArrayAnimationFactory, instanceId)
        if this.dx != (0 % Int32) || this.dy != (0 % Int32)
            return AllBinary.newAdjustedImageArrayAnimation(this.imageArray, this.dx, this.dy, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        else
            return AllBinary.newImageArrayAnimation(this.imageArray, AllBinary.getInstance(AnimationBehavior))
        end
end


function setInitialScale(this::ImageArrayAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end

