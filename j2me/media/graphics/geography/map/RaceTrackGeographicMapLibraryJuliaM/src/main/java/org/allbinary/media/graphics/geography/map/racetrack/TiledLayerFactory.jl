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
# java-import javax.microedition.lcdui.game.TiledLayer

mutable struct TiledLayerFactory <: JObject
    TiledLayerFactory() = new()
end


function initFieldsTiledLayerFactory(this::TiledLayerFactory)
    nothing
end

function initTiledLayerFactory(this::TiledLayerFactory)
    initFieldsTiledLayerFactory(this)
end

function newTiledLayerFactory()
    this = TiledLayerFactory()
    initTiledLayerFactory(this)
    this
end


function getInstance(this::TiledLayerFactory, raceTrackData::jOverloadType(:RaceTrackData))
        local mapArray = AllBinary.getMapArray(raceTrackData)
        return AllBinary.newTiledLayer(jArrayLength(mapArray[(0 % Int32) + 1]), jArrayLength(mapArray), AllBinary.getTileSetImage(raceTrackData), AllBinary.getCellWidth(raceTrackData), AllBinary.getCellHeight(raceTrackData))
end


function getMiniInstance(this::TiledLayerFactory, raceTrackData::jOverloadType(:RaceTrackData))
        local mapArray = AllBinary.getMapArray(raceTrackData)
        return AllBinary.newTiledLayer(jArrayLength(mapArray[(0 % Int32) + 1]), jArrayLength(mapArray), AllBinary.getMiniTileSetImage(raceTrackData), AllBinary.getMiniCellWidth(raceTrackData), AllBinary.getMiniCellHeight(raceTrackData))
end

