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

# extends BaseRaceTrackGeographicMap: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct RaceTrackGeographicMap <: JObject
    customMapGenerator::Any
    RaceTrackGeographicMap() = new()
end


function initFieldsRaceTrackGeographicMap(this::RaceTrackGeographicMap)
    this.customMapGenerator = nothing
    
    nothing
end


function initRaceTrackGeographicMap(this::RaceTrackGeographicMap, raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
        initBaseRaceTrackGeographicMap(this, raceTrackInfo, raceTrackData, AllBinary.getInstance(tiledLayerFactoryInterface, raceTrackInfo, raceTrackData), AllBinary.getInstance(newBasicGeographicMapFactory(), raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        initFieldsRaceTrackGeographicMap(this)
        this.customMapGenerator = AllBinary.create(customMapGeneratorBaseFactory, this)
        nothing
end

function newRaceTrackGeographicMap(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
    this = RaceTrackGeographicMap()
    initRaceTrackGeographicMap(this, raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory, customMapGeneratorBaseFactory)
    this
end


function getCustomMapGenerator(this::RaceTrackGeographicMap)
        return this.customMapGenerator
end


function isValid(this::RaceTrackGeographicMap, geographicMapCellPosition)
        local customMapArray = AllBinary.getCustomMapArray(this.customMapGenerator)
        if AllBinary.getColumn(geographicMapCellPosition) >= jArrayLength(customMapArray[Int32(0) + 1])
            stringBuffer = newStringMaker()
            AllBinary.append(stringBuffer, "Column: ")
            AllBinary.appendint(stringBuffer, ((AllBinary.getColumn(geographicMapCellPosition)) % Int32))
            AllBinary.append(stringBuffer, " not in: ")
            AllBinary.appendint(stringBuffer, jArrayLength(customMapArray[Int32(0) + 1]))
            AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, this.commonStrings.IS_VALID)
            if AllBinary.getColumn(geographicMapCellPosition) == jArrayLength(customMapArray[Int32(0) + 1])
                return true
            else
                return false
            end
        elseif AllBinary.getRow(geographicMapCellPosition) > jArrayLength(customMapArray)
            local stringBuffer = newStringMaker()
            AllBinary.append(stringBuffer, "Row: ")
            AllBinary.appendint(stringBuffer, ((AllBinary.getRow(geographicMapCellPosition)) % Int32))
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

