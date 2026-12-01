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

mutable struct BasicGeographicMapFactory <: JObject
    BasicGeographicMapFactory() = new()
end


function initFieldsBasicGeographicMapFactory(this::BasicGeographicMapFactory)
    nothing
end

function initBasicGeographicMapFactory(this::BasicGeographicMapFactory)
    initFieldsBasicGeographicMapFactory(this)
end

function newBasicGeographicMapFactory()
    this = BasicGeographicMapFactory()
    initBasicGeographicMapFactory(this)
    this
end


function getInstance(this::BasicGeographicMapFactory, raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory)
        return newBasicGeographicMap(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), AllBinary.intValue(AllBinary.getId(raceTrackInfo)) + Int32(100) + Int32(1)), AllBinary.getName(raceTrackInfo), AllBinary.getCellTypeIdToGeographicMapCellTypeArray(raceTrackData), AllBinary.getMiniInstance(tiledLayerFactoryInterface, raceTrackData), AllBinary.getInstance(BasicColorFactory).CLEAR_COLOR, AllBinary.getInstance(BasicColorFactory).CLEAR_COLOR, geographicMapCellPositionFactoryInterface, newGeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory)
end

