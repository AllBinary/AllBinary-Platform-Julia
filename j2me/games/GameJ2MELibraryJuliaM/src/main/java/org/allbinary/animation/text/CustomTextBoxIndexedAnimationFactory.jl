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
# java-import javax.microedition.lcdui.TextField
# java-import org.allbinary.graphics.form.item.CustomTextBox
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.game.canvas.ABToGBUtil
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.media.ScaleProperties
# java-interfaces CustomTextBoxIndexedAnimationFactory AnimationInterfaceFactoryInterface

mutable struct CustomTextBoxIndexedAnimationFactory <: JObject
    logUtil::Any
    scaleProperties::Any
    maxLength::Int32
    CustomTextBoxIndexedAnimationFactory() = new(nothing, nothing, Int32(0))
end


function initFieldsCustomTextBoxIndexedAnimationFactory(this::CustomTextBoxIndexedAnimationFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    nothing
end


function initCustomTextBoxIndexedAnimationFactory(this::CustomTextBoxIndexedAnimationFactory, fontSize, maxLength)
        initFieldsCustomTextBoxIndexedAnimationFactory(this)
        this.scaleProperties = AllBinary.newScaleProperties()
        this.scaleProperties.scaleHeight = fontSize
        this.maxLength = maxLength
        nothing
end

function newCustomTextBoxIndexedAnimationFactory(fontSize, maxLength)
    initializeJavaClass(CustomTextBoxIndexedAnimationFactory)
    this = CustomTextBoxIndexedAnimationFactory()
    initCustomTextBoxIndexedAnimationFactory(this, fontSize, maxLength)
    this
end


function getInstance(this::CustomTextBoxIndexedAnimationFactory, instanceId)
        local abToGBUtil = AllBinary.getInstance(ABToGBUtil)
        local abCanvas = (abToGBUtil.abCanvas)
        local font = AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_PLAIN(Font), this.scaleProperties.scaleHeight)
        local customTextBox = AllBinary.newCustomTextBox2(AllBinary.getCustomCommandListener(abCanvas), AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(StringUtil).EMPTY_STRING, this.maxLength, staticGet_ANY(TextField), font, AllBinary.getBackgroundBasicColor(AllBinary.getLayerManager(abCanvas)), AllBinary.getForegroundBasicColor(AllBinary.getLayerManager(abCanvas)))
        return AllBinary.newCustomTextBoxIndexedAnimation(customTextBox)
end


function setInitialScale(this::CustomTextBoxIndexedAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        local fontSize::Int32 = this.scaleProperties.scaleHeight
        this.scaleProperties = scaleProperties
        if this.scaleProperties.scaleHeight < (6 % Int32)
            this.scaleProperties.scaleHeight = fontSize
        end
        nothing
end

