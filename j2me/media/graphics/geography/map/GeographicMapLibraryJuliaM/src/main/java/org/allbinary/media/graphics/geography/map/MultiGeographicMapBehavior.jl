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
# package org.allbinary.media.graphics.geography.map

mutable struct MultiGeographicMapBehavior <: JObject
    MultiGeographicMapBehavior() = new()
end


function initFieldsMultiGeographicMapBehavior(this::MultiGeographicMapBehavior)
    nothing
end

function initMultiGeographicMapBehavior(this::MultiGeographicMapBehavior)
    initFieldsMultiGeographicMapBehavior(this)
end

function newMultiGeographicMapBehavior()
    this = MultiGeographicMapBehavior()
    initMultiGeographicMapBehavior(this)
    this
end


function getCellTypeAt(this::MultiGeographicMapBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local size::Int32 = jArrayLength(geographicMapInterfaceArray)
        local cellType = staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE(GeographicMapCellType)
        let
            local index::Int32 = size
            while (index -= Int32(1)) >= (0 % Int32)
            try
            cellType = AllBinary.getCellTypeAt(geographicMapInterfaceArray[index + 1], geographicMapCellPosition)
            geographicMapCellTypeArray[index + 1] = cellType
            finally
            end
            end
        end
        return geographicMapCellTypeArray
end

