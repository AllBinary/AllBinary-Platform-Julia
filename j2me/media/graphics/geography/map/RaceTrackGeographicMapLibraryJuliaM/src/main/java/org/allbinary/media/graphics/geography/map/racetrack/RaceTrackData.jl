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
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.NullImage
# java-import org.allbinary.graphics.CellPosition
# java-import org.allbinary.logic.NullUtil

mutable struct RaceTrackData <: JObject
    tileSetImage_pRaceTrackData::Any
    miniTileSetImage_pRaceTrackData::Any
    cellWidth_pRaceTrackData::Int32
    cellHeight_pRaceTrackData::Int32
    miniCellWidth_pRaceTrackData::Int32
    miniCellHeight_pRaceTrackData::Int32
    mapArray_pRaceTrackData::Any
    cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData::Any
    NO_OVER_PASSES_ARRAY_pRaceTrackData::Any
    overPassGeographicMapCellPositionArray_pRaceTrackData::Any
    id_pRaceTrackData::Any
    RaceTrackData() = new(nothing, nothing, Int32(0), Int32(0), Int32(0), Int32(0), nothing, nothing, nothing, nothing, nothing)
end


function initFieldsRaceTrackData(this::RaceTrackData)
    this.tileSetImage_pRaceTrackData = staticGet_NULL_IMAGE(NullImage)
    this.miniTileSetImage_pRaceTrackData = staticGet_NULL_IMAGE(NullImage)
    this.cellWidth_pRaceTrackData = (0 % Int32)
    this.cellHeight_pRaceTrackData = (0 % Int32)
    this.miniCellWidth_pRaceTrackData = (0 % Int32)
    this.miniCellHeight_pRaceTrackData = (0 % Int32)
    this.mapArray_pRaceTrackData = AllBinary.getInstance(NullUtil).NULL_INT_ARRAY_ARRAY
    this.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData = AllBinary.getInstance(NullUtil).NULL_INT_ARRAY
    this.NO_OVER_PASSES_ARRAY_pRaceTrackData = jNewArray(Any, (0 % Int32), nothing)
    this.overPassGeographicMapCellPositionArray_pRaceTrackData = this.NO_OVER_PASSES_ARRAY_pRaceTrackData
    
    nothing
end


function initRaceTrackData(this::RaceTrackData, id::jOverloadType(:Integer), cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray)
        initFieldsRaceTrackData(this)
        this.id_pRaceTrackData = id
        this.cellWidth_pRaceTrackData = cellWidth
        this.cellHeight_pRaceTrackData = cellHeight
        this.miniCellWidth_pRaceTrackData = miniCellWidth
        this.miniCellHeight_pRaceTrackData = miniCellHeight
        this.mapArray_pRaceTrackData = mapArray
        this.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData = cellTypeIdToGeographicMapCellTypeArray
        nothing
end

function newRaceTrackData(id::jOverloadType(:Integer), cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray)
    initializeJavaClass(RaceTrackData)
    this = RaceTrackData()
    initRaceTrackData(this, id, cellWidth, cellHeight, miniCellWidth, miniCellHeight, cellTypeIdToGeographicMapCellTypeArray, mapArray)
    this
end


function setMapArray(this::RaceTrackData, mapArray)
        this.mapArray_pRaceTrackData = mapArray
        nothing
end


function getMapArray(this::RaceTrackData)
        return this.mapArray_pRaceTrackData
end


function setCellTypeIdToGeographicMapCellTypeArray(this::RaceTrackData, cellTypeIdToGeographicMapCellTypeArray)
        this.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData = cellTypeIdToGeographicMapCellTypeArray
        nothing
end


function getCellTypeIdToGeographicMapCellTypeArray(this::RaceTrackData)
        return this.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData
end


function setCellWidth(this::RaceTrackData, cellWidth)
        this.cellWidth_pRaceTrackData = cellWidth
        nothing
end


function getCellWidth(this::RaceTrackData)
        return this.cellWidth_pRaceTrackData
end


function setCellHeight(this::RaceTrackData, cellHeight)
        this.cellHeight_pRaceTrackData = cellHeight
        nothing
end


function getCellHeight(this::RaceTrackData)
        return this.cellHeight_pRaceTrackData
end


function getOverPassGeographicMapCellPositionArray(this::RaceTrackData)
        return this.overPassGeographicMapCellPositionArray_pRaceTrackData
end


function setOverPassGeographicMapCellPositionArray(this::RaceTrackData, overPassGeographicMapCellPositionArray)
        this.overPassGeographicMapCellPositionArray_pRaceTrackData = overPassGeographicMapCellPositionArray
        nothing
end


function getTileSetImage(this::RaceTrackData)
        return this.tileSetImage_pRaceTrackData
end


function setTileSetImage(this::RaceTrackData, tileSetImage::jOverloadType(:Image))
        this.tileSetImage_pRaceTrackData = tileSetImage
        nothing
end


function getMiniTileSetImage(this::RaceTrackData)
        return this.miniTileSetImage_pRaceTrackData
end


function setMiniTileSetImage(this::RaceTrackData, miniTileSetImage::jOverloadType(:Image))
        this.miniTileSetImage_pRaceTrackData = miniTileSetImage
        nothing
end


function getMiniCellWidth(this::RaceTrackData)
        return this.miniCellWidth_pRaceTrackData
end


function setMiniCellWidth(this::RaceTrackData, miniCellWidth)
        this.miniCellWidth_pRaceTrackData = miniCellWidth
        nothing
end


function getMiniCellHeight(this::RaceTrackData)
        return this.miniCellHeight_pRaceTrackData
end


function setMiniCellHeight(this::RaceTrackData, miniCellHeight)
        this.miniCellHeight_pRaceTrackData = miniCellHeight
        nothing
end


function setId(this::RaceTrackData, id::jOverloadType(:Integer))
        this.id_pRaceTrackData = id
        nothing
end


function getId(this::RaceTrackData)
        return this.id_pRaceTrackData
end

