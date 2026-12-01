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

# extends PathFinderGraphVisitorBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasePathFinderGraphVisitor <: JObject
    geographicMapInterface::Any
    edgeMinimum::Int32
    minPathWeight::Int32
    maxPathWeight::Int32
    BasePathFinderGraphVisitor() = new()
end


function initFieldsBasePathFinderGraphVisitor(this::BasePathFinderGraphVisitor)
    this.geographicMapInterface = nothing
    this.edgeMinimum = Int32(0)
    this.minPathWeight = Int32(0)
    this.maxPathWeight = Int32(0)
    
    
    
    
    nothing
end


function initBasePathFinderGraphVisitor(this::BasePathFinderGraphVisitor, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        initPathFinderGraphVisitorBase(this)
        initFieldsBasePathFinderGraphVisitor(this)
        this.geographicMapInterface = geographicMapInterface
        this.edgeMinimum = edgeMinimum
        this.minPathWeight = minPathWeight
        this.maxPathWeight = maxPathWeight
        nothing
end

function newBasePathFinderGraphVisitor(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
    this = BasePathFinderGraphVisitor()
    initBasePathFinderGraphVisitor(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
    this
end


function visit(this::BasePathFinderGraphVisitor, graph, startPathFindingNodeList, endPathFindingNodeList)
        nothing
        nothing
end


function fixPath(this::BasePathFinderGraphVisitor, startPathFindingNodeList, endPathFindingNodeList, pathList)
        let
            local index::Int32 = AllBinary.size(startPathFindingNodeList) - Int32(1)
            while index >= Int32(0)
            try
            local startPathFindingNode = (AllBinary.get(startPathFindingNodeList, index))
            AllBinary.remove(pathList, startPathFindingNode.geographicMapCellPosition)
            AllBinary.addAt(pathList, Int32(0), startPathFindingNode.geographicMapCellPosition)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function isValid(this::BasePathFinderGraphVisitor, graphPath)
        if AllBinary.size(AllBinary.getEdgeList(graphPath)) > this.edgeMinimum && AllBinary.getWeight(graphPath) < this.maxPathWeight && AllBinary.getWeight(graphPath) > this.minPathWeight
            return true
        else
            return false
        end
end


function getInvalidReason(this::BasePathFinderGraphVisitor, graphPath)
        local stringBuffer = newStringMaker()
        if AllBinary.size(AllBinary.getEdgeList(graphPath)) < this.edgeMinimum
            AllBinary.append(stringBuffer, jstr("Ignoring Small: ") * jstr(AllBinary.size(AllBinary.getEdgeList(graphPath))))
        end
        if AllBinary.getWeight(graphPath) <= this.minPathWeight
            AllBinary.append(stringBuffer, jstr(" Low Weighted Path: ") * jstr(AllBinary.getWeight(graphPath)))
        end
        if AllBinary.getWeight(graphPath) >= this.maxPathWeight
            AllBinary.append(stringBuffer, jstr(" To High Weighted Path: ") * jstr(AllBinary.getWeight(graphPath)))
        end
        return AllBinary.toString(stringBuffer)
end

