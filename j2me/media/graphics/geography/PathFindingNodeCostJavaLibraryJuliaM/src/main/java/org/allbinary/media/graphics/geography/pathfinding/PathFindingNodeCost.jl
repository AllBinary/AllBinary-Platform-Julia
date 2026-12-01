#=
 
  AllBinary Open License Version 1
  Copyright (c) 2006 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

# extends PathFindingNode: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PathFindingNodeCost <: JObject
    commonSeps::Any
    pathFindingNodeCostInfoP::Any
    PathFindingNodeCost() = new()
end

const PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue = Ref{Any}(nothing)
const PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet = Ref(false)
function staticGet_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY(::Type{PathFindingNodeCost})
    if !PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet[]
        PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet[] = true
        PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue[] = jNewArrayOf(Vector{Any}, Int32(0), () -> jNewArray(Any, Int32(0), nothing))
    end
    PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue[]
end
function staticSet_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY(::Type{PathFindingNodeCost}, value)
    PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYSet[] = true
    PathFindingNodeCost_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAYValue[] = value
end

function initFieldsPathFindingNodeCost(this::PathFindingNodeCost)
    this.commonSeps = nothing
    this.pathFindingNodeCostInfoP = nothing
    this.commonSeps = AllBinary.getInstance(CommonSeps)
    
    nothing
end


function initPathFindingNodeCost(this::PathFindingNodeCost, parent, geographicMapCellPosition, pathFindingNodeCostInfo)
        initPathFindingNode(this, parent, geographicMapCellPosition)
        initFieldsPathFindingNodeCost(this)
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo
        if this.geographicMapCellPosition === nothing
            throw(jNewException("Exception", "No GeographicMapCellPosition"))
        end
        if AllBinary.getPathFindingNodeCostInfo(this) === nothing
            throw(jNewException("Exception", "No PathFindingNodeCostInfo"))
        end
        nothing
end

function newPathFindingNodeCost(parent, geographicMapCellPosition, pathFindingNodeCostInfo)
    this = PathFindingNodeCost()
    initPathFindingNodeCost(this, parent, geographicMapCellPosition, pathFindingNodeCostInfo)
    this
end


function getPathFindingNodeCostInfo(this::PathFindingNodeCost)
        return this.pathFindingNodeCostInfoP
end


function setPathFindingNodeCostInfo(this::PathFindingNodeCost, pathFindingNodeCostInfo)
        this.pathFindingNodeCostInfoP = pathFindingNodeCostInfo
        nothing
end


function compareTo(this::PathFindingNodeCost, pathFindingNodeCost)
        return AllBinary.compareTo(this.pathFindingNodeCostInfoP, pathFindingNodeCost.pathFindingNodeCostInfoP)
end


function toString(this::PathFindingNodeCost)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, jClassName(this))
        AllBinary.append(stringBuffer, AllBinary.getInstance(CommonLabels).COLON_SEP)
        AllBinary.append(stringBuffer, AllBinary.toString(AllBinary.getPathFindingNodeCostInfo(this)))
        AllBinary.append(stringBuffer, " Path: ")
        AllBinary.append(stringBuffer, AllBinary.toString(this.geographicMapCellPosition))
        local pathFindingNode = (this.parent)
        while pathFindingNode !== nothing
            AllBinary.append(stringBuffer, AllBinary.toString(pathFindingNode.geographicMapCellPosition))
            AllBinary.append(stringBuffer, this.commonSeps.SPACE)
            pathFindingNode = (pathFindingNode.parent)
        end
        return AllBinary.toString(stringBuffer)
end

