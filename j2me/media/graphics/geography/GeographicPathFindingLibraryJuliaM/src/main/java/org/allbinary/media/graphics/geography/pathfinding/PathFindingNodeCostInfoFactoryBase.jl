#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding

mutable struct PathFindingNodeCostInfoFactoryBase <: JObject
    PathFindingNodeCostInfoFactoryBase() = new()
end

const PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue = Ref{Any}(nothing)
const PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet = Ref(false)
function staticGet_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(::Type{PathFindingNodeCostInfoFactoryBase})
    if !PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet[]
        PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet[] = true
        PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue[] = newPathFindingNodeCostInfoFactoryBase()
    end
    PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue[]
end
function staticSet_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(::Type{PathFindingNodeCostInfoFactoryBase}, value)
    PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASESet[] = true
    PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASEValue[] = value
end

function initFieldsPathFindingNodeCostInfoFactoryBase(this::PathFindingNodeCostInfoFactoryBase)
    nothing
end

function initPathFindingNodeCostInfoFactoryBase(this::PathFindingNodeCostInfoFactoryBase)
    initFieldsPathFindingNodeCostInfoFactoryBase(this)
end

function newPathFindingNodeCostInfoFactoryBase()
    this = PathFindingNodeCostInfoFactoryBase()
    initPathFindingNodeCostInfoFactoryBase(this)
    this
end


function create(this::PathFindingNodeCostInfoFactoryBase, geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function getTotalCost(this::PathFindingNodeCostInfoFactoryBase, geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition)
        throw(jNewException("RuntimeException", ""))
end

