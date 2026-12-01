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

# extends SelectionHudPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UpgradableRTSLayerHudPaintable <: JObject
    PERCENT::Any
    rtsLayer::Any
    costY::Int32
    costY1::Int32
    percentCompleteX2::Int32
    rtsLayerCompositePaintableLateInit::Any
    charHeight::Int32
    charWidth::Int32
    percentComplete::Int32
    percentCompleteX::Int32
    percentCompleteArray::Any
    currentTotalDigits::Int32
    UpgradableRTSLayerHudPaintable() = new()
end

const UpgradableRTSLayerHudPaintable_instanceValue = Ref{Any}(nothing)
const UpgradableRTSLayerHudPaintable_instanceSet = Ref(false)
function staticGet_instance(::Type{UpgradableRTSLayerHudPaintable})
    if !UpgradableRTSLayerHudPaintable_instanceSet[]
        UpgradableRTSLayerHudPaintable_instanceSet[] = true
        UpgradableRTSLayerHudPaintable_instanceValue[] = newUpgradableRTSLayerHudPaintable()
    end
    UpgradableRTSLayerHudPaintable_instanceValue[]
end
function staticSet_instance(::Type{UpgradableRTSLayerHudPaintable}, value)
    UpgradableRTSLayerHudPaintable_instanceSet[] = true
    UpgradableRTSLayerHudPaintable_instanceValue[] = value
end

function initFieldsUpgradableRTSLayerHudPaintable(this::UpgradableRTSLayerHudPaintable)
    this.PERCENT = nothing
    this.rtsLayer = nothing
    this.costY = Int32(0)
    this.costY1 = Int32(0)
    this.percentCompleteX2 = Int32(0)
    this.rtsLayerCompositePaintableLateInit = nothing
    this.charHeight = Int32(0)
    this.charWidth = Int32(0)
    this.percentComplete = Int32(0)
    this.percentCompleteX = Int32(0)
    this.percentCompleteArray = nothing
    this.currentTotalDigits = Int32(0)
    this.PERCENT = "%"
    this.rtsLayer = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
    this.costY = Int32(0)
    this.costY1 = Int32(0)
    this.percentCompleteX2 = Int32(0)
    this.rtsLayerCompositePaintableLateInit = nothing
    this.charHeight = Int32(0)
    this.charWidth = Int32(0)
    this.percentComplete = Int32(0)
    this.percentCompleteX = Int32(0)
    this.percentCompleteArray = AllBinary.getZeroCharArray(AllBinary.getInstance(CharArrayFactory))
    this.currentTotalDigits = Int32(0)
    nothing
end


function getInstance(::Type{UpgradableRTSLayerHudPaintable})
        return staticGet_instance(UpgradableRTSLayerHudPaintable)
end


function initUpgradableRTSLayerHudPaintable(this::UpgradableRTSLayerHudPaintable)
        initSelectionHudPaintable(this)
        initFieldsUpgradableRTSLayerHudPaintable(this)
        nothing
        nothing
end

function newUpgradableRTSLayerHudPaintable()
    this = UpgradableRTSLayerHudPaintable()
    initUpgradableRTSLayerHudPaintable(this)
    this
end


function updateMeasurement(this::UpgradableRTSLayerHudPaintable, graphics)
        AllBinary.updateMeasurement(this, graphics)
        local font = AllBinary.getFont(graphics)
        this.charHeight = AllBinary.getHeight(font)
        this.charWidth = AllBinary.defaultCharWidth(MyFontProcessor, font)
        nothing
end


function update(this::UpgradableRTSLayerHudPaintable)
        AllBinary.update(this)
        local commonButtons = AllBinary.getInstance(CommonButtons)
        this.costY = (this.y + commonButtons.STANDARD_BUTTON_SIZE)
        this.costY1 = (this.y + commonButtons.STANDARD_BUTTON_SIZE - this.charHeight)
        this.percentCompleteX2 = this.imageX + commonButtons.STANDARD_BUTTON_SIZE - this.charWidth
        local displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
        if AllBinary.getLastWidth(displayInfoSingleton) > Int32(320)
            this.rtsLayerCompositePaintableLateInit = newUpgradableWideRTSLayerPaintable(this)
        else
            this.rtsLayerCompositePaintableLateInit = newRTSLayerCompositePaintable(this)
        end
        nothing
end


function updateSelectionInfo(this::UpgradableRTSLayerHudPaintable)
        local rtsLayer = (AllBinary.getRtsLayer(this))
        AllBinary.update(this.rtsLayerCompositePaintableLateInit, rtsLayer)
        AllBinary.setAnimationInterface(this, AllBinary.getVerticleBuildAnimationInterface(rtsLayer))
        AllBinary.setName(this, AllBinary.getName(rtsLayer))
        nothing
end


function updateInfo(this::UpgradableRTSLayerHudPaintable)
        local rtsLayer = (AllBinary.getRtsLayer(this))
        this.percentComplete = AllBinary.getPercentComplete(rtsLayer)
        if this.percentComplete < Int32(10)
            this.percentCompleteX = Int32(32)
        elseif this.percentComplete < Int32(100)
            this.percentCompleteX = Int32(24)
        else
            this.percentCompleteX = Int32(16)
        end
        this.percentCompleteArray = AllBinary.getCharArray(AllBinary.getPrimitiveLongUtil(this), this.percentComplete)
        this.currentTotalDigits = AllBinary.getCurrentTotalDigits(AllBinary.getPrimitiveLongUtil(this))
        nothing
end


function paint(this::UpgradableRTSLayerHudPaintable, graphics)
        AllBinary.paint(this, graphics)
        AllBinary.paint(this.rtsLayerCompositePaintableLateInit, graphics)
        AllBinary.drawChars(graphics, this.percentCompleteArray, Int32(0), this.currentTotalDigits, this.imageX + this.percentCompleteX, this.costY, Int32(0))
        AllBinary.drawString(graphics, this.PERCENT, this.percentCompleteX2, this.costY, Int32(0))
        AllBinary.paintXY(AllBinary.getAnimationInterface(this), graphics, this.imageX, this.y)
        nothing
end


function setRtsLayer(this::UpgradableRTSLayerHudPaintable, rtsLayer)
        this.rtsLayer = rtsLayer
        nothing
end


function getRtsLayer(this::UpgradableRTSLayerHudPaintable)
        return this.rtsLayer
end

