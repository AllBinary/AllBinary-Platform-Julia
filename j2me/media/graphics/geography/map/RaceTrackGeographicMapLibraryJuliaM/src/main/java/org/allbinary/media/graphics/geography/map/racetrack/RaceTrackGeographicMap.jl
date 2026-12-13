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
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory

# extends BaseRaceTrackGeographicMap: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackGeographicMap <: JObject
    customMapGenerator_pRaceTrackGeographicMap::Any
    RaceTrackGeographicMap() = new(nothing)
end


function initFieldsRaceTrackGeographicMap(this::RaceTrackGeographicMap)
    
    nothing
end


function initRaceTrackGeographicMap(this::RaceTrackGeographicMap, raceTrackInfo::jOverloadType(:RaceTrackInfo), raceTrackData::jOverloadType(:RaceTrackData), tiledLayerFactoryInterface::jOverloadType(:AllBinaryTiledLayerFactoryInterface), geographicMapCellPositionFactoryInterface::jOverloadType(:GeographicMapCellPositionFactoryInterface), geographicMapCellPositionBaseFactory::jOverloadType(:GeographicMapCellPositionBaseFactory), geographicMapCellTypeFactory::jOverloadType(:GeographicMapCellTypeFactory), customMapGeneratorBaseFactory::jOverloadType(:CustomMapGeneratorBaseFactory))
        jInitBase(:BaseRaceTrackGeographicMap, this, raceTrackInfo, raceTrackData, AllBinary.getInstance(tiledLayerFactoryInterface, raceTrackInfo, raceTrackData), AllBinary.getInstance(AllBinary.newBasicGeographicMapFactory(), raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        initFieldsRaceTrackGeographicMap(this)
        this.customMapGenerator_pRaceTrackGeographicMap = AllBinary.create(customMapGeneratorBaseFactory, this)
        nothing
end

function newRaceTrackGeographicMap(raceTrackInfo::jOverloadType(:RaceTrackInfo), raceTrackData::jOverloadType(:RaceTrackData), tiledLayerFactoryInterface::jOverloadType(:AllBinaryTiledLayerFactoryInterface), geographicMapCellPositionFactoryInterface::jOverloadType(:GeographicMapCellPositionFactoryInterface), geographicMapCellPositionBaseFactory::jOverloadType(:GeographicMapCellPositionBaseFactory), geographicMapCellTypeFactory::jOverloadType(:GeographicMapCellTypeFactory), customMapGeneratorBaseFactory::jOverloadType(:CustomMapGeneratorBaseFactory))
    initializeJavaClass(RaceTrackGeographicMap)
    this = RaceTrackGeographicMap()
    initRaceTrackGeographicMap(this, raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
    this
end


function getCustomMapGenerator(this::RaceTrackGeographicMap)
        return this.customMapGenerator_pRaceTrackGeographicMap
end


function isValid(this::RaceTrackGeographicMap, geographicMapCellPosition::jOverloadType(:GeographicMapCellPosition))
        local customMapArray = AllBinary.getCustomMapArray(this.customMapGenerator_pRaceTrackGeographicMap)
        if AllBinary.getColumn(geographicMapCellPosition) >= jArrayLength(customMapArray[(0 % Int32) + 1])
            stringBuffer = AllBinary.newStringMaker()
            AllBinary.append(stringBuffer, "Column: ")
            AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.getColumn(geographicMapCellPosition)))
            AllBinary.append(stringBuffer, " not in: ")
            AllBinary.appendint(stringBuffer, jArrayLength(customMapArray[(0 % Int32) + 1]))
            AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.commonStrings.IS_VALID)
            if AllBinary.getColumn(geographicMapCellPosition) == jArrayLength(customMapArray[(0 % Int32) + 1])
                return true
            else
                return false
            end
        elseif AllBinary.getRow(geographicMapCellPosition) > jArrayLength(customMapArray)
            local stringBuffer = AllBinary.newStringMaker()
            AllBinary.append(stringBuffer, "Row: ")
            AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.getRow(geographicMapCellPosition)))
            AllBinary.append(stringBuffer, " not in: ")
            AllBinary.appendint(stringBuffer, jArrayLength(customMapArray))
            AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.commonStrings.IS_VALID)
            if AllBinary.getRow(geographicMapCellPosition) == jArrayLength(customMapArray)
                return true
            else
                return false
            end
        end
        return true
end

