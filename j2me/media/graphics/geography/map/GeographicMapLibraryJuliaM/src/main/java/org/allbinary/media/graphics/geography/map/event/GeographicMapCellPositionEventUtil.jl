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
# java-import org.allbinary.graphics.CellPositionFactory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking

mutable struct GeographicMapCellPositionEventUtil <: JObject
    geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil::Any
    geographicMapCellPositionEventHandler_pGeographicMapCellPositionEventUtil::Any
    GeographicMapCellPositionEventUtil() = new(nothing, nothing)
end


function initFieldsGeographicMapCellPositionEventUtil(this::GeographicMapCellPositionEventUtil)
    
    this.geographicMapCellPositionEventHandler_pGeographicMapCellPositionEventUtil = AllBinary.getInstance(GeographicMapCellPositionEventHandler)
    nothing
end


function initGeographicMapCellPositionEventUtil(this::GeographicMapCellPositionEventUtil, anyType)
        initFieldsGeographicMapCellPositionEventUtil(this)
        this.geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil = AllBinary.newGeographicMapCellPositionEvent(anyType, AllBinary.getInstance(CellPositionFactory).NONE)
        nothing
end

function newGeographicMapCellPositionEventUtil(anyType)
    initializeJavaClass(GeographicMapCellPositionEventUtil)
    this = GeographicMapCellPositionEventUtil()
    initGeographicMapCellPositionEventUtil(this, anyType)
    this
end


function update(this::GeographicMapCellPositionEventUtil, geographicMapCellPositionTracking::jOverloadType(:GeographicMapCellPositionTracking))
        AllBinary.setGeographicMapCellPosition(this.geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil, AllBinary.getCurrentGeographicMapCellPosition(geographicMapCellPositionTracking))
        AllBinary.fireEvent(this.geographicMapCellPositionEventHandler_pGeographicMapCellPositionEventUtil, this.geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil)
        nothing
end


function remove(this::GeographicMapCellPositionEventUtil, geographicMapCellPositionTracking::jOverloadType(:GeographicMapCellPositionTracking))
        AllBinary.setGeographicMapCellPosition(this.geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil, AllBinary.getCurrentGeographicMapCellPosition(geographicMapCellPositionTracking))
        AllBinary.fireRemoveEvent(this.geographicMapCellPositionEventHandler_pGeographicMapCellPositionEventUtil, this.geographicMapCellPositionEvent_pGeographicMapCellPositionEventUtil)
        nothing
end

