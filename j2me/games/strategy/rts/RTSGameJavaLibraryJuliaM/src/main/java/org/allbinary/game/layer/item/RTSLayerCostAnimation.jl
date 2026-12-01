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
mutable struct RTSLayerCostAnimation <: JObject
    logUtil::Any
    primitiveLongUtil::Any
    DOLLAR::Any
    image::Any
    layerInterfaceFactoryInterface::Any
    myFontProcessor::Any
    costString::Any
    len::Int32
    adjustedCostX::Int32
    fontHeight::Int32
    RTSLayerCostAnimation() = new()
end


function initFieldsRTSLayerCostAnimation(this::RTSLayerCostAnimation)
    this.logUtil = nothing
    this.primitiveLongUtil = nothing
    this.DOLLAR = nothing
    this.image = nothing
    this.layerInterfaceFactoryInterface = nothing
    this.myFontProcessor = nothing
    this.costString = nothing
    this.len = Int32(0)
    this.adjustedCostX = Int32(0)
    this.fontHeight = Int32(0)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.primitiveLongUtil = AllBinary.createPowerOfTen(PrimitiveLongUtil, Int32(10000))
    this.DOLLAR = "\$"
    
    
    this.myFontProcessor = newUpdateMyFontProcessor(this)
    this.costString = AllBinary.getInstance(NullUtil).NULL_CHAR_ARRAY
    this.len = Int32(0)
    this.adjustedCostX = Int32(0)
    this.fontHeight = Int32(0)
    nothing
end


function initRTSLayerCostAnimation(this::RTSLayerCostAnimation, image, layerInterfaceFactoryInterface)
        initAnimation(this)
        initFieldsRTSLayerCostAnimation(this)
        this.image = image
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface
        AllBinary.update(this)
        nothing
end

function newRTSLayerCostAnimation(image, layerInterfaceFactoryInterface)
    this = RTSLayerCostAnimation()
    initRTSLayerCostAnimation(this, image, layerInterfaceFactoryInterface)
    this
end


function updateMeasurement(this::RTSLayerCostAnimation, graphics)
        local font = AllBinary.getFont(graphics)
        this.fontHeight = AllBinary.getHeight(font)
        this.adjustedCostX = AllBinary.stringWidth(font, this.DOLLAR)
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function onEvent(this::RTSLayerCostAnimation, event)
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onTechEvent(this::RTSLayerCostAnimation, event)
        try
            AllBinary.update(this)
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, "onTechEvent", e)
        end
        nothing
end


function update(this::RTSLayerCostAnimation)
        this.len = Int32(0)
        this.costString = AllBinary.getCharArray(this.primitiveLongUtil, AllBinary.getCost(this.layerInterfaceFactoryInterface))
        this.len = AllBinary.getCurrentTotalDigits(this.primitiveLongUtil)
        nothing
end


function paintXY(this::RTSLayerCostAnimation, graphics, x, y)
        AllBinary.process(this.myFontProcessor, graphics)
        AllBinary.paintXY(this, graphics, x, y)
        local adjustedCostY::Int32 = AllBinary.getHeight(this.image) - this.fontHeight
        local xa::Int32 = x + Int32(2)
        AllBinary.drawString(graphics, this.DOLLAR, xa, y + adjustedCostY, Int32(0))
        AllBinary.drawChars(graphics, this.costString, Int32(0), this.len, x + this.adjustedCostX, y + adjustedCostY, Int32(0))
        nothing
end

