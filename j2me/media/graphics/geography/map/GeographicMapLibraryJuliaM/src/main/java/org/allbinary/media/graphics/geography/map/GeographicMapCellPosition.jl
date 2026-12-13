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
# java-import org.allbinary.graphics.CellPosition
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory

# extends CellPosition: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapCellPosition <: JObject
    point_pGeographicMapCellPosition::Any
    midPoint_pGeographicMapCellPosition::Any
    GeographicMapCellPosition() = new(nothing, nothing)
end


function initFieldsGeographicMapCellPosition(this::GeographicMapCellPosition)
    
    
    nothing
end


function initGeographicMapCellPosition(this::GeographicMapCellPosition, column, row, columns, rows, width, height)
        jInitBase(:CellPosition, this, column, row, columns, rows)
        initFieldsGeographicMapCellPosition(this)
        local x::Int32 = AllBinary.getColumn(this) * width
        local y::Int32 = AllBinary.getRow(this) * height
        local pointFactory = AllBinary.getInstance(PointFactory)
        this.point_pGeographicMapCellPosition = AllBinary.createXY(pointFactory, x, y)
        this.midPoint_pGeographicMapCellPosition = AllBinary.createXY(pointFactory, x + (width >> (1 % Int32)), y + (height >> (1 % Int32)))
        nothing
end

function newGeographicMapCellPosition(column, row, columns, rows, width, height)
    initializeJavaClass(GeographicMapCellPosition)
    this = GeographicMapCellPosition()
    initGeographicMapCellPosition(this, column, row, columns, rows, width, height)
    this
end


function getPoint(this::GeographicMapCellPosition)
        return this.point_pGeographicMapCellPosition
end


function getMidPoint(this::GeographicMapCellPosition)
        return this.midPoint_pGeographicMapCellPosition
end


function setMidPoint(this::GeographicMapCellPosition, midPoint::jOverloadType(:GPoint))
        this.midPoint_pGeographicMapCellPosition = midPoint
        nothing
end

