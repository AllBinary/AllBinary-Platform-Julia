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
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.game.Sprite
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.RotationAnimation
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.math.AngleInfo
# java-import org.allbinary.util.CircularIndexUtil

# extends RotationAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HackRotationSpriteIndexedAnimation <: JObject
    sprite::Any
    image::Any
    HackRotationSpriteIndexedAnimation() = new(nothing, nothing)
end


function initFieldsHackRotationSpriteIndexedAnimation(this::HackRotationSpriteIndexedAnimation)
    
    
    nothing
end


function initHackRotationSpriteIndexedAnimation(this::HackRotationSpriteIndexedAnimation, sprite::jOverloadType(:Sprite), image::jOverloadType(:Image), angleInfo::jOverloadType(:AngleInfo), animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:RotationAnimation, this, angleInfo, AllBinary.createInstance(CircularIndexUtil, jDivide((360 % Int32), AllBinary.getAngleIncrement(AllBinary.getAngleIncrementInfo(angleInfo)))), animationBehavior)
        initFieldsHackRotationSpriteIndexedAnimation(this)
        this.sprite = sprite
        this.image = image
        nothing
end

function newHackRotationSpriteIndexedAnimation(sprite::jOverloadType(:Sprite), image::jOverloadType(:Image), angleInfo::jOverloadType(:AngleInfo), animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(HackRotationSpriteIndexedAnimation)
    this = HackRotationSpriteIndexedAnimation()
    initHackRotationSpriteIndexedAnimation(this, sprite, image, angleInfo, animationBehavior)
    this
end


function getAnimationSize(this::HackRotationSpriteIndexedAnimation)
        return AllBinary.getSize(this)
end


function paintFrame(this::HackRotationSpriteIndexedAnimation, g::jOverloadType(:Graphics), frame, x, y)
        AllBinary.setFrame(this, frame)
        AllBinary.paintXY(this, g, x, y)
        nothing
end


function paintXY(this::HackRotationSpriteIndexedAnimation, g::jOverloadType(:Graphics), x, y)
        AllBinary.setPosition(this.sprite, x, y)
        AllBinary.paint(this, g)
        nothing
end


function paint(this::HackRotationSpriteIndexedAnimation, g::jOverloadType(:Graphics))
        AllBinary.paint(this.sprite, g)
        nothing
end


function nextRotation(this::HackRotationSpriteIndexedAnimation)
        AllBinary.nextFrame(this.sprite)
        nothing
end


function previousRotation(this::HackRotationSpriteIndexedAnimation)
        AllBinary.prevFrame(this.sprite)
        nothing
end


function getSize(this::HackRotationSpriteIndexedAnimation)
        return AllBinary.getRawFrameCount(this.sprite)
end


function setFrame(this::HackRotationSpriteIndexedAnimation, frame)
        AllBinary.setFrame(this.sprite, frame)
        nothing
end


function getFrame(this::HackRotationSpriteIndexedAnimation)
        return AllBinary.getFrame(this.sprite)
end


function setSequence(this::HackRotationSpriteIndexedAnimation, sequence)
        nothing
        nothing
end


function getSequence(this::HackRotationSpriteIndexedAnimation)
        return AllBinary.getArrayInstance(PrimitiveIntUtil)
end

