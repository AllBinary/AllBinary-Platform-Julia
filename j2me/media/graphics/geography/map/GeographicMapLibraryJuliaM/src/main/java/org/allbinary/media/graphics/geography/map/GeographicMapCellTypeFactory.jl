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

mutable struct GeographicMapCellTypeFactory <: JObject
    logUtil::Any
    geographicMapCellTypeArray::Any
    GeographicMapCellTypeFactory() = new()
end

const GeographicMapCellTypeFactory_instanceValue = Ref{Any}(nothing)
const GeographicMapCellTypeFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GeographicMapCellTypeFactory})
    if !GeographicMapCellTypeFactory_instanceSet[]
        GeographicMapCellTypeFactory_instanceSet[] = true
        GeographicMapCellTypeFactory_instanceValue[] = newGeographicMapCellTypeFactory()
    end
    GeographicMapCellTypeFactory_instanceValue[]
end
function staticSet_instance(::Type{GeographicMapCellTypeFactory}, value)
    GeographicMapCellTypeFactory_instanceSet[] = true
    GeographicMapCellTypeFactory_instanceValue[] = value
end

function initFieldsGeographicMapCellTypeFactory(this::GeographicMapCellTypeFactory)
    this.logUtil = nothing
    this.geographicMapCellTypeArray = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.geographicMapCellTypeArray = jNewArray(Any, Int32(512), nothing)
    nothing
end

function initGeographicMapCellTypeFactory(this::GeographicMapCellTypeFactory)
    initFieldsGeographicMapCellTypeFactory(this)
end

function newGeographicMapCellTypeFactory()
    this = GeographicMapCellTypeFactory()
    initGeographicMapCellTypeFactory(this)
    this
end


function getInstance(::Type{GeographicMapCellTypeFactory})
        return staticGet_instance(GeographicMapCellTypeFactory)
end


function get(this::GeographicMapCellTypeFactory, type_)
        return this.geographicMapCellTypeArray[type_ + 1]
end


function getGeographicMapCellTypeArray(this::GeographicMapCellTypeFactory)
        return this.geographicMapCellTypeArray
end


function getStartType(this::GeographicMapCellTypeFactory)
        throw(jNewException("RuntimeException", ""))
end


function getEndType(this::GeographicMapCellTypeFactory)
        throw(jNewException("RuntimeException", ""))
end


function getEmptyType(this::GeographicMapCellTypeFactory)
        throw(jNewException("RuntimeException", ""))
end


function isPath(this::GeographicMapCellTypeFactory, cellType)
        throw(jNewException("RuntimeException", ""))
end

