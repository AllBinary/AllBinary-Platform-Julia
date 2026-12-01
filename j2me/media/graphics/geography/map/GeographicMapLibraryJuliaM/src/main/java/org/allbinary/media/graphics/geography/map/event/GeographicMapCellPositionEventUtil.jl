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

mutable struct GeographicMapCellPositionEventUtil <: JObject
    geographicMapCellPositionEvent::Any
    geographicMapCellPositionEventHandler::Any
    GeographicMapCellPositionEventUtil() = new()
end


function initFieldsGeographicMapCellPositionEventUtil(this::GeographicMapCellPositionEventUtil)
    this.geographicMapCellPositionEvent = nothing
    this.geographicMapCellPositionEventHandler = nothing
    
    this.geographicMapCellPositionEventHandler = AllBinary.getInstance(GeographicMapCellPositionEventHandler)
    nothing
end


function initGeographicMapCellPositionEventUtil(this::GeographicMapCellPositionEventUtil, anyType)
        initFieldsGeographicMapCellPositionEventUtil(this)
        this.geographicMapCellPositionEvent = newGeographicMapCellPositionEvent(anyType, AllBinary.getInstance(CellPositionFactory).NONE)
        nothing
end

function newGeographicMapCellPositionEventUtil(anyType)
    this = GeographicMapCellPositionEventUtil()
    initGeographicMapCellPositionEventUtil(this, anyType)
    this
end


function update(this::GeographicMapCellPositionEventUtil, geographicMapCellPositionTracking)
        AllBinary.setGeographicMapCellPosition(this.geographicMapCellPositionEvent, AllBinary.getCurrentGeographicMapCellPosition(geographicMapCellPositionTracking))
        AllBinary.fireEvent(this.geographicMapCellPositionEventHandler, this.geographicMapCellPositionEvent)
        nothing
end


function remove(this::GeographicMapCellPositionEventUtil, geographicMapCellPositionTracking)
        AllBinary.setGeographicMapCellPosition(this.geographicMapCellPositionEvent, AllBinary.getCurrentGeographicMapCellPosition(geographicMapCellPositionTracking))
        AllBinary.fireRemoveEvent(this.geographicMapCellPositionEventHandler, this.geographicMapCellPositionEvent)
        nothing
end

