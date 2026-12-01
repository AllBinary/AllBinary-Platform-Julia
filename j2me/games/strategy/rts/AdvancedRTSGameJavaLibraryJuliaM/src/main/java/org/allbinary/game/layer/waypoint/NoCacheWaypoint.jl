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
# package org.allbinary.game.layer.waypoint

# extends WaypointBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NoCacheWaypoint <: JObject
    ownerLayer::Any
    NoCacheWaypoint() = new()
end


function initFieldsNoCacheWaypoint(this::NoCacheWaypoint)
    this.ownerLayer = nothing
    
    nothing
end


function initNoCacheWaypoint(this::NoCacheWaypoint, ownerLayer, sound)
        initWaypointBase(this, sound)
        initFieldsNoCacheWaypoint(this)
        this.ownerLayer = ownerLayer
        nothing
end

function newNoCacheWaypoint(ownerLayer, sound)
    this = NoCacheWaypoint()
    initNoCacheWaypoint(this, ownerLayer, sound)
    this
end


function setAllBinaryGameLayerManager(this::NoCacheWaypoint, allBinaryGameLayerManager)
        AllBinary.setAllBinaryGameLayerManager(this, allBinaryGameLayerManager)
        nothing
end


function releaseCachedPaths(this::NoCacheWaypoint)
        nothing
        nothing
end


function getPathsListFromCacheOnly(this::NoCacheWaypoint, geographicMapCellPosition)
        return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
end


function getPathsListRunnable(this::NoCacheWaypoint, geographicMapCellPosition)
        return AllBinary.createPaths(this, geographicMapCellPosition)
end


function getEndGeographicMapCellPosition(this::NoCacheWaypoint, startGeographicMapCellPosition)
        local endList = AllBinary.getEndGeographicMapCellPositionList(this.ownerLayer)
        local endGeographicMapCellPosition = (AllBinary.getRandom(AllBinary.getInstance(BasicArrayListUtil), endList))
        if startGeographicMapCellPosition === endGeographicMapCellPosition
            let
                local index::Int32 = AllBinary.size(endList) - Int32(1)
                while index >= Int32(0)
                try
                endGeographicMapCellPosition = (AllBinary.get(endList, index))
                if startGeographicMapCellPosition !== endGeographicMapCellPosition
                    break
                end
                finally
                    index -= Int32(1)
                end
                end
            end
        end
        return endGeographicMapCellPosition
end


function createPaths(this::NoCacheWaypoint, startGeographicMapCellPosition)
        local endGeographicMapCellPosition = AllBinary.getEndGeographicMapCellPosition(this, startGeographicMapCellPosition)
        if endGeographicMapCellPosition === nothing
            return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
        end
        if startGeographicMapCellPosition === endGeographicMapCellPosition
            if AllBinary.shouldHandleStartSameAsEnd(this.ownerLayer)
                return AllBinary.getImmutableInstance(AllBinary.getInstance(BasicArrayListUtil))
            else
                throw(jNewException("Exception", jstr("Start should not be End: ") * jstr(endGeographicMapCellPosition)))
            end
        end
        local geographicMapCompositeInterface = (this.allBinaryGameLayerManagerP)
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        local raceTrackGeographicMap = (geographicMapInterface)
        local raceTrackGeographicMapCellTypeFactory = AllBinary.getGeographicMapCellTypeFactory(raceTrackGeographicMap)
        local customMapGenerator = (AllBinary.getCustomMapGenerator(raceTrackGeographicMap))
        AllBinary.copyMapIntoCustomMap(customMapGenerator)
        local customMapArray = AllBinary.getCustomMapArray(customMapGenerator)
        customMapArray[AllBinary.getRow(startGeographicMapCellPosition) + 1][AllBinary.getColumn(startGeographicMapCellPosition) + 1] = AllBinary.getStartType(raceTrackGeographicMapCellTypeFactory)
        customMapArray[AllBinary.getRow(endGeographicMapCellPosition) + 1][AllBinary.getColumn(endGeographicMapCellPosition) + 1] = AllBinary.getEndType(raceTrackGeographicMapCellTypeFactory)
        local pathFindingInfo = AllBinary.getInstancePathFindingInfo(AllBinary.getInstance(PathFindingInfoFactory), raceTrackGeographicMap, customMapArray)
        local list = AllBinary.getInstanceNoCache(AllBinary.getInstance(PathGenerator), geographicMapInterface, pathFindingInfo, Int32(2))
        if AllBinary.size(list) < Int32(1)
            throw(jNewException("Exception", "Path may have been cleared by clearing caching"))
        end
        return list
end


function onEvent(this::NoCacheWaypoint, eventObject)
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onBuildingEvent(this::NoCacheWaypoint, event)
        nothing
        nothing
end


function reset(this::NoCacheWaypoint)
        AllBinary.clear(AllBinary.getConnectedWaypointList(this))
        nothing
end


function visit(this::NoCacheWaypoint, unitLayer)
        if AllBinary.getGroupInterface(unitLayer)[Int32(0) + 1] != AllBinary.getGroupInterface(this.ownerLayer)[Int32(0) + 1]
            return
        end
        local size::Int32 = AllBinary.size(AllBinary.getConnectedWaypointList(this))
        if size > Int32(0)
            local unitWaypointBehavior = (AllBinary.getWaypointBehavior(unitLayer))
            while AllBinary.size(AllBinary.getConnectedWaypointList(this)) > Int32(0)
                local rtsLayer = (AllBinary.get(AllBinary.getConnectedWaypointList(this), Int32(0)))
                if AllBinary.isDestroyed(rtsLayer)
                    AllBinary.remove(AllBinary.getConnectedWaypointList(this), rtsLayer)
                else
                    AllBinary.handleCost(unitLayer, this.ownerLayer)
                    AllBinary.insertWaypoint(unitWaypointBehavior, Int32(0), rtsLayer)
                    break
                end
            end
        end
        nothing
end

