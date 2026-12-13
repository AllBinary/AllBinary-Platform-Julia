#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.util.BasicArrayList
# java-interfaces GeographicMapCellPositionAreaBase GeographicMapCellPositionAreaInterface

mutable struct GeographicMapCellPositionAreaBase <: JObject
    GeographicMapCellPositionAreaBase() = new()
end

const GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue = Ref{Any}(nothing)
const GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet = Ref(false)
function staticGet_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE(::Type{GeographicMapCellPositionAreaBase})
    if !GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet[]
        GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet[] = true
        GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue[] = AllBinary.newGeographicMapCellPositionAreaBase()
    end
    GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue[]
end
function staticSet_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE(::Type{GeographicMapCellPositionAreaBase}, value)
    GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASESet[] = true
    GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASEValue[] = value
end

function initFieldsGeographicMapCellPositionAreaBase(this::GeographicMapCellPositionAreaBase)
    nothing
end

function initGeographicMapCellPositionAreaBase(this::GeographicMapCellPositionAreaBase)
    initFieldsGeographicMapCellPositionAreaBase(this)
end

function newGeographicMapCellPositionAreaBase()
    this = GeographicMapCellPositionAreaBase()
    initGeographicMapCellPositionAreaBase(this)
    this
end


function getNextSurroundingGeographicMapCellPosition(this::GeographicMapCellPositionAreaBase)
        throw(jNewException("RuntimeException", ""))
end


function getOccupyingGeographicMapCellPositionList(this::GeographicMapCellPositionAreaBase)
        throw(jNewException("RuntimeException", ""))
end


function getSurroundingGeographicMapCellPositionList(this::GeographicMapCellPositionAreaBase)
        throw(jNewException("RuntimeException", ""))
end


function update(this::GeographicMapCellPositionAreaBase, geographicMapInterface::jOverloadType(:BasicGeographicMap))
        throw(jNewException("RuntimeException", ""))
        nothing
end

