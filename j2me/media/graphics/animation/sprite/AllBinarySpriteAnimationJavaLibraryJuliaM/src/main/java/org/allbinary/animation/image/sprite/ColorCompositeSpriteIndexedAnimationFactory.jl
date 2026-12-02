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
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-interfaces ColorCompositeSpriteIndexedAnimationFactory ProceduralAnimationInterfaceFactoryInterface

# extends BaseImageAnimationFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ColorCompositeSpriteIndexedAnimationFactory <: JObject
    animationFactorySpriteScaleUtil::Any
    basicColorArray::Any
    ColorCompositeSpriteIndexedAnimationFactory() = new(nothing, nothing)
end


function initFieldsColorCompositeSpriteIndexedAnimationFactory(this::ColorCompositeSpriteIndexedAnimationFactory)
    this.animationFactorySpriteScaleUtil = AllBinary.getInstance(AnimationFactorySpriteScaleUtil)
    
    nothing
end


function initColorCompositeSpriteIndexedAnimationFactory(this::ColorCompositeSpriteIndexedAnimationFactory, image::jOverloadType(:Image), basicColorArray, width, height, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        jInitBase(:BaseImageAnimationFactory, this, image, AllBinary.getArrayInstance(PrimitiveIntUtil), width, height, (0 % Int32), (0 % Int32), animationBehaviorFactory)
        initFieldsColorCompositeSpriteIndexedAnimationFactory(this)
        this.basicColorArray = basicColorArray
        nothing
end

function newColorCompositeSpriteIndexedAnimationFactory(image::jOverloadType(:Image), basicColorArray, width, height, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(ColorCompositeSpriteIndexedAnimationFactory)
    this = ColorCompositeSpriteIndexedAnimationFactory()
    initColorCompositeSpriteIndexedAnimationFactory(this, image, basicColorArray, width, height, animationBehaviorFactory)
    this
end


function getInstance(this::ColorCompositeSpriteIndexedAnimationFactory, instanceId)
        local sprite = AllBinary.createImage(this.animationFactorySpriteScaleUtil, AllBinary.getImage(this), this.animationFactoryInitializationVisitor.width, this.animationFactoryInitializationVisitor.height, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight)
        return AllBinary.newSpriteIndexedAnimation(sprite, AllBinary.getImage(this), this.basicColorArray, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
end


function getInstanceAnimation(this::ColorCompositeSpriteIndexedAnimationFactory, animationInterface::jOverloadType(:Animation))
        return AllBinary.getInstance(this, (0 % Int32))
end

