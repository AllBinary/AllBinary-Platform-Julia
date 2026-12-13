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
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory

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


function getInstance(this::BasicGeographicMapFactory, raceTrackInfo::jOverloadType(:RaceTrackInfo), raceTrackData::jOverloadType(:RaceTrackData), tiledLayerFactoryInterface::jOverloadType(:AllBinaryTiledLayerFactoryInterface), geographicMapCellPositionFactoryInterface::jOverloadType(:GeographicMapCellPositionFactoryInterface), geographicMapCellTypeFactory::jOverloadType(:GeographicMapCellTypeFactory))
        return AllBinary.newBasicGeographicMap(AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), jAdd(jAdd(AllBinary.intValue(AllBinary.getId(raceTrackInfo)), (100 % Int32)), (1 % Int32))), AllBinary.getName(raceTrackInfo), AllBinary.getCellTypeIdToGeographicMapCellTypeArray(raceTrackData), AllBinary.getMiniInstance(tiledLayerFactoryInterface, raceTrackData), AllBinary.getInstance(BasicColorFactory).CLEAR_COLOR, AllBinary.getInstance(BasicColorFactory).CLEAR_COLOR, geographicMapCellPositionFactoryInterface, AllBinary.newGeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory)
end

