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

# extends InitUpdatePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayerInfoPaintable <: JObject
    initUpdatePaintable::Any
    RTSLayerInfoPaintable() = new()
end


function initFieldsRTSLayerInfoPaintable(this::RTSLayerInfoPaintable)
    this.initUpdatePaintable = nothing
    this.initUpdatePaintable = AllBinary.getInstance(NullInitUpdatePaintable)
    nothing
end


function initRTSLayerInfoPaintable(this::RTSLayerInfoPaintable)
        initInitUpdatePaintable(this)
        initFieldsRTSLayerInfoPaintable(this)
        nothing
        nothing
end

function newRTSLayerInfoPaintable()
    this = RTSLayerInfoPaintable()
    initRTSLayerInfoPaintable(this)
    this
end


function update(this::RTSLayerInfoPaintable)
        AllBinary.update(this.initUpdatePaintable)
        nothing
end


function paint(this::RTSLayerInfoPaintable, graphics)
        AllBinary.paint(this.initUpdatePaintable, graphics)
        nothing
end


function updateRTSLayerInfoInit(this::RTSLayerInfoPaintable, hudPaintable)
        this.initUpdatePaintable = hudPaintable
        nothing
end


function updateRTSLayerInfoSelection(this::RTSLayerInfoPaintable, hudPaintable)
        AllBinary.updateSelectionInfo(hudPaintable)
        this.initUpdatePaintable = hudPaintable
        nothing
end

