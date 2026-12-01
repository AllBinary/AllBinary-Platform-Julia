#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview

# extends TopViewGameLayerBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapTopViewLayerBehavior <: JObject
    GeographicMapTopViewLayerBehavior() = new()
end


function initFieldsGeographicMapTopViewLayerBehavior(this::GeographicMapTopViewLayerBehavior)
    nothing
end


function initGeographicMapTopViewLayerBehavior(this::GeographicMapTopViewLayerBehavior, maxGravityActionIndex)
        initTopViewGameLayerBehavior(this, maxGravityActionIndex)
        nothing
end

function newGeographicMapTopViewLayerBehavior(maxGravityActionIndex)
    this = GeographicMapTopViewLayerBehavior()
    initGeographicMapTopViewLayerBehavior(this, maxGravityActionIndex)
    this
end


function getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this::GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
end


function getGeographicMapCellPositionIfNotSolidBlockOrOffMap(this::GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer)
        return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
end


function getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap(this::GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPositionList, velocityProperties, layer)
        return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
end


function gravity(this::GeographicMapTopViewLayerBehavior, velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
        nothing
        nothing
end


function left(this::GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
        nothing
        nothing
end


function move(this::GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        return false
end


function moveAndLand(this::GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        nothing
        nothing
end


function right(this::GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
        nothing
        nothing
end


function hasSolidBlock(this::GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray)
        local size::Int32 = jArrayLength(geographicMapInterfaceArray)
        local basicTopViewGeographicMapCellTypeFactory = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            basicTopViewGeographicMapCellTypeFactory = (AllBinary.getGeographicMapCellTypeFactory(geographicMapInterfaceArray[index + 1]))
            if AllBinary.isType(basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE, geographicMapCellTypeArray[index + 1])
                return true
            end
            finally
                index += Int32(1)
            end
            end
        end
        return false
end


function isOffMap(this::GeographicMapTopViewLayerBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray)
        local size::Int32 = jArrayLength(geographicMapInterfaceArray)
        local basicTopViewGeographicMapCellTypeFactory = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            basicTopViewGeographicMapCellTypeFactory = (AllBinary.getGeographicMapCellTypeFactory(geographicMapInterfaceArray[index + 1]))
            if AllBinary.isType(basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE, geographicMapCellTypeArray[index + 1])
                return true
            end
            finally
                index += Int32(1)
            end
            end
        end
        return false
end

