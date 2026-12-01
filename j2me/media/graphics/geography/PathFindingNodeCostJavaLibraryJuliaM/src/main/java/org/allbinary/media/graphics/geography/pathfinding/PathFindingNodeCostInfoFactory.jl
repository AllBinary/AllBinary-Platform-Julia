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
    pathFindingNodeCostInfoAdjacencyList::Any
    PathFindingNodeCostInfoFactory() = new()
end


function initFieldsPathFindingNodeCostInfoFactory(this::PathFindingNodeCostInfoFactory)
    this.pathFindingNodeCostInfoAdjacencyList = nothing
    
    nothing
end


function initPathFindingNodeCostInfoFactory(this::PathFindingNodeCostInfoFactory, max)
        initPathFindingNodeCostInfoFactoryBase(this)
        initFieldsPathFindingNodeCostInfoFactory(this)
        this.pathFindingNodeCostInfoAdjacencyList = jNewArrayOf(Vector{Any}, max, () -> jNewArray(Any, max, nothing))
        nothing
end

function newPathFindingNodeCostInfoFactory(max)
    this = PathFindingNodeCostInfoFactory()
    initPathFindingNodeCostInfoFactory(this, max)
    this
end


function create(this::PathFindingNodeCostInfoFactory, geographicMapInterface, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd)
        AllBinary.getInstance(this, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd)
        nothing
end


function getInstance(this::PathFindingNodeCostInfoFactory, goingToGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd)
        local pathFindingNodeCostInfo = AllBinary.getInstance(this, goingToGeographicMapCellPosition, geographicMapCellPosition)
        if pathFindingNodeCostInfo === nothing
            pathFindingNodeCostInfo = newPathFindingNodeCostInfo(costFromStart, costToEnd)
            AllBinary.setCalculatedTotalCost(pathFindingNodeCostInfo)
            this.pathFindingNodeCostInfoAdjacencyList[AllBinary.getId(geographicMapCellPosition) + 1][AllBinary.getId(goingToGeographicMapCellPosition) + 1] = pathFindingNodeCostInfo
        else
            AllBinary.setCostFromStart(pathFindingNodeCostInfo, costFromStart)
            AllBinary.setCostToEnd(pathFindingNodeCostInfo, costToEnd)
            AllBinary.setCalculatedTotalCost(pathFindingNodeCostInfo)
        end
        return pathFindingNodeCostInfo
end


function getInstance(this::PathFindingNodeCostInfoFactory, goingToFromGeographicMapCellPosition, geographicMapCellPosition)
        return this.pathFindingNodeCostInfoAdjacencyList[AllBinary.getId(geographicMapCellPosition) + 1][AllBinary.getId(goingToFromGeographicMapCellPosition) + 1]
end


function getTotalCost(this::PathFindingNodeCostInfoFactory, geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition)
        return AllBinary.getInstance(this, comingFromGeographicMapCellPosition, geographicMapCellPosition).totalCostP
end

