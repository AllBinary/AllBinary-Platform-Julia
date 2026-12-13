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
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory

mutable struct GeographicMapCellType <: JObject
    logUtil::Any
    type__pGeographicMapCellType::Int32
    GeographicMapCellType() = new(nothing, Int32(0))
end

const GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue = Ref{Any}(nothing)
const GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet = Ref(false)
function staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(::Type{GeographicMapCellType})
    if !GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet[]
        GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYSet[] = true
        GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAYValue[] = jNewArray(Any, (0 % Int32), nothing)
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
        GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEValue[] = AllBinary.newGeographicMapCellType(staticGet_MIN_VALUE(Integer), (0 % Int32))
    end
    GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEValue[]
end
function staticSet_NULL_GEOGRAPHIC_MAP_CELL_TYPE(::Type{GeographicMapCellType}, value)
    GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPESet[] = true
    GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPEValue[] = value
end

function initFieldsGeographicMapCellType(this::GeographicMapCellType)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    nothing
end


function initGeographicMapCellType(this::GeographicMapCellType, type_, reset)
        initFieldsGeographicMapCellType(this)
        this.type__pGeographicMapCellType = type_
        if type_ != staticGet_MIN_VALUE(Integer)
            local geographicMapCellTypeFactory = AllBinary.getInstance(GeographicMapCellTypeFactory)
            local geographicMapCellTypeArray = AllBinary.getGeographicMapCellTypeArray(geographicMapCellTypeFactory)
            if geographicMapCellTypeArray[type_ + 1] === nothing || reset == (1 % Int32)
                geographicMapCellTypeArray[type_ + 1] = this
            else
                if reset != -(1 % Int32)
                    throw(jNewException("RuntimeException", ""))
                end
            end
        end
        nothing
end

function newGeographicMapCellType(type_, reset)
    initializeJavaClass(GeographicMapCellType)
    this = GeographicMapCellType()
    initGeographicMapCellType(this, type_, reset)
    this
end


function getType(this::GeographicMapCellType)
        return this.type__pGeographicMapCellType
end


function toString(this::GeographicMapCellType)
        return AllBinary.toString(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), this.type__pGeographicMapCellType))
end

