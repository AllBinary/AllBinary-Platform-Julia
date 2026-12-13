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
# java-import org.allbinary.game.layer.CostLayerInterfaceFactoryInterface
# java-import org.allbinary.game.rts.technology.event.TechEventListenerInterface
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.math.PrimitiveLongUtil
# java-import org.allbinary.logic.util.event.EventStrings
# java-interfaces RTSLayerCostAnimation TechEventListenerInterface UpdateMyFontInterface

# extends Animation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayerCostAnimation <: JObject
    logUtil::Any
    primitiveLongUtil_pRTSLayerCostAnimation::Any
    DOLLAR_pRTSLayerCostAnimation::Any
    image_pRTSLayerCostAnimation::Any
    layerInterfaceFactoryInterface_pRTSLayerCostAnimation::Any
    myFontProcessor_pRTSLayerCostAnimation::Any
    costString_pRTSLayerCostAnimation::Any
    len_pRTSLayerCostAnimation::Int32
    adjustedCostX_pRTSLayerCostAnimation::Int32
    fontHeight_pRTSLayerCostAnimation::Int32
    RTSLayerCostAnimation() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0), Int32(0), Int32(0))
end


function initFieldsRTSLayerCostAnimation(this::RTSLayerCostAnimation)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.primitiveLongUtil_pRTSLayerCostAnimation = AllBinary.createPowerOfTen(PrimitiveLongUtil, (10000 % Int32))
    this.DOLLAR_pRTSLayerCostAnimation = "\$"
    
    
    this.myFontProcessor_pRTSLayerCostAnimation = AllBinary.newUpdateMyFontProcessor(this)
    this.costString_pRTSLayerCostAnimation = AllBinary.getInstance(NullUtil).NULL_CHAR_ARRAY
    
    
    this.fontHeight_pRTSLayerCostAnimation = (0 % Int32)
    nothing
end


function initRTSLayerCostAnimation(this::RTSLayerCostAnimation, image::jOverloadType(:Image), layerInterfaceFactoryInterface::jOverloadType(:CostLayerInterfaceFactoryInterface))
        jInitBase(:Animation, this)
        initFieldsRTSLayerCostAnimation(this)
        this.image_pRTSLayerCostAnimation = image
        this.layerInterfaceFactoryInterface_pRTSLayerCostAnimation = layerInterfaceFactoryInterface
        AllBinary.update(this)
        nothing
end

function newRTSLayerCostAnimation(image::jOverloadType(:Image), layerInterfaceFactoryInterface::jOverloadType(:CostLayerInterfaceFactoryInterface))
    initializeJavaClass(RTSLayerCostAnimation)
    this = RTSLayerCostAnimation()
    initRTSLayerCostAnimation(this, image, layerInterfaceFactoryInterface)
    this
end


function updateMeasurement(this::RTSLayerCostAnimation, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.fontHeight_pRTSLayerCostAnimation = AllBinary.getHeight(font)
        this.adjustedCostX_pRTSLayerCostAnimation = AllBinary.stringWidth(font, this.DOLLAR_pRTSLayerCostAnimation)
        this.myFontProcessor_pRTSLayerCostAnimation = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function onEvent(this::RTSLayerCostAnimation, event::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onTechEvent(this::RTSLayerCostAnimation, event::jOverloadType(:AllBinaryEventObject))
        try
            AllBinary.update(this)
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, "onTechEvent", e)
        end
        nothing
end


function update(this::RTSLayerCostAnimation)
        this.len_pRTSLayerCostAnimation = (0 % Int32)
        this.costString_pRTSLayerCostAnimation = AllBinary.getCharArray(this.primitiveLongUtil_pRTSLayerCostAnimation, AllBinary.getCost(this.layerInterfaceFactoryInterface_pRTSLayerCostAnimation))
        this.len_pRTSLayerCostAnimation = AllBinary.getCurrentTotalDigits(this.primitiveLongUtil_pRTSLayerCostAnimation)
        nothing
end


function paintXY(this::RTSLayerCostAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.process(this.myFontProcessor_pRTSLayerCostAnimation, graphics)
        jSuperInvoke(AllBinary.paintXY, Animation, this, graphics, x, y)
        local adjustedCostY::Int32 = AllBinary.getHeight(this.image_pRTSLayerCostAnimation) - this.fontHeight_pRTSLayerCostAnimation
        local xa::Int32 = x + (2 % Int32)
        AllBinary.drawString(graphics, this.DOLLAR_pRTSLayerCostAnimation, xa, y + adjustedCostY, (0 % Int32))
        AllBinary.drawChars(graphics, this.costString_pRTSLayerCostAnimation, (0 % Int32), this.len_pRTSLayerCostAnimation, x + this.adjustedCostX_pRTSLayerCostAnimation, y + adjustedCostY, (0 % Int32))
        nothing
end

