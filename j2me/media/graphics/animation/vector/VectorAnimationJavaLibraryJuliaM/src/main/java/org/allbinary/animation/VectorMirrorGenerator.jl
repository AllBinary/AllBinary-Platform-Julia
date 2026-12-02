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
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.pipeline.BasicGraphicsPipeline
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListS

mutable struct VectorMirrorGenerator <: JObject
    logUtil::Any
    vectorAnimationUtil::Any
    VectorMirrorGenerator() = new(nothing, nothing)
end

const VectorMirrorGenerator_instanceValue = Ref{Any}(nothing)
const VectorMirrorGenerator_instanceSet = Ref(false)
function staticGet_instance(::Type{VectorMirrorGenerator})
    if !VectorMirrorGenerator_instanceSet[]
        VectorMirrorGenerator_instanceSet[] = true
        VectorMirrorGenerator_instanceValue[] = AllBinary.newVectorMirrorGenerator()
    end
    VectorMirrorGenerator_instanceValue[]
end
function staticSet_instance(::Type{VectorMirrorGenerator}, value)
    VectorMirrorGenerator_instanceSet[] = true
    VectorMirrorGenerator_instanceValue[] = value
end

function initFieldsVectorMirrorGenerator(this::VectorMirrorGenerator)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.vectorAnimationUtil = AllBinary.getInstance(VectorAnimationUtil)
    nothing
end


function getInstance(::Type{VectorMirrorGenerator})
        return staticGet_instance(VectorMirrorGenerator)
end


function initVectorMirrorGenerator(this::VectorMirrorGenerator)
        initFieldsVectorMirrorGenerator(this)
        nothing
        nothing
end

function newVectorMirrorGenerator()
    initializeJavaClass(VectorMirrorGenerator)
    this = VectorMirrorGenerator()
    initVectorMirrorGenerator(this)
    this
end


function getInstance(this::VectorMirrorGenerator, points::Union{Nothing,AbstractVector}, width::Signed)
        try
            local pointFactory = AllBinary.getInstance(PointFactory)
            local pointBasicArrayList = nothing
            local nextPoints = nothing
            local size2::Int32 = Int32(0)
            local size::Int32 = jArrayLength(points)
            local pointsBasicArrayList = AllBinary.newBasicArrayListS(size)
            let
                local frame::Int32 = (0 % Int32)
                while frame < size
                try
                nextPoints = points[frame + 1]
                size2 = jArrayLength(nextPoints)
                pointBasicArrayList = AllBinary.newBasicArrayListS(size2)
                let
                    local index::Int32 = (0 % Int32)
                    while index < size2
                    try
                    AllBinary.add(pointBasicArrayList, AllBinary.createXY(pointFactory, nextPoints[index + 1][(0 % Int32) + 1], nextPoints[index + 1][(1 % Int32) + 1]))
                    finally
                        index += Int32(1)
                    end
                    end
                end
                AllBinary.add(pointsBasicArrayList, pointBasicArrayList)
                finally
                    frame += Int32(1)
                end
                end
            end
            let
                index = (0 % Int32)
                while index < jArrayLength(points)
                try
                AllBinary.add(pointsBasicArrayList, AllBinary.getInstance(this, (pointsBasicArrayList.objectArray[index + 1]), width))
                finally
                    index += Int32(1)
                end
                end
            end
            local newPoints = AllBinary.toAnimationArrayFromListOfPointList(this.vectorAnimationUtil, pointsBasicArrayList)
            return newPoints
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return AllBinary.getInstance(NullUtil).NULL_INT_ARRAY_ARRAY_ARRAY
        end
end


function getInstance(this::VectorMirrorGenerator, pointBasicArrayList::jOverloadType(:BasicArrayList), width::Signed)
        local graphicsPipe = AllBinary.newBasicGraphicsPipeline(pointBasicArrayList)
        AllBinary.createMatrix(graphicsPipe)
        AllBinary.mirror(graphicsPipe, width)
        return AllBinary.getMatrix(graphicsPipe)
end

