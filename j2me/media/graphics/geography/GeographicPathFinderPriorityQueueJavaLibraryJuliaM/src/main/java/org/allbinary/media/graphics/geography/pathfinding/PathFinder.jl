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

# extends GeographicPathFinderBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PathFinder <: JObject
    logUtil::Any
    basicArrayListUtil::Any
    mathUtil::Any
    openPriorityQueue::Any
    closedSet::Any
    geographicMapInterface::Any
    costArray::Any
    PathFinder() = new()
end


function initFieldsPathFinder(this::PathFinder)
    this.logUtil = nothing
    this.basicArrayListUtil = nothing
    this.mathUtil = nothing
    this.openPriorityQueue = nothing
    this.closedSet = nothing
    this.geographicMapInterface = nothing
    this.costArray = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.basicArrayListUtil = AllBinary.getInstance(BasicArrayListUtil)
    this.mathUtil = AllBinary.getInstance(MathUtil)
    this.openPriorityQueue = newABPriorityQueue()
    this.closedSet = newABHashSet()
    this.geographicMapInterface = AllBinary.getInstance(NullUtil).NULL_OBJECT
    this.costArray = staticGet_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY(PathFindingNodeCost)
    nothing
end

function initPathFinder(this::PathFinder)
    initGeographicPathFinderBase(this)
    initFieldsPathFinder(this)
end

function newPathFinder()
    this = PathFinder()
    initPathFinder(this)
    this
end


function init(this::PathFinder, geographicMapInterface)
        this.geographicMapInterface = geographicMapInterface
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        this.costArray = jNewArrayOf(Vector{Any}, AllBinary.getColumns(tiledLayer), () -> jNewArray(Any, AllBinary.getRows(tiledLayer), nothing))
        local basicGeographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        local node = nothing
        local sizeX::Int32 = jArrayLength(this.costArray)
        local sizeY::Int32 = jArrayLength(this.costArray[Int32(0) + 1])
        let
            local column::Int32 = Int32(0)
            while column < sizeX
            try
            let
                local row::Int32 = Int32(0)
                while row < sizeY
                try
                local geographicMapCellType = AllBinary.getCellTypeAt(geographicMapInterface, AllBinary.getAt(basicGeographicMapCellPositionFactory, column, row))
                local raceTrackGeographicMapCellType = (geographicMapCellType)
                node = newPathFindingNodeCost(AllBinary.getInstance(NullUtil).NULL_OBJECT, AllBinary.getAt(basicGeographicMapCellPositionFactory, column, row), newPathFindingNodeCostInfo(((AllBinary.getTravelCost(raceTrackGeographicMapCellType)) % Int64), ((-Int32(1)) % Int64)))
                this.costArray[column + 1][row + 1] = node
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


function searchTotalPath(this::PathFinder, startPathFindingNodeList, endPathFindingNodeList, totalPaths)
        try
            return AllBinary.search(this, (AllBinary.get(startPathFindingNodeList, Int32(0))), (AllBinary.get(endPathFindingNodeList, Int32(0))))
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, "search", e)
            return AllBinary.getImmutableInstance(this.basicArrayListUtil)
        end
end


function searchTotalPathN(this::PathFinder, startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState)
        if multipassState.step == Int32(0)
            multipassState.step += 1
        elseif multipassState.step == Int32(1)
            AllBinary.searchStart(this, (AllBinary.get(startPathFindingNodeList, Int32(0))), (AllBinary.get(endPathFindingNodeList, Int32(0))), multipassState)
        elseif multipassState.step == Int32(2)
            return AllBinary.searchN(this, (AllBinary.get(startPathFindingNodeList, Int32(0))), (AllBinary.get(endPathFindingNodeList, Int32(0))), multipassState)
        end
        return AllBinary.getImmutableInstance(this.basicArrayListUtil)
end


function search(this::PathFinder, startPathFindingNode, endPathFindingNode)
        local list = AllBinary.findPath(this, startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition)
        local pathList = newBasicArrayListD()
        AllBinary.add(pathList, list)
        return pathList
end


