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
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.AndroidUtil
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.game.part.weapon.BasicWeaponPart
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-interfaces RTSLayerHudPaintable UpdateMyFontInterface

# extends SelectionHudPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayerHudPaintable <: JObject
    weaponProperties_pRTSLayerHudPaintable::Any
    rtsLayer_pRTSLayerHudPaintable::Any
    costY::Int32
    costY1::Int32
    fontHeight_pRTSLayerHudPaintable::Int32
    RTSLayerHudPaintable() = new(nothing, nothing, Int32(0), Int32(0), Int32(0))
end

const RTSLayerHudPaintable_instanceValue = Ref{Any}(nothing)
const RTSLayerHudPaintable_instanceSet = Ref(false)
function staticGet_instance(::Type{RTSLayerHudPaintable})
    if !RTSLayerHudPaintable_instanceSet[]
        RTSLayerHudPaintable_instanceSet[] = true
        RTSLayerHudPaintable_instanceValue[] = AllBinary.newRTSLayerHudPaintable()
    end
    RTSLayerHudPaintable_instanceValue[]
end
function staticSet_instance(::Type{RTSLayerHudPaintable}, value)
    RTSLayerHudPaintable_instanceSet[] = true
    RTSLayerHudPaintable_instanceValue[] = value
end

function initFieldsRTSLayerHudPaintable(this::RTSLayerHudPaintable)
    this.weaponProperties_pRTSLayerHudPaintable = AllBinary.getArrayInstance(AllBinary.getInstance(StringUtil))
    this.rtsLayer_pRTSLayerHudPaintable = AllBinary.getNullInstance(CollidableDestroyableDamageableLayer)
    
    
    
    nothing
end


function getInstance(::Type{RTSLayerHudPaintable})
        return staticGet_instance(RTSLayerHudPaintable)
end


function initRTSLayerHudPaintable(this::RTSLayerHudPaintable)
        jInitBase(:SelectionHudPaintable, this)
        initFieldsRTSLayerHudPaintable(this)
        nothing
        nothing
end

function newRTSLayerHudPaintable()
    initializeJavaClass(RTSLayerHudPaintable)
    this = RTSLayerHudPaintable()
    initRTSLayerHudPaintable(this)
    this
end


function updateMeasurement(this::RTSLayerHudPaintable, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.updateMeasurement, SelectionHudPaintable, this, graphics)
        local font = AllBinary.getFont(graphics)
        this.fontHeight_pRTSLayerHudPaintable = AllBinary.getHeight(font)
        this.costY1 = (jAdd(this.y, ((jArrayLength(this.weaponProperties_pRTSLayerHudPaintable) + (1 % Int32)) * this.fontHeight_pRTSLayerHudPaintable)))
        if !AllBinary.isAndroid(AndroidUtil)
            this.costY = this.costY1
        else
            this.costY = (jAdd(this.y, ((jArrayLength(this.weaponProperties_pRTSLayerHudPaintable) + (2 % Int32)) * this.fontHeight_pRTSLayerHudPaintable)))
        end
        nothing
end


function updateSelectionInfo(this::RTSLayerHudPaintable)
        AllBinary.setName(this, AllBinary.getName(AllBinary.getRtsLayer(this)))
        local partInterface = (AllBinary.getPartInterfaceArray(AllBinary.getRtsLayer(this))[(0 % Int32) + 1])
        this.weaponProperties_pRTSLayerHudPaintable = AllBinary.toStringArray(AllBinary.getWeaponProperties(partInterface))
        this.myFontProcessor = this.updateMyFontProcessor
        nothing
end


function paint(this::RTSLayerHudPaintable, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paint, SelectionHudPaintable, this, graphics)
        local size::Int32 = jArrayLength(this.weaponProperties_pRTSLayerHudPaintable)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            AllBinary.drawString(graphics, this.weaponProperties_pRTSLayerHudPaintable[index + 1], this.textX, jAdd(this.y, ((index + (1 % Int32)) * this.fontHeight_pRTSLayerHudPaintable)), (0 % Int32))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function setRtsLayer(this::RTSLayerHudPaintable, rtsLayer::jOverloadType(:RTSLayer))
        this.rtsLayer_pRTSLayerHudPaintable = rtsLayer
        nothing
end


function getRtsLayer(this::RTSLayerHudPaintable)
        return this.rtsLayer_pRTSLayerHudPaintable
end

