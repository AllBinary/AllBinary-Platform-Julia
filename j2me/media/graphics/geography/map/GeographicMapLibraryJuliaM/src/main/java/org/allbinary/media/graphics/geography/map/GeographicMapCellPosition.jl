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

# extends CellPosition: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapCellPosition <: JObject
    point::Any
    midPoint::Any
    GeographicMapCellPosition() = new()
end


function initFieldsGeographicMapCellPosition(this::GeographicMapCellPosition)
    this.point = nothing
    this.midPoint = nothing
    
    
    nothing
end


function initGeographicMapCellPosition(this::GeographicMapCellPosition, column, row, columns, rows, width, height)
        initCellPosition(this, column, row, columns, rows)
        initFieldsGeographicMapCellPosition(this)
        local x::Int32 = AllBinary.getColumn(this) * width
        local y::Int32 = AllBinary.getRow(this) * height
        local pointFactory = AllBinary.getInstance(PointFactory)
        this.point = AllBinary.createXY(pointFactory, x, y)
        this.midPoint = AllBinary.createXY(pointFactory, x + (width >> Int32(1)), y + (height >> Int32(1)))
        nothing
end

function newGeographicMapCellPosition(column, row, columns, rows, width, height)
    this = GeographicMapCellPosition()
    initGeographicMapCellPosition(this, column, row, columns, rows, width, height)
    this
end


function getPoint(this::GeographicMapCellPosition)
        return this.point
end


function getMidPoint(this::GeographicMapCellPosition)
        return this.midPoint
end


function setMidPoint(this::GeographicMapCellPosition, midPoint)
        this.midPoint = midPoint
        nothing
end