function searchStart(this::PathFinder, startPathFindingNode, endPathFindingNode, multipassState)
        AllBinary.findPathStart(this, startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)
        nothing
end


function searchN(this::PathFinder, startPathFindingNode, endPathFindingNode, multipassState)
        local list = AllBinary.findPathEnd(this, startPathFindingNode.geographicMapCellPosition, endPathFindingNode.geographicMapCellPosition, multipassState)
        if list === nothing
            return AllBinary.getImmutableInstance(this.basicArrayListUtil)
        end
        local pathList = newBasicArrayListD()
        AllBinary.add(pathList, list)
        multipassState.iteration = Int32(0)
        multipassState.step = Int32(0)
        return pathList
end


function findPath(this::PathFinder, start, target)
        AllBinary.clear(this.openPriorityQueue)
        AllBinary.clear(this.closedSet)
        local discoveryCalculation::Int64 = Int64(0)
        local node = nothing
        local targetColumn::Int32 = AllBinary.getColumn(target)
        local targetRow::Int32 = AllBinary.getRow(target)
        local sizeX::Int32 = jArrayLength(this.costArray)
        local sizeY::Int32 = jArrayLength(this.costArray[Int32(0) + 1])
        let
            local column::Int32 = Int32(0)
            while column < sizeX
            try
            let
                local row::Int32 = Int32(0)
                while row < sizeY
                try
                discoveryCalculation = ((AllBinary.abs(this.mathUtil, column - targetColumn)) % Int64) + AllBinary.abs(this.mathUtil, row - targetRow)
                node = this.costArray[column + 1][row + 1]
                node.pathFindingNodeCostInfoP.totalCostP = Int32(0)
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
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
        local startNode = this.costArray[AllBinary.getColumn(start) + 1][AllBinary.getRow(start) + 1]
        AllBinary.add(this.openPriorityQueue, startNode)
        local geographicMapInterface = (this.geographicMapInterface)
        local basicGeographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local targetNode = this.costArray[AllBinary.getColumn(target) + 1][AllBinary.getRow(target) + 1]
        local current = nothing
        while true
            current = AllBinary.poll(this.openPriorityQueue)
            AllBinary.add(this.closedSet, current)
            if AllBinary.equals(current, targetNode)
                return AllBinary.extractPath(this, start, current)
            end
            local neighbor = nothing
            local neighborInfo = nothing
            local calculatedCost::Int64 = Int64(0)
            let
                column = AllBinary.getColumn(current.geographicMapCellPosition) - Int32(1)
                while column < AllBinary.getColumn(current.geographicMapCellPosition) + Int32(2)
                try
                let
                    row = AllBinary.getRow(current.geographicMapCellPosition) - Int32(1)
                    while row < AllBinary.getRow(current.geographicMapCellPosition) + Int32(2)
                    try
                    if column > Int32(0) && row > Int32(0) && column < AllBinary.getColumns(allBinaryTiledLayer) && row < AllBinary.getRows(allBinaryTiledLayer) && AllBinary.isOnMap(geographicMapInterface, AllBinary.getAt(basicGeographicMapCellPositionFactory, column, row))
                        neighbor = this.costArray[column + 1][row + 1]
                        if AllBinary.contains(this.closedSet, neighbor)
                            continue
                        end
                        neighborInfo = neighbor.pathFindingNodeCostInfoP
                        calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP
                        if calculatedCost < neighborInfo.totalCostP || !AllBinary.contains(this.openPriorityQueue, neighbor)
                            neighborInfo.totalCostP = calculatedCost
                            neighbor.parent = current
                            if !AllBinary.contains(this.openPriorityQueue, neighbor)
                                if AllBinary.isOfFourDirections(geographicMapInterface, current.geographicMapCellPosition, neighbor.geographicMapCellPosition)
                                    AllBinary.add(this.openPriorityQueue, neighbor)
                                end
                            end
                        end
                    end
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
            !AllBinary.isEmpty(this.openPriorityQueue) || break
        end
        throw(jNewException("RuntimeException", ""))
end


