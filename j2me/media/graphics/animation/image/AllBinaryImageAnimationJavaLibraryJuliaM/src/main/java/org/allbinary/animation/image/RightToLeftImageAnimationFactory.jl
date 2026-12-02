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
# java-import org.allbinary.logic.math.PrimitiveIntUtil

# extends BaseImageAnimationFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RightToLeftImageAnimationFactory <: JObject
    RightToLeftImageAnimationFactory() = new()
end


function initFieldsRightToLeftImageAnimationFactory(this::RightToLeftImageAnimationFactory)
    nothing
end


function initRightToLeftImageAnimationFactory(this::RightToLeftImageAnimationFactory, image::jOverloadType(:Image), dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        jInitBase(:BaseImageAnimationFactory, this, image, AllBinary.getArrayInstance(PrimitiveIntUtil), AllBinary.getWidth(image), AllBinary.getHeight(image), dx, dy, animationBehaviorFactory)
        nothing
end

function newRightToLeftImageAnimationFactory(image::jOverloadType(:Image), dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(RightToLeftImageAnimationFactory)
    this = RightToLeftImageAnimationFactory()
    initRightToLeftImageAnimationFactory(this, image, dx, dy, animationBehaviorFactory)
    this
end


function getInstance(this::RightToLeftImageAnimationFactory, instanceId)
        local scaledImage = AllBinary.createImage(this.animationFactoryImageScaleUtil, AllBinary.getImage(this), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight)
        if this.animationFactoryInitializationVisitor.dx != (0 % Int32) || this.animationFactoryInitializationVisitor.dy != (0 % Int32)
            AllBinary.processAdjust(this.animationFactoryImageScaleUtil, this)
            return AllBinary.newAdjustedRightToLeftImageAnimation(scaledImage, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        else
            return AllBinary.newRightToLeftImageAnimation(scaledImage, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        end
end

