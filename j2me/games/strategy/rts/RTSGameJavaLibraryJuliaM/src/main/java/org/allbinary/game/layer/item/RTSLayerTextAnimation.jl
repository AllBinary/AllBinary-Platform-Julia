#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.item
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-interfaces RTSLayerTextAnimation UpdateMyFontInterface

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayerTextAnimation <: JObject
    image_pRTSLayerTextAnimation::Any
    text_pRTSLayerTextAnimation::Any
    myFontProcessor_pRTSLayerTextAnimation::Any
    fontHeight_pRTSLayerTextAnimation::Int32
    RTSLayerTextAnimation() = new(nothing, nothing, nothing, Int32(0))
end


function initFieldsRTSLayerTextAnimation(this::RTSLayerTextAnimation)
    
    
    this.myFontProcessor_pRTSLayerTextAnimation = AllBinary.newUpdateMyFontProcessor(this)
    this.fontHeight_pRTSLayerTextAnimation = (0 % Int32)
    nothing
end


function initRTSLayerTextAnimation(this::RTSLayerTextAnimation, text, image::jOverloadType(:Image))
        jInitBase(:Animation, this)
        initFieldsRTSLayerTextAnimation(this)
        this.text_pRTSLayerTextAnimation = text
        this.image_pRTSLayerTextAnimation = image
        nothing
end

function newRTSLayerTextAnimation(text, image::jOverloadType(:Image))
    initializeJavaClass(RTSLayerTextAnimation)
    this = RTSLayerTextAnimation()
    initRTSLayerTextAnimation(this, text, image)
    this
end


function updateMeasurement(this::RTSLayerTextAnimation, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.fontHeight_pRTSLayerTextAnimation = AllBinary.getHeight(font)
        this.myFontProcessor_pRTSLayerTextAnimation = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function paintXY(this::RTSLayerTextAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.process(this.myFontProcessor_pRTSLayerTextAnimation, graphics)
        jSuperInvoke(AllBinary.paintXY, Animation, this, graphics, x, y)
        local adjustedCostY::Int32 = AllBinary.getHeight(this.image_pRTSLayerTextAnimation) - this.fontHeight_pRTSLayerTextAnimation
        AllBinary.drawString(graphics, this.text_pRTSLayerTextAnimation, x, y + adjustedCostY, (0 % Int32))
        nothing
end

