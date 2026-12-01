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

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayerTextAnimation <: JObject
    image::Any
    text::Any
    myFontProcessor::Any
    fontHeight::Int32
    RTSLayerTextAnimation() = new()
end


function initFieldsRTSLayerTextAnimation(this::RTSLayerTextAnimation)
    this.image = nothing
    this.text = nothing
    this.myFontProcessor = nothing
    this.fontHeight = Int32(0)
    
    
    this.myFontProcessor = newUpdateMyFontProcessor(this)
    this.fontHeight = Int32(0)
    nothing
end


function initRTSLayerTextAnimation(this::RTSLayerTextAnimation, text, image)
        initAnimation(this)
        initFieldsRTSLayerTextAnimation(this)
        this.text = text
        this.image = image
        nothing
end

function newRTSLayerTextAnimation(text, image)
    this = RTSLayerTextAnimation()
    initRTSLayerTextAnimation(this, text, image)
    this
end


function updateMeasurement(this::RTSLayerTextAnimation, graphics)
        local font = AllBinary.getFont(graphics)
        this.fontHeight = AllBinary.getHeight(font)
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function paintXY(this::RTSLayerTextAnimation, graphics, x, y)
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.paintXY(this, graphics, x, y)
        local adjustedCostY::Int32 = AllBinary.getHeight(this.image) - this.fontHeight
        AllBinary.drawString(graphics, this.text, x, y + adjustedCostY, Int32(0))
        nothing
end

