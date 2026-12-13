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
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.direction.Direction
# java-import org.allbinary.direction.DirectionFactory
# java-import org.allbinary.graphics.CellPosition

mutable struct GeographicMapDirectionUtil <: JObject
    MESSAGE_pGeographicMapDirectionUtil::Any
    ERROR_pGeographicMapDirectionUtil::Any
    EQUAL_pGeographicMapDirectionUtil::Any
    GeographicMapDirectionUtil() = new(nothing, nothing, nothing)
end

const GeographicMapDirectionUtil_instanceValue = Ref{Any}(nothing)
const GeographicMapDirectionUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{GeographicMapDirectionUtil})
    if !GeographicMapDirectionUtil_instanceSet[]
        GeographicMapDirectionUtil_instanceSet[] = true
        GeographicMapDirectionUtil_instanceValue[] = AllBinary.newGeographicMapDirectionUtil()
    end
    GeographicMapDirectionUtil_instanceValue[]
end
function staticSet_instance(::Type{GeographicMapDirectionUtil}, value)
    GeographicMapDirectionUtil_instanceSet[] = true
    GeographicMapDirectionUtil_instanceValue[] = value
end

function initFieldsGeographicMapDirectionUtil(this::GeographicMapDirectionUtil)
    this.MESSAGE_pGeographicMapDirectionUtil = "Cell Position should have been cached!!!"
    this.ERROR_pGeographicMapDirectionUtil = "Error: "
    this.EQUAL_pGeographicMapDirectionUtil = " == "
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
    initializeJavaClass(GeographicMapDirectionUtil)
    this = GeographicMapDirectionUtil()
    initGeographicMapDirectionUtil(this)
    this
end


function getDirectionFromCellPositionToAdjacentCellPosition(this::GeographicMapDirectionUtil, fromGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), toGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local fromColumn::Int32 = AllBinary.getColumn(fromGeographicMapCellPosition)
        local fromRow::Int32 = AllBinary.getRow(fromGeographicMapCellPosition)
        local goColumn::Int32 = AllBinary.getColumn(toGeographicMapCellPosition)
        local goRow::Int32 = AllBinary.getRow(toGeographicMapCellPosition)
        local directionFactory = AllBinary.getInstance(DirectionFactory)
        if fromColumn - (1 % Int32) == goColumn
            return directionFactory.LEFT
        elseif fromColumn + (1 % Int32) == goColumn
            return directionFactory.RIGHT
        elseif fromRow - (1 % Int32) == goRow
            return directionFactory.UP
        elseif fromRow + (1 % Int32) == goRow
            return directionFactory.DOWN
        elseif fromGeographicMapCellPosition === toGeographicMapCellPosition
            return directionFactory.NO_DIRECTION
        elseif fromRow == goRow && fromColumn == goColumn
            throw(jNewException("Exception", this.MESSAGE_pGeographicMapDirectionUtil))
        end
        return directionFactory.NOT_BORDERED_WITH
end


function getEightDirectionFromCellPositionToAdjacentCellPosition(this::GeographicMapDirectionUtil, fromGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), toGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local fromColumn::Int32 = AllBinary.getColumn(fromGeographicMapCellPosition)
        local fromRow::Int32 = AllBinary.getRow(fromGeographicMapCellPosition)
        local goColumn::Int32 = AllBinary.getColumn(toGeographicMapCellPosition)
        local goRow::Int32 = AllBinary.getRow(toGeographicMapCellPosition)
        local directionFactory = AllBinary.getInstance(DirectionFactory)
        if fromRow == goRow
            if fromColumn - (1 % Int32) == goColumn
                return directionFactory.LEFT
            elseif fromColumn + (1 % Int32) == goColumn
                return directionFactory.RIGHT
            end
        elseif fromRow - (1 % Int32) == goRow
            if fromColumn == goColumn
                return directionFactory.UP
            end
            if fromColumn - (1 % Int32) == goColumn
                return directionFactory.UP_LEFT
            elseif fromColumn + (1 % Int32) == goColumn
                return directionFactory.UP_RIGHT
            end
        elseif fromRow + (1 % Int32) == goRow
            if fromColumn == goColumn
                return directionFactory.DOWN
            end
            if fromColumn - (1 % Int32) == goColumn
                return directionFactory.DOWN_LEFT
            elseif fromColumn + (1 % Int32) == goColumn
                return directionFactory.DOWN_RIGHT
            end
        elseif fromGeographicMapCellPosition === toGeographicMapCellPosition
            return directionFactory.NO_DIRECTION
        elseif fromRow == goRow && fromColumn == goColumn
            throw(jNewException("Exception", this.MESSAGE_pGeographicMapDirectionUtil))
        end
        return directionFactory.NOT_BORDERED_WITH
end


function getDirectionFromCellPositionToCellPosition(this::GeographicMapDirectionUtil, fromGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), toGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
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
        local stringMaker = AllBinary.newStringMaker()
        local string = AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(stringMaker, AllBinary.toStringCellPosition(CellPosition, fromGeographicMapCellPosition)), " == "), AllBinary.toStringCellPosition(CellPosition, toGeographicMapCellPosition)))
        AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
        throw(jNewException("Exception", AllBinary.toString(AllBinary.append(AllBinary.append(stringMaker, "Error: "), string))))
end


function getEightDirectionFromCellPositionToCellPosition(this::GeographicMapDirectionUtil, fromGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition), toGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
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
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, this.ERROR_pGeographicMapDirectionUtil)
        AllBinary.append(stringBuffer, AllBinary.toStringCellPosition(CellPosition, fromGeographicMapCellPosition))
        AllBinary.append(stringBuffer, this.EQUAL_pGeographicMapDirectionUtil)
        AllBinary.append(stringBuffer, AllBinary.toStringCellPosition(CellPosition, toGeographicMapCellPosition))
        throw(jNewException("Exception", AllBinary.toString(stringBuffer)))
end

