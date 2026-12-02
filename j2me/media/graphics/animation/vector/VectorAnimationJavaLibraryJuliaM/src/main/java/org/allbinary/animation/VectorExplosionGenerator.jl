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
# package org.allbinary.animation
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.pipeline.RandomRotationFactory
# java-import org.allbinary.graphics.pipeline.RandomTranslation
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.util.BasicArrayListS

mutable struct VectorExplosionGenerator <: JObject
    RANDOM::Any
    ROTATION::Any
    vectorAnimationUtil::Any
    randomRotationFactory::Any
    VectorExplosionGenerator() = new(nothing, nothing, nothing, nothing)
end

const VectorExplosionGenerator_instanceValue = Ref{Any}(nothing)
const VectorExplosionGenerator_instanceSet = Ref(false)
function staticGet_instance(::Type{VectorExplosionGenerator})
    if !VectorExplosionGenerator_instanceSet[]
        VectorExplosionGenerator_instanceSet[] = true
        VectorExplosionGenerator_instanceValue[] = AllBinary.newVectorExplosionGenerator()
    end
    VectorExplosionGenerator_instanceValue[]
end
function staticSet_instance(::Type{VectorExplosionGenerator}, value)
    VectorExplosionGenerator_instanceSet[] = true
    VectorExplosionGenerator_instanceValue[] = value
end

function initFieldsVectorExplosionGenerator(this::VectorExplosionGenerator)
    this.RANDOM = AllBinary.newVectorExplosionType()
    this.ROTATION = AllBinary.newVectorExplosionType()
    this.vectorAnimationUtil = AllBinary.getInstance(VectorAnimationUtil)
    this.randomRotationFactory = AllBinary.getInstance(RandomRotationFactory)
    nothing
end


function getInstance(::Type{VectorExplosionGenerator})
        return staticGet_instance(VectorExplosionGenerator)
end


function initVectorExplosionGenerator(this::VectorExplosionGenerator)
        initFieldsVectorExplosionGenerator(this)
        nothing
        nothing
end

function newVectorExplosionGenerator()
    initializeJavaClass(VectorExplosionGenerator)
    this = VectorExplosionGenerator()
    initVectorExplosionGenerator(this)
    this
end


function createList(this::VectorExplosionGenerator, list::jOverloadType(:BasicArrayList), howMuch, type_::jOverloadType(:VectorExplosionType))
        local point = nothing
        local size::Int32 = AllBinary.size(list)
        local points = jNewArrayOf(Vector{Int32}, size, () -> jNewArray(Int32, (2 % Int32), Int32(0)))
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            point = (list.objectArray[index + 1])
            points[index + 1][(0 % Int32) + 1] = AllBinary.getX(point)
            points[index + 1][(1 % Int32) + 1] = AllBinary.getY(point)
            finally
                index += Int32(1)
            end
            end
        end
        return AllBinary.createListFromPoints(this, list, points, howMuch, type_)
end


function getInstance(this::VectorExplosionGenerator, points, howMuch, type_::jOverloadType(:VectorExplosionType))
        local pointsBasicArrayList = AllBinary.getInstanceStartFrame(this, points, howMuch, type_, true)
        local tempBasicArrayList = (pointsBasicArrayList.objectArray[(0 % Int32) + 1])
        local newPoints = AllBinary.toAnimationArrayFromListOfPointListWithPointsPerFrame(this.vectorAnimationUtil, pointsBasicArrayList, AllBinary.size(tempBasicArrayList))
        return newPoints
end


function getInstanceStartFrame(this::VectorExplosionGenerator, points, howMuch, type_::jOverloadType(:VectorExplosionType), startFrame)
        try
            local pointsBasicArrayList = AllBinary.newBasicArrayListS(howMuch)
            AllBinary.add(pointsBasicArrayList, AllBinary.createPointsBasicArrayList(this, points))
            local frameIndex::Int32 = (0 % Int32)
            local tempBasicArrayList = nothing
            local pointBasicArrayList = nothing
            while frameIndex < howMuch
                tempBasicArrayList = (pointsBasicArrayList.objectArray[frameIndex + 1])
                pointBasicArrayList = AllBinary.createListFromPoints(this, tempBasicArrayList, points, howMuch, type_)
                AllBinary.add(pointsBasicArrayList, pointBasicArrayList)
                frameIndex += Int32(1)
            end
            if !startFrame
                AllBinary.removeAt(pointsBasicArrayList, (0 % Int32))
            end
            return pointsBasicArrayList
        catch e
            throw(e)
        end
end


function createListFromPoints(this::VectorExplosionGenerator, tempBasicArrayList::jOverloadType(:BasicArrayList), points, howMuch, type_::jOverloadType(:VectorExplosionType))
        local index::Int32 = (0 % Int32)
        local pointBasicArrayList = AllBinary.newBasicArrayListD()
        local sectionBasicArrayList = nothing
        while index < jArrayLength(points)
            sectionBasicArrayList = AllBinary.newBasicArrayListD()
            while points[index + 1][(0 % Int32) + 1] != (1000 % Int32)
                AllBinary.add(sectionBasicArrayList, tempBasicArrayList.objectArray[index + 1])
                index += Int32(1)
                if index >= jArrayLength(points)
                    break
                end
            end
            sectionBasicArrayList = AllBinary.getInstance(RandomTranslation, sectionBasicArrayList, howMuch)
            if type_ === this.ROTATION
                sectionBasicArrayList = AllBinary.getInstanceList(this.randomRotationFactory, sectionBasicArrayList, howMuch)
            end
            local size::Int32 = AllBinary.size(sectionBasicArrayList)
            let
                local index2::Int32 = (0 % Int32)
                while index2 < size
                try
                AllBinary.add(pointBasicArrayList, sectionBasicArrayList.objectArray[index2 + 1])
                finally
                    index2 += Int32(1)
                end
                end
            end
            if index >= jArrayLength(points)
                break
            elseif points[index + 1][(0 % Int32) + 1] == (1000 % Int32)
                AllBinary.add(pointBasicArrayList, tempBasicArrayList.objectArray[index + 1])
                index += Int32(1)
            end
        end
        return pointBasicArrayList
end


function createPointsBasicArrayList(this::VectorExplosionGenerator, points)
        if jArrayLength(points) == (0 % Int32)
            throw(jNewException("Exception", "Not Points Provided"))
        end
        local firstPointBasicArrayList = AllBinary.newBasicArrayListS(jArrayLength(points))
        local pointFactory = AllBinary.getInstance(PointFactory)
        let
            local index::Int32 = (0 % Int32)
            while index < jArrayLength(points)
            try
            AllBinary.add(firstPointBasicArrayList, AllBinary.createXY(pointFactory, points[index + 1][(0 % Int32) + 1], points[index + 1][(1 % Int32) + 1]))
            finally
                index += Int32(1)
            end
            end
        end
        return firstPointBasicArrayList
end

