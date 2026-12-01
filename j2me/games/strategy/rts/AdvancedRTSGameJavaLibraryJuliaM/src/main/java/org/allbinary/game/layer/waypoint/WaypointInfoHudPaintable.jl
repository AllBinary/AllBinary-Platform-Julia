#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

# extends SelectionHudPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WaypointInfoHudPaintable <: JObject
    keyvalueDrawString::Any
    rtsLayerP::Any
    textLine2Y::Int32
    WaypointInfoHudPaintable() = new()
end


function initFieldsWaypointInfoHudPaintable(this::WaypointInfoHudPaintable)
    this.keyvalueDrawString = nothing
    this.rtsLayerP = nothing
    this.textLine2Y = Int32(0)
    
    this.rtsLayerP = staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer)
    this.textLine2Y = Int32(0)
    nothing
end


function initWaypointInfoHudPaintable(this::WaypointInfoHudPaintable)
        initSelectionHudPaintable(this)
        initFieldsWaypointInfoHudPaintable(this)
        this.keyvalueDrawString = newKeyValueDrawString("Owner: ", this.textX)
        nothing
end

function newWaypointInfoHudPaintable()
    this = WaypointInfoHudPaintable()
    initWaypointInfoHudPaintable(this)
    this
end


function updateMeasurement(this::WaypointInfoHudPaintable, graphics)
        AllBinary.updateMeasurement(this, graphics)
        local font = AllBinary.getFont(graphics)
        this.textLine2Y = (this.y + AllBinary.getHeight(font))
        nothing
end


function updateSelectionInfo(this::WaypointInfoHudPaintable)
        local rtsLayer = (this.rtsLayerP)
        AllBinary.setName(this, AllBinary.getName(rtsLayer))
        AllBinary.setAnimationInterface(this, AllBinary.getVerticleBuildAnimationInterface(rtsLayer))
        AllBinary.update(this.keyvalueDrawString, AllBinary.getName(AllBinary.getParentLayer(rtsLayer)))
        nothing
end


function setRtsLayer(this::WaypointInfoHudPaintable, rtsLayer)
        this.rtsLayerP = rtsLayer
        nothing
end


function getRtsLayer(this::WaypointInfoHudPaintable)
        return this.rtsLayerP
end


function paint(this::WaypointInfoHudPaintable, graphics)
        AllBinary.paint(this, graphics)
        AllBinary.paint(this.keyvalueDrawString, graphics, this.textLine2Y)
        AllBinary.paintXY(AllBinary.getAnimationInterface(this), graphics, this.imageX, this.y)
        nothing
end

