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
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionBaseFactory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellType
# java-interfaces BaseRaceTrackGeographicMap RaceTrackGeographicMapInterface

# extends BasicGeographicMap: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BaseRaceTrackGeographicMap <: JObject
    logUtil::Any
    raceTrackInfo_pBaseRaceTrackGeographicMap::Any
    raceTrackData_pBaseRaceTrackGeographicMap::Any
    miniGeographicMap_pBaseRaceTrackGeographicMap::Any
    BaseRaceTrackGeographicMap() = new(nothing, nothing, nothing, nothing)
end


function initFieldsBaseRaceTrackGeographicMap(this::BaseRaceTrackGeographicMap)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    nothing
end


function initBaseRaceTrackGeographicMap(this::BaseRaceTrackGeographicMap, raceTrackInfo::jOverloadType(:RaceTrackInfo), raceTrackData::jOverloadType(:RaceTrackData), tiledLayer::jOverloadType(:AllBinaryTiledLayer), miniGeographicMap::jOverloadType(:BasicGeographicMap), geographicMapCellPositionFactoryInterface::jOverloadType(:GeographicMapCellPositionFactoryInterface), geographicMapCellPositionBaseFactory::jOverloadType(:GeographicMapCellPositionBaseFactory), geographicMapCellTypeFactory::jOverloadType(:GeographicMapCellTypeFactory))
        jInitBase(:BasicGeographicMap, this, AllBinary.getId(raceTrackInfo), AllBinary.getName(raceTrackInfo), AllBinary.getCellTypeIdToGeographicMapCellTypeArray(raceTrackData), tiledLayer, AllBinary.getForegroundBasicColor(raceTrackInfo), AllBinary.getBackgroundBasicColor(raceTrackInfo), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        initFieldsBaseRaceTrackGeographicMap(this)
        this.raceTrackInfo_pBaseRaceTrackGeographicMap = raceTrackInfo
        this.raceTrackData_pBaseRaceTrackGeographicMap = raceTrackData
        this.miniGeographicMap_pBaseRaceTrackGeographicMap = miniGeographicMap
        local miniTiledLayer = AllBinary.getAllBinaryTiledLayer(this.miniGeographicMap_pBaseRaceTrackGeographicMap)
        if AllBinary.getColumns(miniTiledLayer) != AllBinary.getColumns(AllBinary.getGeographicMapCellPositionFactory(this))
            local error = AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), "RaceTrackMap has incorrect Mini Map columns: "), jNarrow(Int32, AllBinary.getColumns(miniTiledLayer))), " != "), jNarrow(Int32, AllBinary.getColumns(AllBinary.getGeographicMapCellPositionFactory(this)))))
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

function newBaseRaceTrackGeographicMap(raceTrackInfo::jOverloadType(:RaceTrackInfo), raceTrackData::jOverloadType(:RaceTrackData), tiledLayer::jOverloadType(:AllBinaryTiledLayer), miniGeographicMap::jOverloadType(:BasicGeographicMap), geographicMapCellPositionFactoryInterface::jOverloadType(:GeographicMapCellPositionFactoryInterface), geographicMapCellPositionBaseFactory::jOverloadType(:GeographicMapCellPositionBaseFactory), geographicMapCellTypeFactory::jOverloadType(:GeographicMapCellTypeFactory))
    initializeJavaClass(BaseRaceTrackGeographicMap)
    this = BaseRaceTrackGeographicMap()
    initBaseRaceTrackGeographicMap(this, raceTrackInfo, raceTrackData, tiledLayer, miniGeographicMap, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
    this
end


function getRaceTrackInfo(this::BaseRaceTrackGeographicMap)
        return this.raceTrackInfo_pBaseRaceTrackGeographicMap
end


function setRaceTrackInfo(this::BaseRaceTrackGeographicMap, aRaceTrackInfo::jOverloadType(:RaceTrackInfo))
        this.raceTrackInfo_pBaseRaceTrackGeographicMap = aRaceTrackInfo
        nothing
end


function setMiniBasicGeographicMap(this::BaseRaceTrackGeographicMap, miniBasicGeographicMap::jOverloadType(:BasicGeographicMap))
        this.miniGeographicMap_pBaseRaceTrackGeographicMap = miniBasicGeographicMap
        nothing
end


function getMiniBasicGeographicMap(this::BaseRaceTrackGeographicMap)
        return this.miniGeographicMap_pBaseRaceTrackGeographicMap
end


function getRaceTrackData(this::BaseRaceTrackGeographicMap)
        return this.raceTrackData_pBaseRaceTrackGeographicMap
end


function setRaceTrackData(this::BaseRaceTrackGeographicMap, raceTrackData::jOverloadType(:RaceTrackData))
        this.raceTrackData_pBaseRaceTrackGeographicMap = raceTrackData
        nothing
end


function getId(this::BaseRaceTrackGeographicMap)
        return jSuperInvoke(AllBinary.getId, BasicGeographicMap, this)
end


function getName(this::BaseRaceTrackGeographicMap)
        return jSuperInvoke(AllBinary.getName, BasicGeographicMap, this)
end


function reset(this::BaseRaceTrackGeographicMap)
        jSuperInvoke(AllBinary.reset, BasicGeographicMap, this)
        nothing
end


function getAllBinaryTiledLayer(this::BaseRaceTrackGeographicMap)
        return jSuperInvoke(AllBinary.getAllBinaryTiledLayer, BasicGeographicMap, this)
end


function getCellTypeFromMapCellTypeInt(this::BaseRaceTrackGeographicMap, cellTypeId)
        return jSuperInvoke(AllBinary.getCellTypeFromMapCellTypeInt, BasicGeographicMap, this, cellTypeId)
end


function getCellTypeAt(this::BaseRaceTrackGeographicMap, cellPosition::jOverloadType(:GeographicMapCellPosition))
        return jSuperInvoke(AllBinary.getCellTypeAt, BasicGeographicMap, this, cellPosition)
end


function getForegroundBasicColor(this::BaseRaceTrackGeographicMap)
        return jSuperInvoke(AllBinary.getForegroundBasicColor, BasicGeographicMap, this)
end


function getBackgroundBasicColor(this::BaseRaceTrackGeographicMap)
        return jSuperInvoke(AllBinary.getBackgroundBasicColor, BasicGeographicMap, this)
end

