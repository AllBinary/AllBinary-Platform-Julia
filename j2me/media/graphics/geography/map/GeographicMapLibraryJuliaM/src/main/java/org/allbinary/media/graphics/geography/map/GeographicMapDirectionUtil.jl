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

mutable struct GeographicMapDirectionUtil <: JObject
    MESSAGE::Any
    ERROR::Any
    EQUAL::Any
    GeographicMapDirectionUtil() = new()
end

const GeographicMapDirectionUtil_instanceValue = Ref{Any}(nothing)
const GeographicMapDirectionUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{GeographicMapDirectionUtil})
    if !GeographicMapDirectionUtil_instanceSet[]
        GeographicMapDirectionUtil_instanceSet[] = true
        GeographicMapDirectionUtil_instanceValue[] = newGeographicMapDirectionUtil()
    end
    GeographicMapDirectionUtil_instanceValue[]
end
function staticSet_instance(::Type{GeographicMapDirectionUtil}, value)
    GeographicMapDirectionUtil_instanceSet[] = true
    GeographicMapDirectionUtil_instanceValue[] = value
end

function initFieldsGeographicMapDirectionUtil(this::GeographicMapDirectionUtil)
    this.MESSAGE = nothing
    this.ERROR = nothing
    this.EQUAL = nothing
    this.MESSAGE = "Cell Position should have been cached!!!"
    this.ERROR = "Error: "
    this.EQUAL = " == "
    nothing
end


function getInstance(::Type{GeographicMapDirectionUtil})
        return staticGet_instance(GeographicMapDirectionUtil)
end


function initGeographicMapDirectionUtil(this::GeographicMapDirectionUtil)
        initFieldsGeographicMapDirectionUtil(this)
        nothing
        nothing
end

function newGeographicMapDirectionUtil()
    this = GeographicMapDirectionUtil()
    initGeographicMapDirectionUtil(this)
    this
end


function getDirectionFromCellPositionToAdjacentCellPosition(this::GeographicMapDirectionUtil, fromGeographicMapCellPosition, toGeographicMapCellPosition)
        local fromColumn::Int32 = AllBinary.getColumn(fromGeographicMapCellPosition)
        local fromRow::Int32 = AllBinary.getRow(fromGeographicMapCellPosition)
        local goColumn::Int32 = AllBinary.getColumn(toGeographicMapCellPosition)
        local goRow::Int32 = AllBinary.getRow(toGeographicMapCellPosition)
        local directionFactory = AllBinary.getInstance(DirectionFactory)
        if fromColumn - Int32(1) == goColumn
            return directionFactory.LEFT
        elseif fromColumn + Int32(1) == goColumn
            return directionFactory.RIGHT
        elseif fromRow - Int32(1) == goRow
            return directionFactory.UP
        elseif fromRow + Int32(1) == goRow
            return directionFactory.DOWN
        elseif fromGeographicMapCellPosition === toGeographicMapCellPosition
            return directionFactory.NO_DIRECTION
        elseif fromRow == goRow && fromColumn == goColumn
            throw(jNewException("Exception", this.MESSAGE))
        end
        return directionFactory.NOT_BORDERED_WITH
end


function getEightDirectionFromCellPositionToAdjacentCellPosition(this::GeographicMapDirectionUtil, fromGeographicMapCellPosition, toGeographicMapCellPosition)
        local fromColumn::Int32 = AllBinary.getColumn(fromGeographicMapCellPosition)
        local fromRow::Int32 = AllBinary.getRow(fromGeographicMapCellPosition)
        local goColumn::Int32 = AllBinary.getColumn(toGeographicMapCellPosition)
        local goRow::Int32 = AllBinary.getRow(toGeographicMapCellPosition)
        local directionFactory = AllBinary.getInstance(DirectionFactory)
        if fromRow == goRow
            if fromColumn - Int32(1) == goColumn
                return directionFactory.LEFT
            elseif fromColumn + Int32(1) == goColumn
                return directionFactory.RIGHT
            end
        elseif fromRow - Int32(1) == goRow
            if fromColumn == goColumn
                return directionFactory.UP
            end
            if fromColumn - Int32(1) == goColumn
                return directionFactory.UP_LEFT
            elseif fromColumn + Int32(1) == goColumn
                return directionFactory.UP_RIGHT
            end
        elseif fromRow + Int32(1) == goRow
            if fromColumn == goColumn
                return directionFactory.DOWN
            end
            if fromColumn - Int32(1) == goColumn
                return directionFactory.DOWN_LEFT
            elseif fromColumn + Int32(1) == goColumn
                return directionFactory.DOWN_RIGHT
            end
        elseif fromGeographicMapCellPosition === toGeographicMapCellPosition
            return directionFactory.NO_DIRECTION
        elseif fromRow == goRow && fromColumn == goColumn
            throw(jNewException("Exception", this.MESSAGE))
        end
        return directionFactory.NOT_BORDERED_WITH
