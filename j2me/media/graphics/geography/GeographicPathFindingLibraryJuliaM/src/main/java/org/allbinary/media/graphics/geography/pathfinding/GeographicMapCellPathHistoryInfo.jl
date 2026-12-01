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

mutable struct GeographicMapCellPathHistoryInfo <: JObject
    previousGeographicMapCellPosition::Any
    previousOnPathGeographicMapCellPosition::Any
    nextUnvisitedOnPathGeographicMapCellPosition::Any
    nextOnPathGeographicMapCellPosition::Any
    nextChosenOnPathGeographicMapCellPosition::Any
    GeographicMapCellPathHistoryInfo() = new()
end


function initFieldsGeographicMapCellPathHistoryInfo(this::GeographicMapCellPathHistoryInfo)
    this.previousGeographicMapCellPosition = nothing
    this.previousOnPathGeographicMapCellPosition = nothing
    this.nextUnvisitedOnPathGeographicMapCellPosition = nothing
    this.nextOnPathGeographicMapCellPosition = nothing
    this.nextChosenOnPathGeographicMapCellPosition = nothing
    this.previousGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.previousOnPathGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.nextUnvisitedOnPathGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.nextOnPathGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    this.nextChosenOnPathGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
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
        return this.previousGeographicMapCellPosition
end


function setPreviousGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo, previousGeographicMapCellPosition)
        this.previousGeographicMapCellPosition = previousGeographicMapCellPosition
        nothing
end


function getPreviousOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo)
        return this.previousOnPathGeographicMapCellPosition
end


function setPreviousOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo, previousOnPathGeographicMapCellPosition)
        this.previousOnPathGeographicMapCellPosition = previousOnPathGeographicMapCellPosition
        nothing
end


function getNextUnvisitedOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo)
        return this.nextUnvisitedOnPathGeographicMapCellPosition
end


function setNextUnvisitedOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo, nextUnvisitedOnPathGeographicMapCellPosition)
        this.nextUnvisitedOnPathGeographicMapCellPosition = nextUnvisitedOnPathGeographicMapCellPosition
        nothing
end


function getNextOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo)
        return this.nextOnPathGeographicMapCellPosition
end


function setNextOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo, nextOnPathGeographicMapCellPosition)
        this.nextOnPathGeographicMapCellPosition = nextOnPathGeographicMapCellPosition
        nothing
end


function getNextChosenOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo)
        return this.nextChosenOnPathGeographicMapCellPosition
end


function setNextChosenOnPathGeographicMapCellPosition(this::GeographicMapCellPathHistoryInfo, nextChosenOnPathGeographicMapCellPosition)
        this.nextChosenOnPathGeographicMapCellPosition = nextChosenOnPathGeographicMapCellPosition
        nothing
end

