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
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListUtil
# java-interfaces PathFindingInfo PathFindingInfoInterface

mutable struct PathFindingInfo <: JObject
    pathFinder_pPathFindingInfo::Any
    startPathFindingNodeList_pPathFindingInfo::Any
    endPathFindingNodeList_pPathFindingInfo::Any
    pathFindingNodeCostInfoFactoryInterface_pPathFindingInfo::Any
    PathFindingInfo() = new(nothing, nothing, nothing, nothing)
end

const PathFindingInfo_NULL_PATH_FINDING_INFOValue = Ref{Any}(nothing)
const PathFindingInfo_NULL_PATH_FINDING_INFOSet = Ref(false)
function staticGet_NULL_PATH_FINDING_INFO(::Type{PathFindingInfo})
    if !PathFindingInfo_NULL_PATH_FINDING_INFOSet[]
        PathFindingInfo_NULL_PATH_FINDING_INFOSet[] = true
        PathFindingInfo_NULL_PATH_FINDING_INFOValue[] = AllBinary.newPathFindingInfo(staticGet_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(PathFindingNodeCostInfoFactoryBase), AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil)), AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil)))
    end
    PathFindingInfo_NULL_PATH_FINDING_INFOValue[]
end
function staticSet_NULL_PATH_FINDING_INFO(::Type{PathFindingInfo}, value)
    PathFindingInfo_NULL_PATH_FINDING_INFOSet[] = true
    PathFindingInfo_NULL_PATH_FINDING_INFOValue[] = value
end

function initFieldsPathFindingInfo(this::PathFindingInfo)
    this.pathFinder_pPathFindingInfo = staticGet_NULL_GEOGRAPHIC_PATH_FINDER_BASE(GeographicPathFinderBase)
    
    
    
    nothing
end


function initPathFindingInfo(this::PathFindingInfo, pathFindingNodeCostInfoFactoryInterface::jOverloadType(:PathFindingNodeCostInfoFactoryBase), startPathFindingNodeList::jOverloadType(:BasicArrayList), endPathFindingNodeList::jOverloadType(:BasicArrayList))
        initFieldsPathFindingInfo(this)
        this.pathFindingNodeCostInfoFactoryInterface_pPathFindingInfo = pathFindingNodeCostInfoFactoryInterface
        this.startPathFindingNodeList_pPathFindingInfo = startPathFindingNodeList
        this.endPathFindingNodeList_pPathFindingInfo = endPathFindingNodeList
        nothing
end

function newPathFindingInfo(pathFindingNodeCostInfoFactoryInterface::jOverloadType(:PathFindingNodeCostInfoFactoryBase), startPathFindingNodeList::jOverloadType(:BasicArrayList), endPathFindingNodeList::jOverloadType(:BasicArrayList))
    initializeJavaClass(PathFindingInfo)
    this = PathFindingInfo()
    initPathFindingInfo(this, pathFindingNodeCostInfoFactoryInterface, startPathFindingNodeList, endPathFindingNodeList)
    this
end


function getStartPathFindingNodeList(this::PathFindingInfo)
        return this.startPathFindingNodeList_pPathFindingInfo
end


function getEndPathFindingNodeList(this::PathFindingInfo)
        return this.endPathFindingNodeList_pPathFindingInfo
end


function getPathFinder(this::PathFindingInfo)
        return this.pathFinder_pPathFindingInfo
end


function addStartPathFindingNode(this::PathFindingInfo, startPathFindingNode::jOverloadType(:PathFindingNode))
        AllBinary.add(this.startPathFindingNodeList_pPathFindingInfo, startPathFindingNode)
        nothing
end


function addEndPathFindingNode(this::PathFindingInfo, endPathFindingNode::jOverloadType(:PathFindingNode))
        AllBinary.add(this.endPathFindingNodeList_pPathFindingInfo, endPathFindingNode)
        nothing
end


function setPathFinder(this::PathFindingInfo, pathFinder::jOverloadType(:GeographicPathFinderBase))
        this.pathFinder_pPathFindingInfo = pathFinder
        nothing
end


function getPathFindingNodeCostInfoFactoryInterface(this::PathFindingInfo)
        return this.pathFindingNodeCostInfoFactoryInterface_pPathFindingInfo
end