end


function getDirectionFromCellPositionToCellPosition(this::GeographicMapDirectionUtil, fromGeographicMapCellPosition, toGeographicMapCellPosition)
        local fromColumn::Int32 = AllBinary.getColumn(fromGeographicMapCellPosition)
        local fromRow::Int32 = AllBinary.getRow(fromGeographicMapCellPosition)
        local goColumn::Int32 = AllBinary.getColumn(toGeographicMapCellPosition)
        local goRow::Int32 = AllBinary.getRow(toGeographicMapCellPosition)
        local directionFactory = AllBinary.getInstance(DirectionFactory)
        if fromColumn > goColumn
            return directionFactory.LEFT
        elseif fromColumn < goColumn
            return directionFactory.RIGHT
        elseif fromRow > goRow
            return directionFactory.UP
        elseif fromRow < goRow
            return directionFactory.DOWN
        end
        local stringMaker = newStringMaker()
        local string = AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(stringMaker, AllBinary.toStringCellPosition(CellPosition, fromGeographicMapCellPosition)), " == "), AllBinary.toStringCellPosition(CellPosition, toGeographicMapCellPosition)))
        AllBinary.delete(stringMaker, Int32(0), AllBinary.length(stringMaker))
        throw(jNewException("Exception", AllBinary.toString(AllBinary.append(AllBinary.append(stringMaker, "Error: "), string))))
end


function getEightDirectionFromCellPositionToCellPosition(this::GeographicMapDirectionUtil, fromGeographicMapCellPosition, toGeographicMapCellPosition)
        local fromColumn::Int32 = AllBinary.getColumn(fromGeographicMapCellPosition)
        local fromRow::Int32 = AllBinary.getRow(fromGeographicMapCellPosition)
        local goColumn::Int32 = AllBinary.getColumn(toGeographicMapCellPosition)
        local goRow::Int32 = AllBinary.getRow(toGeographicMapCellPosition)
        local directionFactory = AllBinary.getInstance(DirectionFactory)
        if fromGeographicMapCellPosition === toGeographicMapCellPosition
            return directionFactory.NO_DIRECTION
        elseif fromRow == goRow
            if fromColumn > goColumn
                return directionFactory.LEFT
            elseif fromColumn < goColumn
                return directionFactory.RIGHT
            end
        elseif fromRow > goRow
            if fromColumn > goColumn
                return directionFactory.UP_LEFT
            elseif fromColumn < goColumn
                return directionFactory.UP_RIGHT
            elseif fromColumn == goColumn
                return directionFactory.UP
            end
        elseif fromRow < goRow
            if fromColumn > goColumn
                return directionFactory.DOWN_LEFT
            elseif fromColumn < goColumn
                return directionFactory.DOWN_RIGHT
            elseif fromColumn == goColumn
                return directionFactory.DOWN
            end
        end
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, this.ERROR)
        AllBinary.append(stringBuffer, AllBinary.toStringCellPosition(CellPosition, fromGeographicMapCellPosition))
        AllBinary.append(stringBuffer, this.EQUAL)
        AllBinary.append(stringBuffer, AllBinary.toStringCellPosition(CellPosition, toGeographicMapCellPosition))
        throw(jNewException("Exception", AllBinary.toString(stringBuffer)))
end

