#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.animation.text
# java-import javax.microedition.lcdui.Font
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationBehaviorFactory
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.media.ScaleProperties
# java-interfaces CustomTextAnimationFactory AnimationInterfaceFactoryInterface

mutable struct CustomTextAnimationFactory <: JObject
    logUtil::Any
    animationBehaviorFactory::Any
    basicColor::Any
    text::Any
    initScaleHeight::Int32
    dx::Int32
    dy::Int32
    font::Any
    scaleProperties::Any
    CustomTextAnimationFactory() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0), nothing, nothing)
end


function initFieldsCustomTextAnimationFactory(this::CustomTextAnimationFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    this.basicColor = AllBinary.getInstance(BasicColorFactory).BLACK
    
    
    this.dx = (0 % Int32)
    this.dy = (0 % Int32)
    
    
    nothing
end


function createDXY(::Type{CustomTextAnimationFactory}, text, fontSize, dx, dy, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        local customTextAnimationFactory = AllBinary.newCustomTextAnimationFactory(text, fontSize, animationBehaviorFactory)
        customTextAnimationFactory.dx = dx
        customTextAnimationFactory.dy = dy
        return customTextAnimationFactory
end


function initCustomTextAnimationFactory(this::CustomTextAnimationFactory, text, fontSize, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        initFieldsCustomTextAnimationFactory(this)
        this.scaleProperties = AllBinary.newScaleProperties()
        this.text = text
        this.scaleProperties.scaleHeight = fontSize - (jDivide(fontSize, (4 % Int32)))
        this.initScaleHeight = this.scaleProperties.scaleHeight
        this.animationBehaviorFactory = animationBehaviorFactory
        this.font = AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_PLAIN(Font), this.initScaleHeight)
        nothing
end

function newCustomTextAnimationFactory(text, fontSize, animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(CustomTextAnimationFactory)
    this = CustomTextAnimationFactory()
    initCustomTextAnimationFactory(this, text, fontSize, animationBehaviorFactory)
    this
end


function getInstance(this::CustomTextAnimationFactory, instanceId)
        local customTextAnimation = nothing
        if this.dx != (0 % Int32) || this.dy != (0 % Int32)
            customTextAnimation = AllBinary.newAdjustCustomTextAnimation(this.text, this.scaleProperties.scaleHeight, this.dx, this.dy, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        else
            customTextAnimation = AllBinary.newCustomTextAnimation(this.text, this.scaleProperties.scaleHeight, AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
        end
        AllBinary.setBasicColorP(customTextAnimation, this.basicColor)
        return customTextAnimation
end


function setInitialScale(this::CustomTextAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end


function getWidth(this::CustomTextAnimationFactory)
        return AllBinary.stringWidth(this.font, this.text)
end


function getHeight(this::CustomTextAnimationFactory)
        return AllBinary.getHeight(this.font)
end

