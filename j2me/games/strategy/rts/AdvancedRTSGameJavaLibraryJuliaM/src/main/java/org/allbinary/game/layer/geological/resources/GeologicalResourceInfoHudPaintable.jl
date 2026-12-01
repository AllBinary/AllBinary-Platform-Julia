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
# package org.allbinary.game.layer.geological.resources

# extends WaypointInfoHudPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeologicalResourceInfoHudPaintable <: JObject
    keyvalueDrawString::Any
    fontHeight::Int32
    GeologicalResourceInfoHudPaintable() = new()
end

const GeologicalResourceInfoHudPaintable_RESOURCESValue = Ref{Any}(nothing)
const GeologicalResourceInfoHudPaintable_RESOURCESSet = Ref(false)
function staticGet_RESOURCES(::Type{GeologicalResourceInfoHudPaintable})
    if !GeologicalResourceInfoHudPaintable_RESOURCESSet[]
        GeologicalResourceInfoHudPaintable_RESOURCESSet[] = true
        GeologicalResourceInfoHudPaintable_RESOURCESValue[] = "Resources: "
    end
    GeologicalResourceInfoHudPaintable_RESOURCESValue[]
end
function staticSet_RESOURCES(::Type{GeologicalResourceInfoHudPaintable}, value)
    GeologicalResourceInfoHudPaintable_RESOURCESSet[] = true
    GeologicalResourceInfoHudPaintable_RESOURCESValue[] = value
end

function initFieldsGeologicalResourceInfoHudPaintable(this::GeologicalResourceInfoHudPaintable)
    this.keyvalueDrawString = nothing
    this.fontHeight = Int32(0)
    
    this.fontHeight = Int32(0)
    nothing
end


function initGeologicalResourceInfoHudPaintable(this::GeologicalResourceInfoHudPaintable)
        initWaypointInfoHudPaintable(this)
        initFieldsGeologicalResourceInfoHudPaintable(this)
        this.keyvalueDrawString = newKeyValueDrawCharArray(staticGet_RESOURCES(GeologicalResourceInfoHudPaintable), this.textX)
        nothing
end

function newGeologicalResourceInfoHudPaintable()
    this = GeologicalResourceInfoHudPaintable()
    initGeologicalResourceInfoHudPaintable(this)
    this
end


function updateMeasurement(this::GeologicalResourceInfoHudPaintable, graphics)
        AllBinary.updateMeasurement(this, graphics)
        local font = AllBinary.getFont(graphics)
        this.fontHeight = (Int32(2) * AllBinary.getHeight(font))
        nothing
end


function updateSelectionInfo(this::GeologicalResourceInfoHudPaintable)
        AllBinary.updateSelectionInfo(this)
        local rtsLayer = (this.rtsLayerP)
        local list = AllBinary.getOccupyingGeographicMapCellPositionList(rtsLayer.geographicMapCellPositionAreaBase)
        local total::Int32 = Int32(0)
        let
            local index::Int32 = AllBinary.size(list)
            while (index -= Int32(1)) >= Int32(0)
            try
            local geographicMapCellPosition = (AllBinary.get(list, index))
            total += AllBinary.getTotal(AllBinary.getGeologicalResource(geographicMapCellPosition))
            finally
            end
            end
        end
        AllBinary.update(this.keyvalueDrawString, AllBinary.getCharArray(AllBinary.getPrimitiveLongUtil(this), total), AllBinary.getCurrentTotalDigits(AllBinary.getPrimitiveLongUtil(this)))
        nothing
end


function paint(this::GeologicalResourceInfoHudPaintable, graphics)
        AllBinary.paint(this, graphics)
        AllBinary.paint(this.keyvalueDrawString, graphics, (this.y + this.fontHeight))
        nothing
end

