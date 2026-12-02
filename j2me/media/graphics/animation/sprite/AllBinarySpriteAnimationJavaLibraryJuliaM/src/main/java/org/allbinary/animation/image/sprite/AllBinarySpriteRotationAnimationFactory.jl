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
# package org.allbinary.animation.image.sprite
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.game.Sprite
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationBehaviorFactory
# java-import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.image.BaseImageAnimationFactory
# java-import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-interfaces AllBinarySpriteRotationAnimationFactory ProceduralAnimationInterfaceFactoryInterface

# extends BaseImageAnimationFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AllBinarySpriteRotationAnimationFactory <: JObject
    animationFactorySpriteScaleUtil::Any
    AllBinarySpriteRotationAnimationFactory() = new(nothing)
end


function initFieldsAllBinarySpriteRotationAnimationFactory(this::AllBinarySpriteRotationAnimationFactory)
    this.animationFactorySpriteScaleUtil = AllBinary.getInstance(AnimationFactorySpriteScaleUtil)
    nothing
end


function createWHDY(::Type{AllBinarySpriteRotationAnimationFactory}, image::jOverloadType(:Image), dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        local spriteRotationAnimationFactory = AllBinary.newAllBinarySpriteRotationAnimationFactory(image, AllBinary.getArrayInstance(PrimitiveIntUtil), (AllBinary.getHeight(image) >> (2 % Int32)), (AllBinary.getHeight(image) >> (2 % Int32)), (0 % Int32), (0 % Int32), animationBehaviorFactory)
        AllBinary.initWH(spriteRotationAnimationFactory, dx, dy)
        return spriteRotationAnimationFactory
end


function createWH(::Type{AllBinarySpriteRotationAnimationFactory}, image::jOverloadType(:Image), animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        return AllBinary.createWHDY(AllBinarySpriteRotationAnimationFactory, image, (0 % Int32), (0 % Int32), animationBehaviorFactory)
end


function createDXY(::Type{AllBinarySpriteRotationAnimationFactory}, image::jOverloadType(:Image), dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        local spriteRotationAnimationFactory = AllBinary.newAllBinarySpriteRotationAnimationFactory(image, AllBinary.getArrayInstance(PrimitiveIntUtil), AllBinary.getHeight(image), AllBinary.getHeight(image), (0 % Int32), (0 % Int32), animationBehaviorFactory)
        AllBinary.init(spriteRotationAnimationFactory, dx, dy)
        return spriteRotationAnimationFactory
end


function createDXYQ(::Type{AllBinarySpriteRotationAnimationFactory}, image::jOverloadType(:Image), dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        local spriteRotationAnimationFactory = AllBinary.newAllBinarySpriteRotationAnimationFactory(image, AllBinary.getArrayInstance(PrimitiveIntUtil), (AllBinary.getHeight(image) >> (2 % Int32)), (AllBinary.getHeight(image) >> (2 % Int32)), (0 % Int32), (0 % Int32), animationBehaviorFactory)
        AllBinary.init(spriteRotationAnimationFactory, dx, dy)
        return spriteRotationAnimationFactory
end


function createQ(::Type{AllBinarySpriteRotationAnimationFactory}, image::jOverloadType(:Image), animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        return AllBinary.newAllBinarySpriteRotationAnimationFactory(image, AllBinary.getArrayInstance(PrimitiveIntUtil), (AllBinary.getHeight(image) >> (2 % Int32)), (AllBinary.getHeight(image) >> (2 % Int32)), (0 % Int32), (0 % Int32), animationBehaviorFactory)
end


function createWHF(::Type{AllBinarySpriteRotationAnimationFactory}, image::jOverloadType(:Image), animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        return AllBinary.newAllBinarySpriteRotationAnimationFactory(image, AllBinary.getArrayInstance(PrimitiveIntUtil), AllBinary.getHeight(image), AllBinary.getHeight(image), (0 % Int32), (0 % Int32), animationBehaviorFactory)
end


function initAllBinarySpriteRotationAnimationFactory(this::AllBinarySpriteRotationAnimationFactory, image::jOverloadType(:Image), sequenceArray, width, height, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        jInitBase(:BaseImageAnimationFactory, this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
        initFieldsAllBinarySpriteRotationAnimationFactory(this)
        if animationBehaviorFactory === AllBinary.getInstance(AnimationBehaviorFactory)
            AllBinary.log(ForcedLogUtil, "Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        end
        nothing
end

function newAllBinarySpriteRotationAnimationFactory(image::jOverloadType(:Image), sequenceArray, width, height, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(AllBinarySpriteRotationAnimationFactory)
    this = AllBinarySpriteRotationAnimationFactory()
    initAllBinarySpriteRotationAnimationFactory(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
    this
end


function init(this::AllBinarySpriteRotationAnimationFactory, dx, dy)
        this.animationFactoryInitializationVisitor.dx = dx
        this.animationFactoryInitializationVisitor.dy = dy
        nothing
end


function initWH(this::AllBinarySpriteRotationAnimationFactory, dx, dy)
        AllBinary.init(this, dx, dy)
        this.animationFactoryInitializationVisitor.dx += jDivide(-this.animationFactoryInitializationVisitor.width, (5 % Int32))
        this.animationFactoryInitializationVisitor.dy += jDivide(-this.animationFactoryInitializationVisitor.height, (5 % Int32))
        nothing
end


function getInstance(this::AllBinarySpriteRotationAnimationFactory, instanceId)
        local sprite = AllBinary.createImage(this.animationFactorySpriteScaleUtil, AllBinary.getImage(this), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight)
        if this.animationFactoryInitializationVisitor.dx != (0 % Int32) || this.animationFactoryInitializationVisitor.dy != (0 % Int32)
            return AllBinary.newAllBinaryAdjustedSpriteRotationAnimation(sprite, AllBinary.getImage(this), this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        else
            return AllBinary.newAllBinarySpriteRotationAnimation(sprite, AllBinary.getImage(this), AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        end
end


function getInstanceAnimation(this::AllBinarySpriteRotationAnimationFactory, animationInterface::jOverloadType(:Animation))
        return AllBinary.getInstance(this, (0 % Int32))
end

