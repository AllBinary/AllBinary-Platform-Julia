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
# java-import org.allbinary.animation.image.BaseImageAnimationFactory
# java-import org.allbinary.graphics.color.BasicColorUtil
# java-import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil
# java-import org.allbinary.logic.math.PrimitiveIntUtil

# extends BaseImageAnimationFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OneRowSpriteIndexedAnimationFactory <: JObject
    animationFactorySpriteScaleUtil::Any
    OneRowSpriteIndexedAnimationFactory() = new(nothing)
end


function initFieldsOneRowSpriteIndexedAnimationFactory(this::OneRowSpriteIndexedAnimationFactory)
    this.animationFactorySpriteScaleUtil = AllBinary.getInstance(AnimationFactorySpriteScaleUtil)
    nothing
end


function createFactoryDX(::Type{OneRowSpriteIndexedAnimationFactory}, image::jOverloadType(:Image), dx, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        local oneRowSpriteIndexedAnimationFactory = AllBinary.newOneRowSpriteIndexedAnimationFactory(image, AllBinary.getArrayInstance(PrimitiveIntUtil), AllBinary.getHeight(image), AllBinary.getHeight(image), (0 % Int32), (0 % Int32), animationBehaviorFactory)
        AllBinary.initW(oneRowSpriteIndexedAnimationFactory, dx)
        return oneRowSpriteIndexedAnimationFactory
end


function createFactoryDXY(::Type{OneRowSpriteIndexedAnimationFactory}, image::jOverloadType(:Image), dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        local oneRowSpriteIndexedAnimationFactory = AllBinary.newOneRowSpriteIndexedAnimationFactory(image, AllBinary.getArrayInstance(PrimitiveIntUtil), AllBinary.getHeight(image), AllBinary.getHeight(image), (0 % Int32), (0 % Int32), animationBehaviorFactory)
        AllBinary.init(oneRowSpriteIndexedAnimationFactory, dx, dy)
        return oneRowSpriteIndexedAnimationFactory
end


function createFactoryWH(::Type{OneRowSpriteIndexedAnimationFactory}, image::jOverloadType(:Image), width, height, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        return AllBinary.newOneRowSpriteIndexedAnimationFactory(image, AllBinary.getArrayInstance(PrimitiveIntUtil), width, height, (0 % Int32), (0 % Int32), animationBehaviorFactory)
end


function createFactory(::Type{OneRowSpriteIndexedAnimationFactory}, image::jOverloadType(:Image), animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        return AllBinary.newOneRowSpriteIndexedAnimationFactory(image, AllBinary.getArrayInstance(PrimitiveIntUtil), AllBinary.getHeight(image), AllBinary.getHeight(image), (0 % Int32), (0 % Int32), animationBehaviorFactory)
end


function initOneRowSpriteIndexedAnimationFactory(this::OneRowSpriteIndexedAnimationFactory, image::jOverloadType(:Image), sequenceArray, width, height, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        jInitBase(:BaseImageAnimationFactory, this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
        initFieldsOneRowSpriteIndexedAnimationFactory(this)
        nothing
end

function newOneRowSpriteIndexedAnimationFactory(image::jOverloadType(:Image), sequenceArray, width, height, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(OneRowSpriteIndexedAnimationFactory)
    this = OneRowSpriteIndexedAnimationFactory()
    initOneRowSpriteIndexedAnimationFactory(this, image, sequenceArray, width, height, dx, dy, animationBehaviorFactory)
    this
end


function init(this::OneRowSpriteIndexedAnimationFactory, dx, dy)
        this.animationFactoryInitializationVisitor.dx = dx
        this.animationFactoryInitializationVisitor.dy = dy
        nothing
end


function initW(this::OneRowSpriteIndexedAnimationFactory, dx)
        AllBinary.init(this, dx, (0 % Int32))
        this.animationFactoryInitializationVisitor.dx += -(this.animationFactoryInitializationVisitor.width >> (2 % Int32))
        nothing
end


function getInstance(this::OneRowSpriteIndexedAnimationFactory, instanceId)
        local sprite = AllBinary.createImage(this.animationFactorySpriteScaleUtil, AllBinary.getImage(this), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight)
        if this.animationFactoryInitializationVisitor.dx != (0 % Int32) || this.animationFactoryInitializationVisitor.dy != (0 % Int32)
            return AllBinary.newAdjustedSpriteIndexedAnimation(sprite, AllBinary.getImage(this), AllBinary.getInstance(BasicColorUtil).ZERO_ARRAY, this.animationFactoryInitializationVisitor.dx, this.animationFactoryInitializationVisitor.dy, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        else
            return AllBinary.newSpriteIndexedAnimation(sprite, AllBinary.getImage(this), AllBinary.getInstance(BasicColorUtil).ZERO_ARRAY, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        end
end

