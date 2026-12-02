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
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationBehaviorFactory
# java-import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.image.BaseImageAnimationFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorUtil
# java-import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-interfaces SpriteIndexedAnimationFactory ProceduralAnimationInterfaceFactoryInterface

# extends BaseImageAnimationFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SpriteIndexedAnimationFactory <: JObject
    animationFactorySpriteScaleUtil::Any
    basicColorArray::Any
    SpriteIndexedAnimationFactory() = new(nothing, nothing)
end


function initFieldsSpriteIndexedAnimationFactory(this::SpriteIndexedAnimationFactory)
    this.animationFactorySpriteScaleUtil = AllBinary.getInstance(AnimationFactorySpriteScaleUtil)
    this.basicColorArray = AllBinary.getInstance(BasicColorUtil).ZERO_ARRAY
    nothing
end


function createCWHDXY(::Type{SpriteIndexedAnimationFactory}, image::jOverloadType(:Image), basicColorArray, width, height, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        return AllBinary.newSpriteIndexedAnimationFactory(image, basicColorArray, AllBinary.getArrayInstance(PrimitiveIntUtil), width, height, dx, dy, animationBehaviorFactory)
end


function createCWH(::Type{SpriteIndexedAnimationFactory}, image::jOverloadType(:Image), basicColorArray, width, height, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        local spriteIndexedAnimationFactory = AllBinary.newSpriteIndexedAnimationFactory(image, basicColorArray, AllBinary.getArrayInstance(PrimitiveIntUtil), width, height, (0 % Int32), (0 % Int32), animationBehaviorFactory)
        AllBinary.initHWH(spriteIndexedAnimationFactory)
        return spriteIndexedAnimationFactory
end


function createWH(::Type{SpriteIndexedAnimationFactory}, image::jOverloadType(:Image), width, height, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        return AllBinary.newSpriteIndexedAnimationFactory(image, AllBinary.getInstance(BasicColorUtil).ZERO_ARRAY, AllBinary.getArrayInstance(PrimitiveIntUtil), width, height, (0 % Int32), (0 % Int32), animationBehaviorFactory)
end


function initSpriteIndexedAnimationFactory(this::SpriteIndexedAnimationFactory, image::jOverloadType(:Image), basicColorArray, sequenceArray, width, height, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        jInitBase(:BaseImageAnimationFactory, this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
        initFieldsSpriteIndexedAnimationFactory(this)
        this.basicColorArray = basicColorArray
        nothing
end

function newSpriteIndexedAnimationFactory(image::jOverloadType(:Image), basicColorArray, sequenceArray, width, height, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(SpriteIndexedAnimationFactory)
    this = SpriteIndexedAnimationFactory()
    initSpriteIndexedAnimationFactory(this, image, basicColorArray, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
    this
end


function initHWH(this::SpriteIndexedAnimationFactory)
        this.animationFactoryInitializationVisitor.dx = -(this.animationFactoryInitializationVisitor.width >> (2 % Int32))
        this.animationFactoryInitializationVisitor.dy = -(this.animationFactoryInitializationVisitor.height >> (2 % Int32))
        if AllBinary.isAndroid(AndroidUtil)
            this.animationFactoryInitializationVisitor.dx += (3 % Int32)
        end
        nothing
end


function getInstance(this::SpriteIndexedAnimationFactory, instanceId)
        local sprite = AllBinary.createImage(this.animationFactorySpriteScaleUtil, AllBinary.getImage(this), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight)
        if this.animationFactoryInitializationVisitor.dx != (0 % Int32) || this.animationFactoryInitializationVisitor.dy != (0 % Int32)
            return AllBinary.newAdjustedSpriteIndexedAnimation(sprite, AllBinary.getImage(this), this.basicColorArray, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        else
            return AllBinary.newSpriteIndexedAnimation(sprite, AllBinary.getImage(this), this.basicColorArray, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        end
end


function getInstanceAnimation(this::SpriteIndexedAnimationFactory, animationInterface::jOverloadType(:Animation))
        return AllBinary.getInstance(this, (0 % Int32))
end

