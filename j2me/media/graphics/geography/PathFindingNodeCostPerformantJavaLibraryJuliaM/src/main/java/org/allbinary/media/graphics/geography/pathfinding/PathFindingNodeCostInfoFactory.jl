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

# extends PathFindingNodeCostInfoFactoryBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PathFindingNodeCostInfoFactory <: JObject
    PathFindingNodeCostInfoFactory() = new()
end


function initFieldsPathFindingNodeCostInfoFactory(this::PathFindingNodeCostInfoFactory)
    nothing
end


function initPathFindingNodeCostInfoFactory(this::PathFindingNodeCostInfoFactory, max)
        initPathFindingNodeCostInfoFactoryBase(this)
        initFieldsPathFindingNodeCostInfoFactory(this)
        nothing
        nothing
end

function newPathFindingNodeCostInfoFactory(max)
    this = PathFindingNodeCostInfoFactory()
    initPathFindingNodeCostInfoFactory(this, max)
    this
end


function create(this::PathFindingNodeCostInfoFactory, geographicMapInterface, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd)
        nothing
        nothing
end


function getTotalCost(this::PathFindingNodeCostInfoFactory, geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition)
        local geographicMapCellType = AllBinary.getCellTypeAt(geographicMapInterface, comingFromGeographicMapCellPosition)
        local geographicMapCellType2 = AllBinary.getCellTypeAt(geographicMapInterface, geographicMapCellPosition)
        local raceTrackGeographicMapCellType = (geographicMapCellType)
        local raceTrackGeographicMapCellType2 = (geographicMapCellType2)
        return ((AllBinary.getTravelCost(raceTrackGeographicMapCellType)) % Int64) + AllBinary.getTravelCost(raceTrackGeographicMapCellType2)
end

