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
mutable struct RTSLayerHudPaintable <: JObject
    weaponProperties::Any
    rtsLayer::Any
    costY::Int32
    costY1::Int32
    fontHeight::Int32
    RTSLayerHudPaintable() = new()
end

const RTSLayerHudPaintable_instanceValue = Ref{Any}(nothing)
const RTSLayerHudPaintable_instanceSet = Ref(false)
function staticGet_instance(::Type{RTSLayerHudPaintable})
    if !RTSLayerHudPaintable_instanceSet[]
        RTSLayerHudPaintable_instanceSet[] = true
        RTSLayerHudPaintable_instanceValue[] = newRTSLayerHudPaintable()
    end
    RTSLayerHudPaintable_instanceValue[]
end
function staticSet_instance(::Type{RTSLayerHudPaintable}, value)
    RTSLayerHudPaintable_instanceSet[] = true
    RTSLayerHudPaintable_instanceValue[] = value
end

function initFieldsRTSLayerHudPaintable(this::RTSLayerHudPaintable)
    this.weaponProperties = nothing
    this.rtsLayer = nothing
    this.costY = Int32(0)
    this.costY1 = Int32(0)
    this.fontHeight = Int32(0)
    this.weaponProperties = AllBinary.getArrayInstance(AllBinary.getInstance(StringUtil))
    this.rtsLayer = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
    this.costY = Int32(0)
    this.costY1 = Int32(0)
    this.fontHeight = Int32(0)
    nothing
end


function getInstance(::Type{RTSLayerHudPaintable})
        return staticGet_instance(RTSLayerHudPaintable)
end


function initRTSLayerHudPaintable(this::RTSLayerHudPaintable)
        initSelectionHudPaintable(this)
        initFieldsRTSLayerHudPaintable(this)
        nothing
        nothing
end

function newRTSLayerHudPaintable()
    this = RTSLayerHudPaintable()
    initRTSLayerHudPaintable(this)
    this
end


function updateMeasurement(this::RTSLayerHudPaintable, graphics)
        AllBinary.updateMeasurement(this, graphics)
        local font = AllBinary.getFont(graphics)
        this.fontHeight = AllBinary.getHeight(font)
        this.costY1 = (this.y + ((jArrayLength(this.weaponProperties) + Int32(1)) * this.fontHeight))
        if !AllBinary.isAndroid(AndroidUtil)
            this.costY = this.costY1
        else
            this.costY = (this.y + ((jArrayLength(this.weaponProperties) + Int32(2)) * this.fontHeight))
        end
        nothing
end


function updateSelectionInfo(this::RTSLayerHudPaintable)
        AllBinary.setName(this, AllBinary.getName(AllBinary.getRtsLayer(this)))
        local partInterface = (AllBinary.getPartInterfaceArray(AllBinary.getRtsLayer(this))[Int32(0) + 1])
        this.weaponProperties = AllBinary.toStringArray(AllBinary.getWeaponProperties(partInterface))
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function paint(this::RTSLayerHudPaintable, graphics)
        AllBinary.paint(this, graphics)
        local size::Int32 = jArrayLength(this.weaponProperties)
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            AllBinary.drawString(graphics, this.weaponProperties[index + 1], this.textX, this.y + ((index + Int32(1)) * this.fontHeight), Int32(0))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function setRtsLayer(this::RTSLayerHudPaintable, rtsLayer)
        this.rtsLayer = rtsLayer
        nothing
end


function getRtsLayer(this::RTSLayerHudPaintable)
        return this.rtsLayer
end

