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

#1.4.2
mutable struct PathFinderGraphVisitorBase <: JObject
    PathFinderGraphVisitorBase() = new()
end


function initFieldsPathFinderGraphVisitorBase(this::PathFinderGraphVisitorBase)
    nothing
end

function initPathFinderGraphVisitorBase(this::PathFinderGraphVisitorBase)
    initFieldsPathFinderGraphVisitorBase(this)
end

function newPathFinderGraphVisitorBase()
    this = PathFinderGraphVisitorBase()
    initPathFinderGraphVisitorBase(this)
    this
end


function visit(this::PathFinderGraphVisitorBase, graph, startPathFindingNodeList, endPathFindingNodeList)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function fixPath(this::PathFinderGraphVisitorBase, startPathFindingNodeList, endPathFindingNodeList, pathList)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function isValid(this::PathFinderGraphVisitorBase, graphPath)
        throw(jNewException("RuntimeException", ""))
end


function getInvalidReason(this::PathFinderGraphVisitorBase, graphPath)
        throw(jNewException("RuntimeException", ""))
end

