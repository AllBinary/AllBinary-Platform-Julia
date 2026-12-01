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


function getInstance(this::AllBinaryTiledLayerFactory, raceTrackInfo, raceTrackData)
        local allbinaryTiledLayer = nothing
        local tiledLayer = AllBinary.getInstance(newTiledLayerFactory(), raceTrackData)
        allbinaryTiledLayer = newAllBinaryJ2METiledLayer(AllBinary.getId(raceTrackData), tiledLayer, AllBinary.getMapArray(raceTrackData), AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).RED))
        AllBinary.setCells(allbinaryTiledLayer, AllBinary.getMapArray(raceTrackData))
        return allbinaryTiledLayer
end


function getMiniInstance(this::AllBinaryTiledLayerFactory, raceTrackData)
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        local tiledLayer = AllBinary.getMiniInstance(newTiledLayerFactory(), raceTrackData)
        local allbinaryTiledLayer = newAllBinaryJ2METiledLayer(AllBinary.getAt(smallIntegerSingletonFactory, AllBinary.intValue(AllBinary.getId(raceTrackData)) + Int32(100) + Int32(1)), tiledLayer, AllBinary.getMapArray(raceTrackData), AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).RED))
        AllBinary.setCells(allbinaryTiledLayer, AllBinary.getMapArray(raceTrackData))
        return allbinaryTiledLayer
end

