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
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory

mutable struct GeographicMapCellPathHistoryInfo <: JObject
    previousGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo::Any
    previousOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo::Any
    nextUnvisitedOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo::Any
    nextOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo::Any
    nextChosenOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo::Any
    GeographicMapCellPathHistoryInfo() = new(nothing, nothing, nothing, nothing, nothing)
end


function initFieldsGeographicMapCellPathHistoryInfo(this::GeographicMapCellPathHistoryInfo)
    this.previousGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.previousOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.nextUnvisitedOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.nextOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.nextChosenOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    nothing
end

function initGeographicMapCellPathHistoryInfo(this::GeographicMapCellPathHistoryInfo)
    initFieldsGeographicMapCellPathHistoryInfo(this)
end

function newGeographicMapCellPathHistoryInfo()
    this = GeographicMapCellPathHistoryInfo()
    initGeographicMapCellPathHistoryInfo(this)
    this
end


function getPreviousGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo)
        return this.previousGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo
end


function setPreviousGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo, previousGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        this.previousGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = previousGeographicMapCellPosition
        nothing
end


function getPreviousOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo)
        return this.previousOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo
end


function setPreviousOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo, previousOnPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        this.previousOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = previousOnPathGeographicMapCellPosition
        nothing
end


function getNextUnvisitedOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo)
        return this.nextUnvisitedOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo
end


function setNextUnvisitedOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo, nextUnvisitedOnPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        this.nextUnvisitedOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = nextUnvisitedOnPathGeographicMapCellPosition
        nothing
end


function getNextOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo)
        return this.nextOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo
end


function setNextOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo, nextOnPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        this.nextOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = nextOnPathGeographicMapCellPosition
        nothing
end


function getNextChosenOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo)
        return this.nextChosenOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo
end


function setNextChosenOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo, nextChosenOnPathGeographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        this.nextChosenOnPathGeographicMapCellPosition_pGeographicMapCellPathHistoryInfo = nextChosenOnPathGeographicMapCellPosition
        nothing
end

