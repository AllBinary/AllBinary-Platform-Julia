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
# java-import org.allbinary.animation.AnimationBehaviorFactory

# extends BaseImageAnimationFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LeftToRightImageAnimationFactory <: JObject
    LeftToRightImageAnimationFactory() = new()
end


function initFieldsLeftToRightImageAnimationFactory(this::LeftToRightImageAnimationFactory)
    nothing
end


function initLeftToRightImageAnimationFactory(this::LeftToRightImageAnimationFactory, image::jOverloadType(:Image), sequenceArray, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        jInitBase(:BaseImageAnimationFactory, this, image, sequenceArray, AllBinary.getWidth(image), AllBinary.getHeight(image), dx, dy, animationBehaviorFactory)
        nothing
end

function newLeftToRightImageAnimationFactory(image::jOverloadType(:Image), sequenceArray, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(LeftToRightImageAnimationFactory)
    this = LeftToRightImageAnimationFactory()
    initLeftToRightImageAnimationFactory(this, image, sequenceArray, dx, dy, animationBehaviorFactory)
    this
end


function getInstance(this::LeftToRightImageAnimationFactory, instanceId)
        local scaledImage = AllBinary.createImage(this.animationFactoryImageScaleUtil, AllBinary.getImage(this), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight)
        if this.animationFactoryInitializationVisitor.dx != (0 % Int32) || this.animationFactoryInitializationVisitor.dy != (0 % Int32)
            AllBinary.processAdjust(this.animationFactoryImageScaleUtil, this)
            return AllBinary.newAdjustedLeftToRightImageAnimation(scaledImage, AllBinary.getSequenceArray(this), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        else
            return AllBinary.newLeftToRightImageAnimation(scaledImage, AllBinary.getSequenceArray(this), AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        end
end

