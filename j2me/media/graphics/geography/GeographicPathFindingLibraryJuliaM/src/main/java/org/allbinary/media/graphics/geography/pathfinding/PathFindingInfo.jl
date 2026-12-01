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

mutable struct PathFindingInfo <: JObject
    pathFinder::Any
    startPathFindingNodeList::Any
    endPathFindingNodeList::Any
    pathFindingNodeCostInfoFactoryInterface::Any
    PathFindingInfo() = new()
end

const PathFindingInfo_NULL_PATH_FINDING_INFOValue = Ref{Any}(nothing)
const PathFindingInfo_NULL_PATH_FINDING_INFOSet = Ref(false)
function staticGet_NULL_PATH_FINDING_INFO(::Type{PathFindingInfo})
    if !PathFindingInfo_NULL_PATH_FINDING_INFOSet[]
        PathFindingInfo_NULL_PATH_FINDING_INFOSet[] = true
        PathFindingInfo_NULL_PATH_FINDING_INFOValue[] = newPathFindingInfo(staticGet_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(PathFindingNodeCostInfoFactoryBase), AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil)), AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil)))
    end
    PathFindingInfo_NULL_PATH_FINDING_INFOValue[]
end
function staticSet_NULL_PATH_FINDING_INFO(::Type{PathFindingInfo}, value)
    PathFindingInfo_NULL_PATH_FINDING_INFOSet[] = true
    PathFindingInfo_NULL_PATH_FINDING_INFOValue[] = value
end

function initFieldsPathFindingInfo(this::PathFindingInfo)
    this.pathFinder = nothing
    this.startPathFindingNodeList = nothing
    this.endPathFindingNodeList = nothing
    this.pathFindingNodeCostInfoFactoryInterface = nothing
    this.pathFinder = staticGet_NULL_GEOGRAPHIC_PATH_FINDER_BASE(GeographicPathFinderBase)
    
    
    
    nothing
end


function initPathFindingInfo(this::PathFindingInfo, pathFindingNodeCostInfoFactoryInterface, startPathFindingNodeList, endPathFindingNodeList)
        initFieldsPathFindingInfo(this)
        this.pathFindingNodeCostInfoFactoryInterface = pathFindingNodeCostInfoFactoryInterface
        this.startPathFindingNodeList = startPathFindingNodeList
        this.endPathFindingNodeList = endPathFindingNodeList
        nothing
end

function newPathFindingInfo(pathFindingNodeCostInfoFactoryInterface, startPathFindingNodeList, endPathFindingNodeList)
    this = PathFindingInfo()
    initPathFindingInfo(this, pathFindingNodeCostInfoFactoryInterface, startPathFindingNodeList, endPathFindingNodeList)
    this
end


function getStartPathFindingNodeList(this::PathFindingInfo)
        return this.startPathFindingNodeList
end


function getEndPathFindingNodeList(this::PathFindingInfo)
        return this.endPathFindingNodeList
end


function getPathFinder(this::PathFindingInfo)
        return this.pathFinder
end


function addStartPathFindingNode(this::PathFindingInfo, startPathFindingNode)
        AllBinary.add(this.startPathFindingNodeList, startPathFindingNode)
        nothing
end


function addEndPathFindingNode(this::PathFindingInfo, endPathFindingNode)
        AllBinary.add(this.endPathFindingNodeList, endPathFindingNode)
        nothing
end


function setPathFinder(this::PathFindingInfo, pathFinder)
        this.pathFinder = pathFinder
        nothing
end


function getPathFindingNodeCostInfoFactoryInterface(this::PathFindingInfo)
        return this.pathFindingNodeCostInfoFactoryInterface
end

