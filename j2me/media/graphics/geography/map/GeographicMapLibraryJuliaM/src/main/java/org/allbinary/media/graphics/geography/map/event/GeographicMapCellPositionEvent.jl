#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.event

# extends AllBinaryEventObject: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapCellPositionEvent <: JObject
    geographicMapCellPosition::Any
    GeographicMapCellPositionEvent() = new()
end


function initFieldsGeographicMapCellPositionEvent(this::GeographicMapCellPositionEvent)
    this.geographicMapCellPosition = nothing
    this.geographicMapCellPosition = AllBinary.getInstance(CellPositionFactory).NONE
    nothing
end


function initGeographicMapCellPositionEvent(this::GeographicMapCellPositionEvent, anyType, geographicMapCellPosition)
        initAllBinaryEventObject(this, anyType)
        initFieldsGeographicMapCellPositionEvent(this)
        this.geographicMapCellPosition = geographicMapCellPosition
        nothing
end

function newGeographicMapCellPositionEvent(anyType, geographicMapCellPosition)
    this = GeographicMapCellPositionEvent()
    initGeographicMapCellPositionEvent(this, anyType, geographicMapCellPosition)
    this
end


function init(this::GeographicMapCellPositionEvent, anyType)
        AllBinary.setSource(this, anyType)
        nothing
end


function setGeographicMapCellPosition(this::GeographicMapCellPositionEvent, geographicMapCellPosition)
        this.geographicMapCellPosition = geographicMapCellPosition
        nothing
end


function getGeographicMapCellPosition(this::GeographicMapCellPositionEvent)
        return (this.geographicMapCellPosition)
end


function toString(this::GeographicMapCellPositionEvent)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "CellPositionEvent: ")
        AllBinary.append(stringBuffer, "\nGeographicMapCellPosition: ")
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getInstance(StringUtil), AllBinary.getGeographicMapCellPosition(this)))
        return AllBinary.toString(stringBuffer)
end

