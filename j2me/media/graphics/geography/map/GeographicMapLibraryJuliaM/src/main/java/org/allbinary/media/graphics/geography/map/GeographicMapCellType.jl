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

mutable struct GeographicMapCellType <: JObject
    logUtil::Any
    type_::Int32
    GeographicMapCellType() = new()
end

const GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue = Ref{Any}(nothing)
const GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet = Ref(false)
function staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(::Type{GeographicMapCellType})
    if !GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet[]
        GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet[] = true
        GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue[] = jNewArray(Any, Int32(0), nothing)
    end
    GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue[]
end
function staticSet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(::Type{GeographicMapCellType}, value)
    GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet[] = true
    GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue[] = value
end
const GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEValue = Ref{Any}(nothing)
const GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPESet = Ref(false)
function staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE(::Type{GeographicMapCellType})
    if !GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPESet[]
        GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPESet[] = true
        GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEValue[] = newGeographicMapCellType(staticGet_MIN_VALUE(Integer), Int32(0))
    end
    GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEValue[]
end
function staticSet_NULL_GEOGRAPHIC_MAP_CELL_TYPE(::Type{GeographicMapCellType}, value)
    GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPESet[] = true
    GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEValue[] = value
end

function initFieldsGeographicMapCellType(this::GeographicMapCellType)
    this.logUtil = nothing
    this.type_ = Int32(0)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    nothing
end


function initGeographicMapCellType(this::GeographicMapCellType, type_, reset)
        initFieldsGeographicMapCellType(this)
        this.type_ = type_
        if type_ != staticGet_MIN_VALUE(Integer)
            local geographicMapCellTypeFactory = AllBinary.getInstance(GeographicMapCellTypeFactory)
            local geographicMapCellTypeArray = AllBinary.getGeographicMapCellTypeArray(geographicMapCellTypeFactory)
            if geographicMapCellTypeArray[type_ + 1] === nothing || reset == Int32(1)
                geographicMapCellTypeArray[type_ + 1] = this
            else
                if reset != -Int32(1)
                    throw(jNewException("RuntimeException", ""))
                end
            end
        end
        nothing
end

function newGeographicMapCellType(type_, reset)
    this = GeographicMapCellType()
    initGeographicMapCellType(this, type_, reset)
    this
end


function getType(this::GeographicMapCellType)
        return this.type_
end


function toString(this::GeographicMapCellType)
        return AllBinary.toString(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), this.type_))
end

