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
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.SingletonAnimationInterfaceFactory
# java-import org.allbinary.image.IndexedAnimationToImageArrayUtil

# extends SingletonAnimationInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ImageArraySingletonAnimationInterfaceFactory <: JObject
    ImageArraySingletonAnimationInterfaceFactory() = new()
end


function initFieldsImageArraySingletonAnimationInterfaceFactory(this::ImageArraySingletonAnimationInterfaceFactory)
    nothing
end


function initImageArraySingletonAnimationInterfaceFactory(this::ImageArraySingletonAnimationInterfaceFactory, imageArray)
        jInitBase(:SingletonAnimationInterfaceFactory, this, AllBinary.newImageArrayAnimation(imageArray, AllBinary.getInstance(AnimationBehavior)))
        nothing
end

function newImageArraySingletonAnimationInterfaceFactory(imageArray)
    initializeJavaClass(ImageArraySingletonAnimationInterfaceFactory)
    this = ImageArraySingletonAnimationInterfaceFactory()
    initImageArraySingletonAnimationInterfaceFactory(this, imageArray)
    this
end

