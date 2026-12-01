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

# extends BasePathFinderGraphVisitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PathFinderGraphHackVisitor <: JObject
    logUtil::Any
    PathFinderGraphHackVisitor() = new()
end


function initFieldsPathFinderGraphHackVisitor(this::PathFinderGraphHackVisitor)
    this.logUtil = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end


function initPathFinderGraphHackVisitor(this::PathFinderGraphHackVisitor, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        initBasePathFinderGraphVisitor(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        initFieldsPathFinderGraphHackVisitor(this)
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
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(this.geographicMapInterface)
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)
        let
            local index::Int32 = AllBinary.size(startPathFindingNodeList) - Int32(1)
            while index >= Int32(0)
            try
            local startPathFindingNode = (AllBinary.get(startPathFindingNodeList, index))
            local geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition
            local column::Int32 = AllBinary.getColumn(geographicMapCellPosition)
            local row::Int32 = AllBinary.getRow(geographicMapCellPosition)
            local nextRow::Int32 = row + Int32(1)
            if AllBinary.isOnTileLayer(tiledLayer, column, nextRow)
                local geographicMapCellPositionNeighbor = AllBinary.getAt(geographicMapCellPositionFactory, column, nextRow)
                AllBinary.removeEdge(graph, geographicMapCellPosition, geographicMapCellPositionNeighbor)
            end
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function fixEnd(this::PathFinderGraphHackVisitor, graph, endPathFindingNodeList)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(this.geographicMapInterface)
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)
        let
            local index::Int32 = AllBinary.size(endPathFindingNodeList) - Int32(1)
            while index >= Int32(0)
            try
            local endPathFindingNode = (AllBinary.get(endPathFindingNodeList, index))
            local geographicMapCellPosition = endPathFindingNode.geographicMapCellPosition
            AllBinary.addVertex(graph, geographicMapCellPosition)
            local column::Int32 = AllBinary.getColumn(geographicMapCellPosition)
            local row::Int32 = AllBinary.getRow(geographicMapCellPosition)
            local nextRow::Int32 = row + Int32(1)
            if AllBinary.isOnTileLayer(tiledLayer, column, nextRow)
                local geographicMapCellPositionNeighbor = AllBinary.getAt(geographicMapCellPositionFactory, column, nextRow)
                AllBinary.addEdge(graph, geographicMapCellPosition, geographicMapCellPositionNeighbor)
            end
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function fixOverPassEdges(this::PathFinderGraphHackVisitor, graph)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(this.geographicMapInterface)
        local raceTrackGeographicMap = (this.geographicMapInterface)
        local CellPositionArray = AllBinary.getOverPassGeographicMapCellPositionArray(AllBinary.getRaceTrackData(raceTrackGeographicMap))
        let
            local index::Int32 = jArrayLength(CellPositionArray) - Int32(1)
            while index >= Int32(0)
            try
            local overPassGeographicMapCellPosition = CellPositionArray[index + 1]
            AllBinary.putF(this.logUtil, jstr(jstr(jstr("Fixing Over Pass: ") * jstr(AllBinary.getColumn(overPassGeographicMapCellPosition))) * jstr(", ")) * jstr(AllBinary.getRow(overPassGeographicMapCellPosition)), this, "fixOverPassEdges")
            local underPassGeographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, AllBinary.getColumn(overPassGeographicMapCellPosition), AllBinary.getRow(overPassGeographicMapCellPosition))
            local rightUnderPassGeographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, AllBinary.getColumn(overPassGeographicMapCellPosition) + Int32(1), AllBinary.getRow(overPassGeographicMapCellPosition))
            local leftUnderPassGeographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, AllBinary.getColumn(overPassGeographicMapCellPosition) - Int32(1), AllBinary.getRow(overPassGeographicMapCellPosition))
            AllBinary.removeEdge(graph, underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
            AllBinary.removeEdge(graph, underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)
            AllBinary.addVertex(graph, overPassGeographicMapCellPosition)
            AllBinary.addEdge(graph, overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
            AllBinary.addEdge(graph, overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function fixPath(this::PathFinderGraphHackVisitor, startPathFindingNodeList, endPathFindingNodeList, pathList)
        let
            local index::Int32 = AllBinary.size(startPathFindingNodeList) - Int32(1)
            while index >= Int32(0)
            try
            local endPathFindingNode = (AllBinary.get(endPathFindingNodeList, index))
            local startPathFindingNode = (AllBinary.get(startPathFindingNodeList, index))
            if AllBinary.isSameCellPosition(AllBinary.getInstance(BasicGeographicMapUtil), startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)
                if AllBinary.remove(pathList, endPathFindingNode.geographicMapCellPosition)
                    AllBinary.remove(pathList, startPathFindingNode.geographicMapCellPosition)
                    AllBinary.addAt(pathList, Int32(0), startPathFindingNode.geographicMapCellPosition)
                end
            end
            finally
                index -= Int32(1)
            end
            end
        end
        AllBinary.removeOverPassEdges(this, pathList)
        nothing
end


function removeOverPassEdges(this::PathFinderGraphHackVisitor, pathList)
        local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(this.geographicMapInterface)
        local raceTrackGeographicMap = (this.geographicMapInterface)
        local CellPositionArray = AllBinary.getOverPassGeographicMapCellPositionArray(AllBinary.getRaceTrackData(raceTrackGeographicMap))
        let
            local index::Int32 = jArrayLength(CellPositionArray) - Int32(1)
            while index >= Int32(0)
            try
            local overPassGeographicMapCellPosition = CellPositionArray[index + 1]
            local underPassGeographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, AllBinary.getColumn(overPassGeographicMapCellPosition), AllBinary.getRow(overPassGeographicMapCellPosition))
            local indexOf::Int32 = AllBinary.indexOf(pathList, overPassGeographicMapCellPosition)
            if indexOf != -Int32(1)
                AllBinary.set(pathList, indexOf, underPassGeographicMapCellPosition)
            end
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function isValid(this::PathFinderGraphHackVisitor, graphPath)
        if AllBinary.size(AllBinary.getEdgeList(graphPath)) > this.edgeMinimum && AllBinary.getWeight(graphPath) < this.maxPathWeight && AllBinary.getWeight(graphPath) > this.minPathWeight
            return true
        else
            return false
        end
end

