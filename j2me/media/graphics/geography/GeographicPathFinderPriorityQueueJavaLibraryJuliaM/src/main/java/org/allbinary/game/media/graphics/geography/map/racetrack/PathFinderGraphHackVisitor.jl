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
# package org.allbinary.game.media.graphics.geography.map.racetrack

#1.4.2
# extends BasePathFinderGraphVisitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PathFinderGraphHackVisitor <: JObject
    PathFinderGraphHackVisitor() = new()
end


function initFieldsPathFinderGraphHackVisitor(this::PathFinderGraphHackVisitor)
    nothing
end


function initPathFinderGraphHackVisitor(this::PathFinderGraphHackVisitor, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        initBasePathFinderGraphVisitor(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        nothing
end

function newPathFinderGraphHackVisitor(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
    this = PathFinderGraphHackVisitor()
    initPathFinderGraphHackVisitor(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
    this
end


function visit(this::PathFinderGraphHackVisitor, graph, startPathFindingNodeList, endPathFindingNodeList)
        AllBinary.fixStart(this, graph, startPathFindingNodeList)
        AllBinary.fixEnd(this, graph, endPathFindingNodeList)
        AllBinary.fixOverPassEdges(this, graph)
        nothing
end


function fixStart(this::PathFinderGraphHackVisitor, graph, startPathFindingNodeList)
        nothing
        nothing
end


function fixEnd(this::PathFinderGraphHackVisitor, graph, endPathFindingNodeList)
        nothing
        nothing
end


function fixOverPassEdges(this::PathFinderGraphHackVisitor, graph)
        nothing
        nothing
end


function fixPath(this::PathFinderGraphHackVisitor, startPathFindingNodeList, endPathFindingNodeList, pathList)
        nothing
        nothing
end


function removeOverPassEdges(this::PathFinderGraphHackVisitor, pathList)
        nothing
        nothing
end


function isValid(this::PathFinderGraphHackVisitor, graphPath)
        return false
end

