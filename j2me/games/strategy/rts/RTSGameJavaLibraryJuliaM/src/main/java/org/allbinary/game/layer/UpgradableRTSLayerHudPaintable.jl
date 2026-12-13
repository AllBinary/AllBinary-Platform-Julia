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
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.logic.java.character.CharArrayFactory
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.input.motion.button.CommonButtons

# extends SelectionHudPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UpgradableRTSLayerHudPaintable <: JObject
    PERCENT_pUpgradableRTSLayerHudPaintable::Any
    rtsLayer_pUpgradableRTSLayerHudPaintable::Any
    costY::Int32
    costY1::Int32
    percentCompleteX2_pUpgradableRTSLayerHudPaintable::Int32
    rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable::Any
    charHeight_pUpgradableRTSLayerHudPaintable::Int32
    charWidth_pUpgradableRTSLayerHudPaintable::Int32
    percentComplete_pUpgradableRTSLayerHudPaintable::Int32
    percentCompleteX_pUpgradableRTSLayerHudPaintable::Int32
    percentCompleteArray_pUpgradableRTSLayerHudPaintable::Any
    currentTotalDigits_pUpgradableRTSLayerHudPaintable::Int32
    UpgradableRTSLayerHudPaintable() = new(nothing, nothing, Int32(0), Int32(0), Int32(0), nothing, Int32(0), Int32(0), Int32(0), Int32(0), nothing, Int32(0))
end

const UpgradableRTSLayerHudPaintable_instanceValue = Ref{Any}(nothing)
const UpgradableRTSLayerHudPaintable_instanceSet = Ref(false)
function staticGet_instance(::Type{UpgradableRTSLayerHudPaintable})
    if !UpgradableRTSLayerHudPaintable_instanceSet[]
        UpgradableRTSLayerHudPaintable_instanceSet[] = true
        UpgradableRTSLayerHudPaintable_instanceValue[] = AllBinary.newUpgradableRTSLayerHudPaintable()
    end
    UpgradableRTSLayerHudPaintable_instanceValue[]
end
function staticSet_instance(::Type{UpgradableRTSLayerHudPaintable}, value)
    UpgradableRTSLayerHudPaintable_instanceSet[] = true
    UpgradableRTSLayerHudPaintable_instanceValue[] = value
end

function initFieldsUpgradableRTSLayerHudPaintable(this::UpgradableRTSLayerHudPaintable)
    this.PERCENT_pUpgradableRTSLayerHudPaintable = "%"
    this.rtsLayer_pUpgradableRTSLayerHudPaintable = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
    
    
    
    
    
    
    
    
    this.percentCompleteArray_pUpgradableRTSLayerHudPaintable = AllBinary.getZeroCharArray(AllBinary.getInstance(CharArrayFactory))
    
    nothing
end


function getInstance(::Type{UpgradableRTSLayerHudPaintable})
        return staticGet_instance(UpgradableRTSLayerHudPaintable)
end


function initUpgradableRTSLayerHudPaintable(this::UpgradableRTSLayerHudPaintable)
        jInitBase(:SelectionHudPaintable, this)
        initFieldsUpgradableRTSLayerHudPaintable(this)
        nothing
        nothing
end

function newUpgradableRTSLayerHudPaintable()
    initializeJavaClass(UpgradableRTSLayerHudPaintable)
    this = UpgradableRTSLayerHudPaintable()
    initUpgradableRTSLayerHudPaintable(this)
    this
end


function updateMeasurement(this::UpgradableRTSLayerHudPaintable, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.updateMeasurement, SelectionHudPaintable, this, graphics)
        local font = AllBinary.getFont(graphics)
        this.charHeight_pUpgradableRTSLayerHudPaintable = AllBinary.getHeight(font)
        this.charWidth_pUpgradableRTSLayerHudPaintable = AllBinary.defaultCharWidth(MyFontProcessor, font)
        nothing
