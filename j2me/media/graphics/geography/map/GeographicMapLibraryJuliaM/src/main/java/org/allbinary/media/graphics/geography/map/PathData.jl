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

mutable struct PathData <: JObject
    OFFSET::Int32
    PathData() = new()
end

const PathData_instanceValue = Ref{Any}(nothing)
const PathData_instanceSet = Ref(false)
function staticGet_instance(::Type{PathData})
    if !PathData_instanceSet[]
        PathData_instanceSet[] = true
        PathData_instanceValue[] = newPathData()
    end
    PathData_instanceValue[]
end
function staticSet_instance(::Type{PathData}, value)
    PathData_instanceSet[] = true
    PathData_instanceValue[] = value
end

function initFieldsPathData(this::PathData)
    this.OFFSET = Int32(0)
    this.OFFSET = Int32(400)
    nothing
end

function initPathData(this::PathData)
    initFieldsPathData(this)
end

function newPathData()
    this = PathData()
    initPathData(this)
    this
end


function getInstance(::Type{PathData})
        return staticGet_instance(PathData)
end

