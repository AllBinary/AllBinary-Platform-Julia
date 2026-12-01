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

mutable struct RaceTrackData <: JObject
    tileSetImage::Any
    miniTileSetImage::Any
    cellWidth::Int32
    cellHeight::Int32
    miniCellWidth::Int32
    miniCellHeight::Int32
    mapArray::Any
    cellTypeIdToGeographicMapCellTypeArray::Any
    NO_OVER_PASSES_ARRAY::Any
    overPassGeographicMapCellPositionArray::Any
    id::Any
    RaceTrackData() = new()
end


function initFieldsRaceTrackData(this::RaceTrackData)
    this.tileSetImage = nothing
    this.miniTileSetImage = nothing
    this.cellWidth = Int32(0)
    this.cellHeight = Int32(0)
    this.miniCellWidth = Int32(0)
    this.miniCellHeight = Int32(0)
    this.mapArray = nothing
    this.cellTypeIdToGeographicMapCellTypeArray = nothing
    this.NO_OVER_PASSES_ARRAY = nothing
    this.overPassGeographicMapCellPositionArray = nothing
    this.id = nothing
    this.tileSetImage = staticGet_NULL_IMAGE(NullImage)
    this.miniTileSetImage = staticGet_NULL_IMAGE(NullImage)
    this.cellWidth = Int32(0)
    this.cellHeight = Int32(0)
    this.miniCellWidth = Int32(0)
    this.miniCellHeight = Int32(0)
    this.mapArray = AllBinary.getInstance(NullUtil).NULL_INT_ARRAY_ARRAY
    this.cellTypeIdToGeographicMapCellTypeArray = AllBinary.getInstance(NullUtil).NULL_INT_ARRAY
    this.NO_OVER_PASSES_ARRAY = jNewArray(Any, Int32(0), nothing)
    this.overPassGeographicMapCellPositionArray = this.NO_OVER_PASSES_ARRAY
    
    nothing
end


function initRaceTrackData(this::RaceTrackData, id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray)
        initFieldsRaceTrackData(this)
        this.id = id
        this.cellWidth = cellWidth
        this.cellHeight = cellHeight
        this.miniCellWidth = miniCellWidth
        this.miniCellHeight = miniCellHeight
        this.mapArray = mapArray
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray
        nothing
end

function newRaceTrackData(id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray)
    this = RaceTrackData()
    initRaceTrackData(this, id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray)
    this
end


function setMapArray(this::RaceTrackData, mapArray)
        this.mapArray = mapArray
        nothing
end


function getMapArray(this::RaceTrackData)
        return this.mapArray
end


function setCellTypeIdToGeographicMapCellTypeArray(this::RaceTrackData, cellTypeIdToGeographicMapCellTypeArray)
        this.cellTypeIdToGeographicMapCellTypeArray = cellTypeIdToGeographicMapCellTypeArray
        nothing
end


function getCellTypeIdToGeographicMapCellTypeArray(this::RaceTrackData)
        return this.cellTypeIdToGeographicMapCellTypeArray
end


function setCellWidth(this::RaceTrackData, cellWidth)
        this.cellWidth = cellWidth
        nothing
end


function getCellWidth(this::RaceTrackData)
        return this.cellWidth
end


function setCellHeight(this::RaceTrackData, cellHeight)
        this.cellHeight = cellHeight
        nothing
end


function getCellHeight(this::RaceTrackData)
        return this.cellHeight
end


function getOverPassGeographicMapCellPositionArray(this::RaceTrackData)
        return this.overPassGeographicMapCellPositionArray
end


function setOverPassGeographicMapCellPositionArray(this::RaceTrackData, overPassGeographicMapCellPositionArray)
        this.overPassGeographicMapCellPositionArray = overPassGeographicMapCellPositionArray
        nothing
end


function getTileSetImage(this::RaceTrackData)
        return this.tileSetImage
end


function setTileSetImage(this::RaceTrackData, tileSetImage)
        this.tileSetImage = tileSetImage
        nothing
end


function getMiniTileSetImage(this::RaceTrackData)
        return this.miniTileSetImage
end


function setMiniTileSetImage(this::RaceTrackData, miniTileSetImage)
        this.miniTileSetImage = miniTileSetImage
        nothing
end


function getMiniCellWidth(this::RaceTrackData)
        return this.miniCellWidth
end


function setMiniCellWidth(this::RaceTrackData, miniCellWidth)
        this.miniCellWidth = miniCellWidth
        nothing
end


function getMiniCellHeight(this::RaceTrackData)
        return this.miniCellHeight
end


function setMiniCellHeight(this::RaceTrackData, miniCellHeight)
        this.miniCellHeight = miniCellHeight
        nothing
end


function setId(this::RaceTrackData, id)
        this.id = id
        nothing
end


function getId(this::RaceTrackData)
        return this.id
end

