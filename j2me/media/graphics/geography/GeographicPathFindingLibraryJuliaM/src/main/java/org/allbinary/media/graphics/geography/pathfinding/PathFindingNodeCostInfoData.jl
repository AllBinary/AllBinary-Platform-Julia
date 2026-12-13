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
# package org.allbinary.media.graphics.geography.pathfinding

mutable struct PathFindingNodeCostInfoData <: JObject
    MAX_TOTAL_COST::Int32
    MAX_NODE_COST::Int32
    PathFindingNodeCostInfoData() = new(Int32(0), Int32(0))
end

const PathFindingNodeCostInfoData_instanceValue = Ref{Any}(nothing)
const PathFindingNodeCostInfoData_instanceSet = Ref(false)
function staticGet_instance(::Type{PathFindingNodeCostInfoData})
    if !PathFindingNodeCostInfoData_instanceSet[]
        PathFindingNodeCostInfoData_instanceSet[] = true
        PathFindingNodeCostInfoData_instanceValue[] = AllBinary.newPathFindingNodeCostInfoData()
    end
    PathFindingNodeCostInfoData_instanceValue[]
end
function staticSet_instance(::Type{PathFindingNodeCostInfoData}, value)
    PathFindingNodeCostInfoData_instanceSet[] = true
    PathFindingNodeCostInfoData_instanceValue[] = value
end

function initFieldsPathFindingNodeCostInfoData(this::PathFindingNodeCostInfoData)
    this.MAX_TOTAL_COST = staticGet_MAX_VALUE(Integer)
    this.MAX_NODE_COST = jDivide(staticGet_MAX_VALUE(Integer), (10000 % Int32))
    nothing
end


function getInstance(::Type{PathFindingNodeCostInfoData})
        return staticGet_instance(PathFindingNodeCostInfoData)
end


function initPathFindingNodeCostInfoData(this::PathFindingNodeCostInfoData)
        initFieldsPathFindingNodeCostInfoData(this)
        nothing
        nothing
end

function newPathFindingNodeCostInfoData()
    initializeJavaClass(PathFindingNodeCostInfoData)
    this = PathFindingNodeCostInfoData()
    initPathFindingNodeCostInfoData(this)
    this
end

