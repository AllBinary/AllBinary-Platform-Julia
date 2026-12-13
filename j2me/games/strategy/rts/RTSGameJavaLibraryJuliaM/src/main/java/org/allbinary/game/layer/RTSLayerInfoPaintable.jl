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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.paint.InitUpdatePaintable
# java-import org.allbinary.graphics.paint.NullInitUpdatePaintable

# extends InitUpdatePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayerInfoPaintable <: JObject
    initUpdatePaintable_pRTSLayerInfoPaintable::Any
    RTSLayerInfoPaintable() = new(nothing)
end


function initFieldsRTSLayerInfoPaintable(this::RTSLayerInfoPaintable)
    this.initUpdatePaintable_pRTSLayerInfoPaintable = AllBinary.getInstance(NullInitUpdatePaintable)
    nothing
end


function initRTSLayerInfoPaintable(this::RTSLayerInfoPaintable)
        jInitBase(:InitUpdatePaintable, this)
        initFieldsRTSLayerInfoPaintable(this)
        nothing
        nothing
end

function newRTSLayerInfoPaintable()
    initializeJavaClass(RTSLayerInfoPaintable)
    this = RTSLayerInfoPaintable()
    initRTSLayerInfoPaintable(this)
    this
end


function update(this::RTSLayerInfoPaintable)
        AllBinary.update(this.initUpdatePaintable_pRTSLayerInfoPaintable)
        nothing
end


function paint(this::RTSLayerInfoPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.paint(this.initUpdatePaintable_pRTSLayerInfoPaintable, graphics)
        nothing
end


function updateRTSLayerInfoInit(this::RTSLayerInfoPaintable, hudPaintable::jOverloadType(:InitUpdatePaintable))
        this.initUpdatePaintable_pRTSLayerInfoPaintable = hudPaintable
        nothing
end


function updateRTSLayerInfoSelection(this::RTSLayerInfoPaintable, hudPaintable::jOverloadType(:SelectionHudPaintable))
        AllBinary.updateSelectionInfo(hudPaintable)
        this.initUpdatePaintable_pRTSLayerInfoPaintable = hudPaintable
        nothing
end

