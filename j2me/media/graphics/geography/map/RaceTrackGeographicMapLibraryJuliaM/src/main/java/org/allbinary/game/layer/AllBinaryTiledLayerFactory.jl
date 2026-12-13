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
# package org.allbinary.game.layer
# java-import javax.microedition.lcdui.game.TiledLayer
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
# java-import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
# java-import org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory
# java-interfaces AllBinaryTiledLayerFactory AllBinaryTiledLayerFactoryInterface

mutable struct AllBinaryTiledLayerFactory <: JObject
    AllBinaryTiledLayerFactory() = new()
end


function initFieldsAllBinaryTiledLayerFactory(this::AllBinaryTiledLayerFactory)
    nothing
end

function initAllBinaryTiledLayerFactory(this::AllBinaryTiledLayerFactory)
    initFieldsAllBinaryTiledLayerFactory(this)
end

function newAllBinaryTiledLayerFactory()
    this = AllBinaryTiledLayerFactory()
    initAllBinaryTiledLayerFactory(this)
    this
end


function getInstance(this::AllBinaryTiledLayerFactory, raceTrackInfo::jOverloadType(:RaceTrackInfo), raceTrackData::jOverloadType(:RaceTrackData))
        local allbinaryTiledLayer = nothing
        local tiledLayer = AllBinary.getInstance(AllBinary.newTiledLayerFactory(), raceTrackData)
        allbinaryTiledLayer = AllBinary.newAllBinaryJ2METiledLayer(AllBinary.getId(raceTrackData), tiledLayer, AllBinary.getMapArray(raceTrackData), AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).RED))
        AllBinary.setCells(allbinaryTiledLayer, AllBinary.getMapArray(raceTrackData))
        return allbinaryTiledLayer
end


function getMiniInstance(this::AllBinaryTiledLayerFactory, raceTrackData::jOverloadType(:RaceTrackData))
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        local tiledLayer = AllBinary.getMiniInstance(AllBinary.newTiledLayerFactory(), raceTrackData)
        local allbinaryTiledLayer = AllBinary.newAllBinaryJ2METiledLayer(AllBinary.getAt(smallIntegerSingletonFactory, jAdd(jAdd(AllBinary.intValue(AllBinary.getId(raceTrackData)), (100 % Int32)), (1 % Int32))), tiledLayer, AllBinary.getMapArray(raceTrackData), AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).RED))
        AllBinary.setCells(allbinaryTiledLayer, AllBinary.getMapArray(raceTrackData))
        return allbinaryTiledLayer
end