function findPathStart(this::PathFinder, start, target, multipassState)
        AllBinary.clear(this.openPriorityQueue)
        AllBinary.clear(this.closedSet)
        local discoveryCalculation::Int64 = Int64(0)
        local node = nothing
        local targetColumn::Int32 = AllBinary.getColumn(target)
        local targetRow::Int32 = AllBinary.getRow(target)
        local sizeX::Int32 = jArrayLength(this.costArray)
        local sizeY::Int32 = jArrayLength(this.costArray[Int32(0) + 1])
        let
            local column::Int32 = Int32(0)
            while column < sizeX
            try
            let
                local row::Int32 = Int32(0)
                while row < sizeY
                try
                discoveryCalculation = ((AllBinary.abs(this.mathUtil, column - targetColumn)) % Int64) + AllBinary.abs(this.mathUtil, row - targetRow)
                node = this.costArray[column + 1][row + 1]
                node.pathFindingNodeCostInfoP.totalCostP = Int32(0)
                node.pathFindingNodeCostInfoP.costToEndP = discoveryCalculation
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
        local startNode = this.costArray[AllBinary.getColumn(start) + 1][AllBinary.getRow(start) + 1]
        AllBinary.add(this.openPriorityQueue, startNode)
        multipassState.step += 1
        nothing
end


function findPathEnd(this::PathFinder, start, target, multipassState)
        local geographicMapInterface = (this.geographicMapInterface)
        local basicGeographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local targetNode = this.costArray[AllBinary.getColumn(target) + 1][AllBinary.getRow(target) + 1]
        local current = nothing
        local total::Int32 = Int32(0)
        while true
            current = AllBinary.poll(this.openPriorityQueue)
            AllBinary.add(this.closedSet, current)
            if AllBinary.equals(current, targetNode)
                return AllBinary.extractPath(this, start, current)
            end
            local neighbor = nothing
            local neighborInfo = nothing
            local calculatedCost::Int64 = Int64(0)
            let
                local column::Int32 = AllBinary.getColumn(current.geographicMapCellPosition) - Int32(1)
                while column < AllBinary.getColumn(current.geographicMapCellPosition) + Int32(2)
                try
                let
                    local row::Int32 = AllBinary.getRow(current.geographicMapCellPosition) - Int32(1)
                    while row < AllBinary.getRow(current.geographicMapCellPosition) + Int32(2)
                    try
                    if column > Int32(0) && row > Int32(0) && column < AllBinary.getColumns(allBinaryTiledLayer) && row < AllBinary.getRows(allBinaryTiledLayer) && AllBinary.isOnMap(geographicMapInterface, AllBinary.getAt(basicGeographicMapCellPositionFactory, column, row))
                        neighbor = this.costArray[column + 1][row + 1]
                        if AllBinary.contains(this.closedSet, neighbor)
                            continue
                        end
                        neighborInfo = neighbor.pathFindingNodeCostInfoP
                        calculatedCost = neighborInfo.costToEndP + neighborInfo.costFromStartP + current.pathFindingNodeCostInfoP.totalCostP
                        if calculatedCost < neighborInfo.totalCostP || !AllBinary.contains(this.openPriorityQueue, neighbor)
                            neighborInfo.totalCostP = calculatedCost
                            neighbor.parent = current
                            if !AllBinary.contains(this.openPriorityQueue, neighbor)
                                if AllBinary.isOfFourDirections(geographicMapInterface, current.geographicMapCellPosition, neighbor.geographicMapCellPosition)
                                    AllBinary.add(this.openPriorityQueue, neighbor)
                                end
                            end
                        end
                    end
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
            total += Int32(1)
            if total > Int32(10)
                return AllBinary.getImmutableInstance(this.basicArrayListUtil)
            end
            !AllBinary.isEmpty(this.openPriorityQueue) || break
        end
        throw(jNewException("RuntimeException", ""))
end


function extractPath(this::PathFinder, start, current)
        local path = newBasicArrayListD()
        while current.parent != AllBinary.getInstance(NullUtil).NULL_OBJECT
            AllBinary.add(path, current.geographicMapCellPosition)
            current = (current.parent)
        end
        AllBinary.add(path, start)
        AllBinary.reverse(this.basicArrayListUtil, path)
        return path
end

