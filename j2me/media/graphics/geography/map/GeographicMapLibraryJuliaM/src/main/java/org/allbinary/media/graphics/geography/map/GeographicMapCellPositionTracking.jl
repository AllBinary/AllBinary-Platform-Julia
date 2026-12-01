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
# package org.allbinary.media.graphics.geography.map

mutable struct GeographicMapCellPositionTracking <: JObject
    currentGeographicMapCellPosition::Any
    previousGeographicMapCellPosition::Any
    newGeographicMapCellPosition::Any
    currentCellType::Any
    GeographicMapCellPositionTracking() = new()
end


function initFieldsGeographicMapCellPositionTracking(this::GeographicMapCellPositionTracking)
    this.currentGeographicMapCellPosition = nothing
    this.previousGeographicMapCellPosition = nothing
    this.newGeographicMapCellPosition = nothing
    this.currentCellType = nothing
    this.currentGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.previousGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.newGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.currentCellType = staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE(GeographicMapCellType)
    nothing
end


function initGeographicMapCellPositionTracking(this::GeographicMapCellPositionTracking)
        initFieldsGeographicMapCellPositionTracking(this)
        nothing
        nothing
end

function newGeographicMapCellPositionTracking()
    this = GeographicMapCellPositionTracking()
    initGeographicMapCellPositionTracking(this)
    this
end


function getCurrentOverCellType(this::GeographicMapCellPositionTracking, geographicMap)
        local geographicMapCellPosition = this.currentGeographicMapCellPosition
        if geographicMapCellPosition !== this.previousGeographicMapCellPosition
            this.currentCellType = AllBinary.getCellTypeAt(geographicMap, geographicMapCellPosition)
        end
        return this.currentCellType
end


function updateStart(this::GeographicMapCellPositionTracking, gameCanvasInterface, layer)
        if gameCanvasInterface !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local geographicMapCompositeInterface = (AllBinary.getLayerManager(gameCanvasInterface))
            local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
            this.newGeographicMapCellPosition = AllBinary.getCellPositionAtXY(geographicMapInterface, AllBinary.getXP(layer) + AllBinary.getHalfWidth(layer), AllBinary.getYP(layer) + AllBinary.getHalfHeight(layer))
            if this.newGeographicMapCellPosition !== this.currentGeographicMapCellPosition
                this.currentGeographicMapCellPosition = this.newGeographicMapCellPosition
                return true
            end
        end
        return false
end


function updateEnd(this::GeographicMapCellPositionTracking)
        if this.currentGeographicMapCellPosition !== this.previousGeographicMapCellPosition
            this.previousGeographicMapCellPosition = this.currentGeographicMapCellPosition
            return true
        end
        return false
end


function getPreviousGeographicMapCellPosition(this::GeographicMapCellPositionTracking)
        return this.previousGeographicMapCellPosition
end


function getCurrentGeographicMapCellPosition(this::GeographicMapCellPositionTracking)
        return this.currentGeographicMapCellPosition
end

