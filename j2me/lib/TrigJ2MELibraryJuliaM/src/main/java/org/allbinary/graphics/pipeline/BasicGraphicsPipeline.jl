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
# package org.allbinary.graphics.pipeline
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.math.Angle
# java-import org.allbinary.math.NoDecimalTrigTable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct BasicGraphicsPipeline <: JObject
    pointBasicArrayList::Any
    noDecimalTrigTable::Any
    BasicGraphicsPipeline() = new(nothing, nothing)
end


function initFieldsBasicGraphicsPipeline(this::BasicGraphicsPipeline)
    
    this.noDecimalTrigTable = AllBinary.getInstance(NoDecimalTrigTable)
    nothing
end


function initBasicGraphicsPipeline(this::BasicGraphicsPipeline, points::jOverloadType(:BasicArrayList))
        initFieldsBasicGraphicsPipeline(this)
        this.pointBasicArrayList = points
        nothing
end

function newBasicGraphicsPipeline(points::jOverloadType(:BasicArrayList))
    initializeJavaClass(BasicGraphicsPipeline)
    this = BasicGraphicsPipeline()
    initBasicGraphicsPipeline(this, points)
    this
end


function setInitMatrix(this::BasicGraphicsPipeline, points::jOverloadType(:BasicArrayList))
        this.pointBasicArrayList = points
        nothing
end


function createMatrix(this::BasicGraphicsPipeline)
        nothing
        nothing
end


function translate(this::BasicGraphicsPipeline, x, y)
        local newBasicArrayList = AllBinary.newBasicArrayListD()
        local size::Int32 = AllBinary.size(this.pointBasicArrayList)
        local pointFactory = AllBinary.getInstance(PointFactory)
        local secondPoint = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            secondPoint = (this.pointBasicArrayList.objectArray[index + 1])
            if AllBinary.getX(secondPoint) != (1000 % Int32)
                AllBinary.add(newBasicArrayList, AllBinary.createXY(pointFactory, jAdd(AllBinary.getX(secondPoint), x), jAdd(AllBinary.getY(secondPoint), y)))
            else
                AllBinary.add(newBasicArrayList, secondPoint)
            end
            finally
                index += Int32(1)
            end
            end
        end
        this.pointBasicArrayList = newBasicArrayList
        nothing
end


function rotateToAngle(this::BasicGraphicsPipeline, angle::jOverloadType(:Angle))
        AllBinary.rotate(this, jNarrow(Int32, AllBinary.getValue(angle)))
        nothing
end


function rotate(this::BasicGraphicsPipeline, angle)
        local newBasicArrayList = AllBinary.newBasicArrayListD()
        local secondPoint = nothing
        local y::Int64 = Int64(0)
        local secondX::Int64 = Int64(0)
        local secondY::Int64 = Int64(0)
        local point = nothing
        local pointFactory = AllBinary.getInstance(PointFactory)
        local size::Int32 = AllBinary.size(this.pointBasicArrayList)
        local sin::Int64 = Int64(0)
        local cos::Int64 = Int64(0)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            secondPoint = (this.pointBasicArrayList.objectArray[index + 1])
            if AllBinary.getX(secondPoint) != (1000 % Int32)
                sin = AllBinary.sin(this.noDecimalTrigTable, angle)
                cos = AllBinary.cos(this.noDecimalTrigTable, angle)
                y = AllBinary.getY(secondPoint) * sin
                secondX = (AllBinary.getX(secondPoint) * cos) - y
                secondY = jAdd((AllBinary.getX(secondPoint) * sin), (AllBinary.getY(secondPoint) * cos))
                point = AllBinary.createXY(pointFactory, jDivide(jNarrow(Int32, secondX), (10000 % Int32)), jDivide(jNarrow(Int32, secondY), (10000 % Int32)))
                AllBinary.add(newBasicArrayList, point)
            else
                AllBinary.add(newBasicArrayList, secondPoint)
            end
            finally
                index += Int32(1)
            end
            end
        end
        this.pointBasicArrayList = newBasicArrayList
        nothing
end


function mirror(this::BasicGraphicsPipeline, width)
        local pointFactory = AllBinary.getInstance(PointFactory)
        local halfWidth::Int32 = (width >> (1 % Int32))
        local newBasicArrayList = AllBinary.newBasicArrayListD()
        local secondPoint = nothing
        local newX::Int32 = Int32(0)
        local point = nothing
        local size::Int32 = AllBinary.size(this.pointBasicArrayList)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            secondPoint = (this.pointBasicArrayList.objectArray[index + 1])
            if AllBinary.getX(secondPoint) != (1000 % Int32)
                newX = (0 % Int32)
                if AllBinary.getX(secondPoint) > halfWidth
                    newX = halfWidth - (AllBinary.getX(secondPoint) - halfWidth)
                else
                    newX = jAdd(halfWidth, (halfWidth - AllBinary.getX(secondPoint)))
                end
                point = AllBinary.createXY(pointFactory, newX, AllBinary.getY(secondPoint))
                AllBinary.add(newBasicArrayList, point)
            else
                AllBinary.add(newBasicArrayList, secondPoint)
            end
            finally
                index += Int32(1)
            end
            end
        end
        this.pointBasicArrayList = newBasicArrayList
        nothing
end


function getMatrix(this::BasicGraphicsPipeline)
        return this.pointBasicArrayList
end

