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
# java-import javax.microedition.media.Player
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationBehaviorFactory
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.caption.CaptionIndexedAnimation
# java-import org.allbinary.animation.image.ImageAnimation
# java-import org.allbinary.graphics.color.BasicColorUtil
# java-import org.allbinary.image.AnimationFactoryImageScaleUtil
# java-import org.allbinary.image.sprite.AnimationFactorySpriteScaleUtil
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.media.ScaleProperties
# java-import org.allbinary.media.audio.Sound
# java-interfaces ImageCaptionIndexedAnimationFactory AnimationInterfaceFactoryInterface

mutable struct ImageCaptionIndexedAnimationFactory <: JObject
    animationFactoryImageScaleUtil::Any
    animationFactorySpriteScaleUtil::Any
    captionImage::Any
    spriteMovieImage::Any
    frameWidth::Int32
    frameHeight::Int32
    captionDx::Int32
    captionDy::Int32
    dx::Int32
    dy::Int32
    time::Int32
    soundInterface::Any
    scaleProperties::Any
    animationBehaviorFactory::Any
    ImageCaptionIndexedAnimationFactory() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, nothing)
end


function initFieldsImageCaptionIndexedAnimationFactory(this::ImageCaptionIndexedAnimationFactory)
    this.animationFactoryImageScaleUtil = AllBinary.getInstance(AnimationFactoryImageScaleUtil)
    this.animationFactorySpriteScaleUtil = AllBinary.getInstance(AnimationFactorySpriteScaleUtil)
    
    
    
    
    
    
    
    
    
    
    this.scaleProperties = staticGet_instance(ScaleProperties)
    
    nothing
end


function initImageCaptionIndexedAnimationFactory(this::ImageCaptionIndexedAnimationFactory, captionImage::jOverloadType(:Image), spriteMovieImage::jOverloadType(:Image), soundInterface::jOverloadType(:Sound), frameWidth, frameHeight, captionDx, captionDy, dx, dy, time, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        initFieldsImageCaptionIndexedAnimationFactory(this)
        if animationBehaviorFactory === AllBinary.getInstance(AnimationBehaviorFactory)
            AllBinary.log(ForcedLogUtil, "Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        end
        this.captionImage = captionImage
        this.spriteMovieImage = spriteMovieImage
        this.frameWidth = frameWidth
        this.frameHeight = frameHeight
        this.captionDx = captionDx
        this.captionDy = captionDy
        this.dx = dx
        this.dy = dy
        this.time = time
        this.soundInterface = soundInterface
        this.animationBehaviorFactory = animationBehaviorFactory
        nothing
end

function newImageCaptionIndexedAnimationFactory(captionImage::jOverloadType(:Image), spriteMovieImage::jOverloadType(:Image), soundInterface::jOverloadType(:Sound), frameWidth, frameHeight, captionDx, captionDy, dx, dy, time, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(ImageCaptionIndexedAnimationFactory)
    this = ImageCaptionIndexedAnimationFactory()
    initImageCaptionIndexedAnimationFactory(this, captionImage, spriteMovieImage, soundInterface, frameWidth, frameHeight, captionDx, captionDy, dx, dy, time, animationBehaviorFactory)
    this
end


function getInstance(this::ImageCaptionIndexedAnimationFactory, instanceId)
        local scaledImage = AllBinary.createImage(this.animationFactoryImageScaleUtil, this.captionImage, AllBinary.getWidth(this.captionImage), AllBinary.getHeight(this.captionImage), this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight)
        local animationInterface = AllBinary.newImageAnimation(scaledImage, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        local sprite = AllBinary.createImage(this.animationFactorySpriteScaleUtil, this.spriteMovieImage, this.frameWidth, this.frameHeight, this.scaleProperties.scaleWidth, this.scaleProperties.scaleHeight)
        local movieIndexedAnimationInterface = AllBinary.newSpriteIndexedAnimation(sprite, this.spriteMovieImage, AllBinary.getInstance(BasicColorUtil).ZERO_ARRAY, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        local player = AllBinary.getPlayerP(this.soundInterface)
        if player === nothing
            throw(jNewException("Exception", "Sound Was not Initialized"))
        end
        return AllBinary.newCaptionIndexedAnimation(animationInterface, movieIndexedAnimationInterface, player, this.captionDx, this.captionDy, this.dx, this.dy, this.time, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
end


function setInitialScale(this::ImageCaptionIndexedAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        this.scaleProperties = scaleProperties
        nothing
end

