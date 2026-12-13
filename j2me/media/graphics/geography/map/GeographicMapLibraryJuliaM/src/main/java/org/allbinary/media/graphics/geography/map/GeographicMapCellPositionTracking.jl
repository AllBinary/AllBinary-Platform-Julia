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
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface
# java-import org.allbinary.layer.AllBinaryLayer

mutable struct GeographicMapCellPositionTracking <: JObject
    currentGeographicMapCellPosition_pGeographicMapCellPositionTracking::Any
    previousGeographicMapCellPosition_pGeographicMapCellPositionTracking::Any
    newGeographicMapCellPosition_pGeographicMapCellPositionTracking::Any
    currentCellType_pGeographicMapCellPositionTracking::Any
    GeographicMapCellPositionTracking() = new(nothing, nothing, nothing, nothing)
end


function initFieldsGeographicMapCellPositionTracking(this::GeographicMapCellPositionTracking)
    this.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.newGeographicMapCellPosition_pGeographicMapCellPositionTracking = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.currentCellType_pGeographicMapCellPositionTracking = staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE(GeographicMapCellType)
    nothing
end


function initGeographicMapCellPositionTracking(this::GeographicMapCellPositionTracking)
        initFieldsGeographicMapCellPositionTracking(this)
        nothing
        nothing
end

function newGeographicMapCellPositionTracking()
    initializeJavaClass(GeographicMapCellPositionTracking)
    this = GeographicMapCellPositionTracking()
    initGeographicMapCellPositionTracking(this)
    this
end


function getCurrentOverCellType(this::GeographicMapCellPositionTracking, geographicMap::jOverloadType(:BasicGeographicMap))
        local geographicMapCellPosition = this.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking
        if geographicMapCellPosition !== this.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking
            this.currentCellType_pGeographicMapCellPositionTracking = AllBinary.getCellTypeAt(geographicMap, geographicMapCellPosition)
        end
        return this.currentCellType_pGeographicMapCellPositionTracking
end


function updateStart(this::GeographicMapCellPositionTracking, gameCanvasInterface::jOverloadType(:AllBinaryGameCanvasInterface), layer::jOverloadType(:AllBinaryLayer))
        if gameCanvasInterface !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local geographicMapCompositeInterface = (AllBinary.getLayerManager(gameCanvasInterface))
            local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
            this.newGeographicMapCellPosition_pGeographicMapCellPositionTracking = AllBinary.getCellPositionAtXY(geographicMapInterface, jAdd(AllBinary.getXP(layer), AllBinary.getHalfWidth(layer)), jAdd(AllBinary.getYP(layer), AllBinary.getHalfHeight(layer)))
            if this.newGeographicMapCellPosition_pGeographicMapCellPositionTracking !== this.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking
                this.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking = this.newGeographicMapCellPosition_pGeographicMapCellPositionTracking
                return true
            end
        end
        return false
end


function updateEnd(this::GeographicMapCellPositionTracking)
        if this.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking !== this.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking
            this.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking = this.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking
            return true
        end
        return false
end


function getPreviousGeographicMapCellPosition(this::GeographicMapCellPositionTracking)
        return this.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking
end


function getCurrentGeographicMapCellPosition(this::GeographicMapCellPositionTracking)
        return this.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking
end

