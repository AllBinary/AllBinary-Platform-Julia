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

# extends BasicGeographicMap: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BaseRaceTrackGeographicMap <: JObject
    logUtil::Any
    raceTrackInfo::Any
    raceTrackData::Any
    miniGeographicMap::Any
    BaseRaceTrackGeographicMap() = new()
end


function initFieldsBaseRaceTrackGeographicMap(this::BaseRaceTrackGeographicMap)
    this.logUtil = nothing
    this.raceTrackInfo = nothing
    this.raceTrackData = nothing
    this.miniGeographicMap = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    nothing
end


function initBaseRaceTrackGeographicMap(this::BaseRaceTrackGeographicMap, raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        initBasicGeographicMap(this, AllBinary.getId(raceTrackInfo), AllBinary.getName(raceTrackInfo), AllBinary.getCellTypeIdToGeographicMapCellTypeArray(raceTrackData), tiledLayer, AllBinary.getForegroundBasicColor(raceTrackInfo), AllBinary.getBackgroundBasicColor(raceTrackInfo), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        initFieldsBaseRaceTrackGeographicMap(this)
        this.raceTrackInfo = raceTrackInfo
        this.raceTrackData = raceTrackData
        this.miniGeographicMap = miniGeographicMap
        local miniTiledLayer = AllBinary.getAllBinaryTiledLayer(this.miniGeographicMap)
        if AllBinary.getColumns(miniTiledLayer) != AllBinary.getColumns(AllBinary.getGeographicMapCellPositionFactory(this))
            local error = AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(newStringMaker(), "RaceTrackMap has incorrect Mini Map columns: "), ((AllBinary.getColumns(miniTiledLayer)) % Int32)), " != "), ((AllBinary.getColumns(AllBinary.getGeographicMapCellPositionFactory(this))) % Int32)))
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.putF(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR)
            throw(jNewException("Exception", error))
        end
        if AllBinary.getRows(miniTiledLayer) != AllBinary.getRows(AllBinary.getGeographicMapCellPositionFactory(this))
            error = "RaceTrackMap has incorrect Mini Map rows"
            commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.putF(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR)
            throw(jNewException("Exception", error))
        end
        nothing
end

function newBaseRaceTrackGeographicMap(raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
    this = BaseRaceTrackGeographicMap()
    initBaseRaceTrackGeographicMap(this, raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
    this
end


function getRaceTrackInfo(this::BaseRaceTrackGeographicMap)
        return this.raceTrackInfo
end


function setRaceTrackInfo(this::BaseRaceTrackGeographicMap, aRaceTrackInfo)
        this.raceTrackInfo = aRaceTrackInfo
        nothing
end


function setMiniBasicGeographicMap(this::BaseRaceTrackGeographicMap, miniBasicGeographicMap)
        this.miniGeographicMap = miniBasicGeographicMap
        nothing
end


function getMiniBasicGeographicMap(this::BaseRaceTrackGeographicMap)
        return this.miniGeographicMap
end


function getRaceTrackData(this::BaseRaceTrackGeographicMap)
        return this.raceTrackData
end


function setRaceTrackData(this::BaseRaceTrackGeographicMap, raceTrackData)
        this.raceTrackData = raceTrackData
        nothing
end


function getId(this::BaseRaceTrackGeographicMap)
        return AllBinary.getId(this)
end


function getName(this::BaseRaceTrackGeographicMap)
        return AllBinary.getName(this)
end


function reset(this::BaseRaceTrackGeographicMap)
        AllBinary.reset(this)
        nothing
end


function getAllBinaryTiledLayer(this::BaseRaceTrackGeographicMap)
        return AllBinary.getAllBinaryTiledLayer(this)
end


function getCellTypeFromMapCellTypeInt(this::BaseRaceTrackGeographicMap, cellTypeId)
        return AllBinary.getCellTypeFromMapCellTypeInt(this, cellTypeId)
end


function getCellTypeAt(this::BaseRaceTrackGeographicMap, cellPosition)
        return AllBinary.getCellTypeAt(this, cellPosition)
end


function getForegroundBasicColor(this::BaseRaceTrackGeographicMap)
        return AllBinary.getForegroundBasicColor(this)
end


function getBackgroundBasicColor(this::BaseRaceTrackGeographicMap)
        return AllBinary.getBackgroundBasicColor(this)
end

