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
# package org.allbinary.media.graphics.geography.map.racetrack
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
# java-import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode

mutable struct RaceTrackStartPointUtil <: JObject
    RaceTrackStartPointUtil() = new()
end


function initFieldsRaceTrackStartPointUtil(this::RaceTrackStartPointUtil)
    nothing
end

function initRaceTrackStartPointUtil(this::RaceTrackStartPointUtil)
    initFieldsRaceTrackStartPointUtil(this)
end

function newRaceTrackStartPointUtil()
    this = RaceTrackStartPointUtil()
    initRaceTrackStartPointUtil(this)
    this
end


function get(::Type{RaceTrackStartPointUtil}, geographicMapInterface::jOverloadType(:BasicGeographicMap), pathFindingInfo::jOverloadType(:PathFindingInfo), index)
        local list = AllBinary.getStartPathFindingNodeList(pathFindingInfo)
        local startPathFindingNode = (AllBinary.get(list, index))
        local geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition
        local point = AllBinary.getPoint(geographicMapCellPosition)
        return AllBinary.createXY(AllBinary.getInstance(PointFactory), AllBinary.getX(point), jAdd(AllBinary.getY(point), AllBinary.getHalfCellHeight(AllBinary.getAllBinaryTiledLayer(geographicMapInterface))))
end

