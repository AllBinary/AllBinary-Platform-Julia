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

# extends BasePathFindingInfoFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PathFindingInfoFactory <: JObject
    MAX_DIRECTIONS::Int32
    pathFindingInfo::Any
    basicGeographicMapGraph::Any
    basicGeographicMapPathFinder::Any
    pathFinderGraphVisitorFactoryInterface::Any
    PathFindingInfoFactory() = new()
end

const PathFindingInfoFactory_instanceValue = Ref{Any}(nothing)
const PathFindingInfoFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{PathFindingInfoFactory})
    if !PathFindingInfoFactory_instanceSet[]
        PathFindingInfoFactory_instanceSet[] = true
        PathFindingInfoFactory_instanceValue[] = nothing
    end
    PathFindingInfoFactory_instanceValue[]
end
function staticSet_instance(::Type{PathFindingInfoFactory}, value)
    PathFindingInfoFactory_instanceSet[] = true
    PathFindingInfoFactory_instanceValue[] = value
end

function initFieldsPathFindingInfoFactory(this::PathFindingInfoFactory)
    this.MAX_DIRECTIONS = Int32(0)
    this.pathFindingInfo = nothing
    this.basicGeographicMapGraph = nothing
    this.basicGeographicMapPathFinder = nothing
    this.pathFinderGraphVisitorFactoryInterface = nothing
    this.MAX_DIRECTIONS = Int32(4)
    
    
    
    
    nothing
end


function getInstance(::Type{PathFindingInfoFactory})
        return staticGet_instance(PathFindingInfoFactory)
end


function initMax(::Type{PathFindingInfoFactory}, max)
        staticSet_instance(PathFindingInfoFactory, newPathFindingInfoFactory(newSimplePathFinderGraphVisitorFactory(Int32(1), Int32(1), staticGet_MAX_VALUE(Integer)), max))
        nothing
end


function initPathFindingInfoFactory(this::PathFindingInfoFactory, pathFinderGraphVisitorFactoryInterface, max)
        initBasePathFindingInfoFactory(this)
        initFieldsPathFindingInfoFactory(this)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.put(PreLogUtil, "Using Dynamic Path Finding", this, commonStrings.GET_INSTANCE)
        this.basicGeographicMapPathFinder = newBasicGeographicMapPathFinder(max)
        this.pathFindingInfo = newPathFindingInfo(newPathFindingNodeCostInfoFactory(max), newBasicArrayListS(Int32(1)), newBasicArrayListS(Int32(1)))
        this.basicGeographicMapGraph = newBasicGeographicMapGraph((AllBinary.getPathFindingNodeCostInfoFactoryInterface(this.pathFindingInfo)))
        this.pathFinderGraphVisitorFactoryInterface = pathFinderGraphVisitorFactoryInterface
        nothing
end

function newPathFindingInfoFactory(pathFinderGraphVisitorFactoryInterface, max)
    this = PathFindingInfoFactory()
    initPathFindingInfoFactory(this, pathFinderGraphVisitorFactoryInterface, max)
    this
end


function getInstancePathFindingInfo(this::PathFindingInfoFactory, geographicMapInterface, mapArray)
        local pathFindingInfo = newPathFindingInfo(AllBinary.getPathFindingNodeCostInfoFactoryInterface(this.pathFindingInfo), newBasicArrayListS(Int32(1)), newBasicArrayListS(Int32(1)))
        AllBinary.init(AllBinary.getInstance(RaceTrackRoadsGeographicMapCellHistoryFactory))
        AllBinary.init(this, geographicMapInterface, pathFindingInfo, mapArray)
        AllBinary.init(this.basicGeographicMapPathFinder, geographicMapInterface, this.basicGeographicMapGraph, AllBinary.getInstance(this.pathFinderGraphVisitorFactoryInterface, geographicMapInterface))
        AllBinary.setPathFinder(pathFindingInfo, this.basicGeographicMapPathFinder)
        return pathFindingInfo
end


function init(this::PathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray)
        AllBinary.init(this, geographicMapInterface, pathFindingInfo, mapArray)
        AllBinary.buildPathFindingNodes(this, geographicMapInterface, pathFindingInfo, mapArray)
        nothing
end


function buildPathFindingNodesForCellPosition(this::PathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray, cellPosition)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        local cellTypeId::Int32 = mapArray[AllBinary.getRow(cellPosition) + 1][AllBinary.getColumn(cellPosition) + 1]
        local geographicMapCellType = AllBinary.get(AllBinary.getInstance(GeographicMapCellTypeFactory), AllBinary.getCellTypeFromMapCellTypeInt(geographicMapInterface, cellTypeId))
        local raceTrackGeographicMapCellType = (geographicMapCellType)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local pathFindingNodeCostInfoFactoryInterface = AllBinary.getPathFindingNodeCostInfoFactoryInterface(pathFindingInfo)
        local basicGeographicMapUtil = AllBinary.getInstance(BasicGeographicMapUtil)
        local row::Int32 = Int32(0)
        local column::Int32 = Int32(0)
        local goingToGeographicMapCellPosition = nothing
        local costFromStart::Int32 = Int32(0)
        local costToEnd::Int32 = Int32(0)
        let
            local index::Int32 = Int32(0)
            while index < this.MAX_DIRECTIONS
            try
            row = AllBinary.getBorderingRow(basicGeographicMapUtil, index, cellPosition)
            column = AllBinary.getBorderingColumn(basicGeographicMapUtil, index, cellPosition)
            if row < AllBinary.getRows(allBinaryTiledLayer) && column < AllBinary.getColumns(allBinaryTiledLayer) && row >= Int32(0) && column >= Int32(0)
                goingToGeographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, column, row)
                costFromStart = AllBinary.getTravelCost(raceTrackGeographicMapCellType)
                costToEnd = costFromStart
                AllBinary.create(pathFindingNodeCostInfoFactoryInterface, geographicMapInterface, goingToGeographicMapCellPosition, cellPosition, costFromStart, costToEnd)
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end


function buildPathFindingNodes(this::PathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local totalColumns::Int32 = AllBinary.getColumns(allBinaryTiledLayer)
        local totalRows::Int32 = AllBinary.getRows(allBinaryTiledLayer)
        let
            local column::Int32 = Int32(0)
            while column < totalColumns
            try
            let
                local row::Int32 = Int32(0)
                while row < totalRows
                try
                AllBinary.buildPathFindingNodesForCellPosition(this, geographicMapInterface, pathFindingInfo, mapArray, AllBinary.getAt(geographicMapCellPositionFactory, column, row))
                finally
                    row += Int32(1)
                end
                end
            end
            finally
                column += Int32(1)
            end
            end
        end
        nothing
end

