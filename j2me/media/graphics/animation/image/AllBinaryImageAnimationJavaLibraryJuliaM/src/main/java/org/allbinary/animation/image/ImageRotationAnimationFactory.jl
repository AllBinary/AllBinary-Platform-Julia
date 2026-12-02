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
# java-import org.allbinary.game.configuration.GameConfigurationCentral
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.math.AngleFactory
# java-import org.allbinary.math.AngleInfo

# extends BaseImageAnimationFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ImageRotationAnimationFactory <: JObject
    angleIncrement::Int16
    ImageRotationAnimationFactory() = new(Int16(0))
end


function initFieldsImageRotationAnimationFactory(this::ImageRotationAnimationFactory)
    
    nothing
end


function initImageRotationAnimationFactory(this::ImageRotationAnimationFactory, image::jOverloadType(:Image), width, height, dx, dy, angleIncrement, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        jInitBase(:BaseImageAnimationFactory, this, image, AllBinary.getArrayInstance(PrimitiveIntUtil), width, height, (0 % Int32), (0 % Int32), animationBehaviorFactory)
        initFieldsImageRotationAnimationFactory(this)
        this.angleIncrement = angleIncrement
        this.animationFactoryInitializationVisitor.dx = dx
        this.animationFactoryInitializationVisitor.dy = dy
        nothing
end

function newImageRotationAnimationFactory(image::jOverloadType(:Image), width, height, dx, dy, angleIncrement, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(ImageRotationAnimationFactory)
    this = ImageRotationAnimationFactory()
    initImageRotationAnimationFactory(this, image, width, height, dx, dy, angleIncrement, animationBehaviorFactory)
    this
end


function getInstance(this::ImageRotationAnimationFactory, instanceId)
        if this.animationFactoryInitializationVisitor.dx != (0 % Int32) || this.animationFactoryInitializationVisitor.dy != (0 % Int32)
            AllBinary.processAdjust(this.animationFactoryImageScaleUtil, this)
            return AllBinary.newAdjustedImageBaseRotationAnimation(AllBinary.getImage(this), AllBinary.getInstance(AngleInfo, this.angleIncrement), AllBinary.getInstance(AngleFactory).TOTAL_ANGLE, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        else
            return AllBinary.newImageBaseRotationAnimation(AllBinary.getImage(this), AllBinary.getInstance(AngleInfo, this.angleIncrement), AllBinary.getInstance(AngleFactory).TOTAL_ANGLE, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        end
end


function getAngleIncrementP(this::ImageRotationAnimationFactory)
        return this.angleIncrement
end

