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

mutable struct PathGenerator <: JObject
    PathGenerator() = new()
end

const PathGenerator_SINGLETONValue = Ref{Any}(nothing)
const PathGenerator_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{PathGenerator})
    if !PathGenerator_SINGLETONSet[]
        PathGenerator_SINGLETONSet[] = true
        PathGenerator_SINGLETONValue[] = newPathGenerator()
    end
    PathGenerator_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{PathGenerator}, value)
    PathGenerator_SINGLETONSet[] = true
    PathGenerator_SINGLETONValue[] = value
end

function initFieldsPathGenerator(this::PathGenerator)
    nothing
end


function getInstance(::Type{PathGenerator})
        return staticGet_SINGLETON(PathGenerator)
end


function initPathGenerator(this::PathGenerator)
        initFieldsPathGenerator(this)
        nothing
        nothing
end

function newPathGenerator()
    this = PathGenerator()
    initPathGenerator(this)
    this
end


function init(this::PathGenerator, geographicMapInterface, totalPaths)
        nothing
        nothing
end


function getInstanceNoCache(this::PathGenerator, geographicMapInterface, pathFindingInfo, totalPaths)
        local geographicMapCellPositionBasicArrayList = AllBinary.create(this, geographicMapInterface, pathFindingInfo, totalPaths)
        return geographicMapCellPositionBasicArrayList
end


function createList(this::PathGenerator, geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths)
        throw(jNewException("RuntimeException", ""))
end


function create(this::PathGenerator, geographicMapInterface, pathFindingInfo, totalPaths)
        local startPathFindingNodeList = AllBinary.getStartPathFindingNodeList(pathFindingInfo)
        local endPathFindingNodeList = AllBinary.getEndPathFindingNodeList(pathFindingInfo)
        local geographicPathFinderInterface = AllBinary.getPathFinder(pathFindingInfo)
        local geographicMapCellPositionBasicArrayList = AllBinary.searchTotalPath(geographicPathFinderInterface, startPathFindingNodeList, endPathFindingNodeList, totalPaths)
        return geographicMapCellPositionBasicArrayList
end


function createN(this::PathGenerator, geographicMapInterface, pathFindingInfo, totalPaths, multipassState)
        local startPathFindingNodeList = AllBinary.getStartPathFindingNodeList(pathFindingInfo)
        local endPathFindingNodeList = AllBinary.getEndPathFindingNodeList(pathFindingInfo)
        local geographicPathFinderInterface = AllBinary.getPathFinder(pathFindingInfo)
        local geographicMapCellPositionBasicArrayList = AllBinary.searchTotalPathN(geographicPathFinderInterface, startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState)
        return geographicMapCellPositionBasicArrayList
end


function isValid(this::PathGenerator, pathList, geographicMapCellHistory)
        throw(jNewException("RuntimeException", ""))
end

