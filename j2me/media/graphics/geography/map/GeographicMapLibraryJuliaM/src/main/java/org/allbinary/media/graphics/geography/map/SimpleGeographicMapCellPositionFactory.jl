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
# java-interfaces SimpleGeographicMapCellPositionFactory GeographicMapCellPositionFactoryInterface

mutable struct SimpleGeographicMapCellPositionFactory <: JObject
    SimpleGeographicMapCellPositionFactory() = new()
end

const SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue = Ref{Any}(nothing)
const SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet = Ref(false)
function staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(::Type{SimpleGeographicMapCellPositionFactory})
    if !SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet[]
        SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet[] = true
        SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue[] = AllBinary.newGeographicMapCellPosition(-(1 % Int32), -(1 % Int32), -(1 % Int32), -(1 % Int32), -(1 % Int32), -(1 % Int32))
    end
    SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue[]
end
function staticSet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(::Type{SimpleGeographicMapCellPositionFactory}, value)
    SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONSet[] = true
    SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITIONValue[] = value
end

function initFieldsSimpleGeographicMapCellPositionFactory(this::SimpleGeographicMapCellPositionFactory)
    nothing
end

function initSimpleGeographicMapCellPositionFactory(this::SimpleGeographicMapCellPositionFactory)
    initFieldsSimpleGeographicMapCellPositionFactory(this)
end

function newSimpleGeographicMapCellPositionFactory()
    this = SimpleGeographicMapCellPositionFactory()
    initSimpleGeographicMapCellPositionFactory(this)
    this
end


function getInstance(this::SimpleGeographicMapCellPositionFactory, geographicMapInterface::jOverloadType(:BasicGeographicMap), i_column, i_row, columns, rows, width, height)
        return AllBinary.newGeographicMapCellPosition(i_column, i_row, columns, rows, width, height)
end