end


function update(this::UpgradableRTSLayerHudPaintable)
        jSuperInvoke(AllBinary.update, SelectionHudPaintable, this)
        local commonButtons = AllBinary.getInstance(CommonButtons)
        this.costY = (jAdd(this.y, commonButtons.STANDARD_BUTTON_SIZE))
        this.costY1 = (jAdd(this.y, commonButtons.STANDARD_BUTTON_SIZE) - this.charHeight_pUpgradableRTSLayerHudPaintable)
        this.percentCompleteX2_pUpgradableRTSLayerHudPaintable = jAdd(this.imageX, commonButtons.STANDARD_BUTTON_SIZE) - this.charWidth_pUpgradableRTSLayerHudPaintable
        local displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
        if AllBinary.getLastWidth(displayInfoSingleton) > (320 % Int32)
            this.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable = AllBinary.newUpgradableWideRTSLayerPaintable(this)
        else
            this.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable = AllBinary.newRTSLayerCompositePaintable(this)
        end
        nothing
end


function updateSelectionInfo(this::UpgradableRTSLayerHudPaintable)
        local rtsLayer = (AllBinary.getRtsLayer(this))
        AllBinary.update(this.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable, rtsLayer)
        AllBinary.setAnimationInterface(this, AllBinary.getVerticleBuildAnimationInterface(rtsLayer))
        AllBinary.setName(this, AllBinary.getName(rtsLayer))
        nothing
end


function updateInfo(this::UpgradableRTSLayerHudPaintable)
        local rtsLayer = (AllBinary.getRtsLayer(this))
        this.percentComplete_pUpgradableRTSLayerHudPaintable = AllBinary.getPercentComplete(rtsLayer)
        if this.percentComplete_pUpgradableRTSLayerHudPaintable < (10 % Int32)
            this.percentCompleteX_pUpgradableRTSLayerHudPaintable = (32 % Int32)
        elseif this.percentComplete_pUpgradableRTSLayerHudPaintable < (100 % Int32)
            this.percentCompleteX_pUpgradableRTSLayerHudPaintable = (24 % Int32)
        else
            this.percentCompleteX_pUpgradableRTSLayerHudPaintable = (16 % Int32)
        end
        this.percentCompleteArray_pUpgradableRTSLayerHudPaintable = AllBinary.getCharArray(AllBinary.getPrimitiveLongUtil(this), this.percentComplete_pUpgradableRTSLayerHudPaintable)
        this.currentTotalDigits_pUpgradableRTSLayerHudPaintable = AllBinary.getCurrentTotalDigits(AllBinary.getPrimitiveLongUtil(this))
        nothing
end


function paint(this::UpgradableRTSLayerHudPaintable, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paint, SelectionHudPaintable, this, graphics)
        AllBinary.paint(this.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable, graphics)
        AllBinary.drawChars(graphics, this.percentCompleteArray_pUpgradableRTSLayerHudPaintable, (0 % Int32), this.currentTotalDigits_pUpgradableRTSLayerHudPaintable, jAdd(this.imageX, this.percentCompleteX_pUpgradableRTSLayerHudPaintable), this.costY, (0 % Int32))
        AllBinary.drawString(graphics, this.PERCENT_pUpgradableRTSLayerHudPaintable, this.percentCompleteX2_pUpgradableRTSLayerHudPaintable, this.costY, (0 % Int32))
        AllBinary.paintXY(AllBinary.getAnimationInterface(this), graphics, this.imageX, this.y)
        nothing
end


function setRtsLayer(this::UpgradableRTSLayerHudPaintable, rtsLayer::jOverloadType(:RTSLayer))
        this.rtsLayer_pUpgradableRTSLayerHudPaintable = rtsLayer
        nothing
end


function getRtsLayer(this::UpgradableRTSLayerHudPaintable)
        return this.rtsLayer_pUpgradableRTSLayerHudPaintable
end

