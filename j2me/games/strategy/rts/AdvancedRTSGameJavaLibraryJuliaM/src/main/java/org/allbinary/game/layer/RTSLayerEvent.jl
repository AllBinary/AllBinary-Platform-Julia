#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

# extends AllBinaryEventObject: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RTSLayerEvent <: JObject
    rtsLayer::Any
    RTSLayerEvent() = new()
end


function initFieldsRTSLayerEvent(this::RTSLayerEvent)
    this.rtsLayer = nothing
    this.rtsLayer = staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer)
    nothing
end


function initRTSLayerEvent(this::RTSLayerEvent, rtsLayer)
        initAllBinaryEventObject(this, rtsLayer)
        initFieldsRTSLayerEvent(this)
        nothing
end

function newRTSLayerEvent(rtsLayer)
    this = RTSLayerEvent()
    initRTSLayerEvent(this, rtsLayer)
    this
end


function toString(this::RTSLayerEvent)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "RTSLayerEvent: \n")
        AllBinary.append(stringBuffer, "RTSLayer: ")
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getRtsLayer(this)))
        return AllBinary.toString(stringBuffer)
end


function getRtsLayer(this::RTSLayerEvent)
        return this.rtsLayer
end


function setRtsLayer(this::RTSLayerEvent, rtsLayer)
        this.rtsLayer = rtsLayer
        nothing
end

