#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.topview

# extends GeographicMapCellTypeFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicTopViewGeographicMapCellTypeFactory <: JObject
    BLOCK_CELL_TYPE::Any
    OFF_MAP_CELL_TYPE::Any
    FLOOR_CELL_TYPE::Any
    DOOR_CELL_TYPE::Any
    STAIRS_UP_CELL_TYPE::Any
    STAIRS_DOWN_CELL_TYPE::Any
    OTHER_CELL_TYPE::Any
    maxTileId::Int32
    BasicTopViewGeographicMapCellTypeFactory() = new()
end


function initFieldsBasicTopViewGeographicMapCellTypeFactory(this::BasicTopViewGeographicMapCellTypeFactory)
    this.BLOCK_CELL_TYPE = nothing
    this.OFF_MAP_CELL_TYPE = nothing
    this.FLOOR_CELL_TYPE = nothing
    this.DOOR_CELL_TYPE = nothing
    this.STAIRS_UP_CELL_TYPE = nothing
    this.STAIRS_DOWN_CELL_TYPE = nothing
    this.OTHER_CELL_TYPE = nothing
    this.maxTileId = Int32(0)
    
    
    
    
    
    
    
    
    nothing
end


function initBasicTopViewGeographicMapCellTypeFactory(this::BasicTopViewGeographicMapCellTypeFactory, tileTypeToTileIdsMap, maxTileId)
        initGeographicMapCellTypeFactory(this)
        initFieldsBasicTopViewGeographicMapCellTypeFactory(this)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, commonStrings.START, this, commonStrings.CONSTRUCTOR)
        this.maxTileId = maxTileId
        local basicTopViewGeographicMapStrings = AllBinary.getInstance(BasicTopViewGeographicMapStrings)
        local geographicMapCellTypeFactory = AllBinary.getInstance(GeographicMapCellTypeFactory)
        local geographicMapCellTypeArray = AllBinary.getGeographicMapCellTypeArray(geographicMapCellTypeFactory)
        local type_::Int32 = Int32(0)
        if geographicMapCellTypeArray[type_ + 1] === nothing
            newRaceTrackGeographicMapCellType(AllBinary.getInstance(CommonStrings).UNKNOWN, type_, Int32(999), Int32(0))
        else
            nothing
        end
        local BLOCK_CELL_TYPE = AllBinary.createType(BasicTopViewGeographicMapCellType, basicTopViewGeographicMapStrings.DEFAULT, Int32(1), Int32(1))
        local OFF_MAP_CELL_TYPE = BLOCK_CELL_TYPE
        local FLOOR_CELL_TYPE = BLOCK_CELL_TYPE
        local DOOR_CELL_TYPE = BLOCK_CELL_TYPE
        local STAIRS_UP_CELL_TYPE = BLOCK_CELL_TYPE
        local STAIRS_DOWN_CELL_TYPE = BLOCK_CELL_TYPE
        local OTHER_CELL_TYPE = BLOCK_CELL_TYPE
        local keyArray = AllBinary.getKeysAsArray(AllBinary.getInstance(HashtableUtil), tileTypeToTileIdsMap)
        local size::Int32 = jArrayLength(keyArray)
        local idsWithTypeList = nothing
        local key = nothing
        local basicPlatormGeographicMapCellType = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            key = (keyArray[index + 1])
            idsWithTypeList = (AllBinary.get(tileTypeToTileIdsMap, key))
            if (key == basicTopViewGeographicMapStrings.WALL)
                basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.WALL, idsWithTypeList, Int32(1000))
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType
            elseif (key == basicTopViewGeographicMapStrings.OFF_MAP)
                basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OFF_MAP, idsWithTypeList, Int32(1001))
                OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType
            elseif (key == basicTopViewGeographicMapStrings.FLOOR)
                basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.FLOOR, idsWithTypeList, Int32(1))
                FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType
            elseif (key == basicTopViewGeographicMapStrings.DOOR)
                basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.DOOR, idsWithTypeList, Int32(1))
                DOOR_CELL_TYPE = basicPlatormGeographicMapCellType
            elseif (key == basicTopViewGeographicMapStrings.STAIRS_UP)
                basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_UP, idsWithTypeList, Int32(1))
                STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType
            elseif (key == basicTopViewGeographicMapStrings.STAIRS_DOWN)
                basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.STAIRS_DOWN, idsWithTypeList, Int32(1))
                STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType
            elseif (key == basicTopViewGeographicMapStrings.OTHER)
                basicPlatormGeographicMapCellType = newBasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings.OTHER, idsWithTypeList, Int32(1))
                OTHER_CELL_TYPE = basicPlatormGeographicMapCellType
            end
            finally
                index += Int32(1)
            end
            end
        end
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
        this.OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE
        this.FLOOR_CELL_TYPE = FLOOR_CELL_TYPE
        this.DOOR_CELL_TYPE = DOOR_CELL_TYPE
        this.STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE
        this.STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE
        this.OTHER_CELL_TYPE = OTHER_CELL_TYPE
        type_ = this.maxTileId - Int32(1)
        if geographicMapCellTypeArray[type_ + 1] === nothing
            newRaceTrackGeographicMapCellType(commonStrings.START, type_, Int32(1), Int32(0))
        else
            nothing
        end
        type_ = this.maxTileId - Int32(2)
        if geographicMapCellTypeArray[type_ + 1] === nothing
            newRaceTrackGeographicMapCellType(commonStrings.START, type_, Int32(1), Int32(0))
        else
            nothing
        end
        nothing
end

function newBasicTopViewGeographicMapCellTypeFactory(tileTypeToTileIdsMap, maxTileId)
    this = BasicTopViewGeographicMapCellTypeFactory()
    initBasicTopViewGeographicMapCellTypeFactory(this, tileTypeToTileIdsMap, maxTileId)
    this
end


function getStartType(this::BasicTopViewGeographicMapCellTypeFactory)
        return this.maxTileId - Int32(1)
end


function getEndType(this::BasicTopViewGeographicMapCellTypeFactory)
        return this.maxTileId - Int32(2)
end


function getEmptyType(this::BasicTopViewGeographicMapCellTypeFactory)
        return AllBinary.getTypes(this.FLOOR_CELL_TYPE)[Int32(0) + 1]
end


function isPath(this::BasicTopViewGeographicMapCellTypeFactory, cellType)
        if AllBinary.isType(this.FLOOR_CELL_TYPE, cellType)
            return true
        end
        return false
end


function toString(this::BasicTopViewGeographicMapCellTypeFactory)
        return AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(AllBinary.append(newStringMaker(), "key: WALL/BLOCK_CELL_TYPE: "), AllBinary.toString(this.BLOCK_CELL_TYPE)), "key: FLOOR_CELL_TYPE: "), AllBinary.toString(this.FLOOR_CELL_TYPE)), "key: OTHER_CELL_TYPE: "), AllBinary.toString(this.OTHER_CELL_TYPE)), "key: OFF_MAP_CELL_TYPE: "), AllBinary.toString(this.OFF_MAP_CELL_TYPE)), "key: DOOR_CELL_TYPE: "), AllBinary.toString(this.DOOR_CELL_TYPE)), "key: STAIRS_DOWN_CELL_TYPE: "), AllBinary.toString(this.STAIRS_DOWN_CELL_TYPE)), "key: STAIRS_UP_CELL_TYPE: "), AllBinary.toString(this.STAIRS_UP_CELL_TYPE)))
end

