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
# package org.allbinary.media.graphics.geography.map.platform
# java-import java.util.Enumeration
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellType
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.EnumerationUtil

# extends GeographicMapCellTypeFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicPlatormGeographicMapCellTypeFactory <: JObject
    enumerationUtil::Any
    BLOCK_CELL_TYPE::Any
    JUMP_THRU_CELL_TYPE::Any
    LADDER_CELL_TYPE::Any
    maxTileId::Int32
    BasicPlatormGeographicMapCellTypeFactory() = new(nothing, nothing, nothing, nothing, Int32(0))
end


function initFieldsBasicPlatormGeographicMapCellTypeFactory(this::BasicPlatormGeographicMapCellTypeFactory)
    this.enumerationUtil = AllBinary.getInstance(EnumerationUtil)
    
    
    
    
    nothing
end


function initBasicPlatormGeographicMapCellTypeFactory(this::BasicPlatormGeographicMapCellTypeFactory, tileTypeToTileIdsMap::jOverloadType(:ABHashtable), maxTileId)
        jInitBase(:GeographicMapCellTypeFactory, this)
        initFieldsBasicPlatormGeographicMapCellTypeFactory(this)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, commonStrings.START, this, commonStrings.INIT)
        this.maxTileId = maxTileId
        AllBinary.newGeographicMapCellType((0 % Int32), (0 % Int32))
        local BLOCK_CELL_TYPE = AllBinary.createType(BasicPlatormGeographicMapCellType, (1 % Int32))
        local JUMP_THRU_CELL_TYPE = BLOCK_CELL_TYPE
        local LADDER_CELL_TYPE = BLOCK_CELL_TYPE
        local PLATFORM = "Platform"
        local JUMP_TRHU = "JumpThru"
        local LADDER = "Ladder"
        local enumeration = AllBinary.keys(tileTypeToTileIdsMap)
        local idsWithTypeList = nothing
        local key = nothing
        local basicPlatormGeographicMapCellType = nothing
        while AllBinary.hasMoreElements(this.enumerationUtil, enumeration)
            key = (AllBinary.nextElement(this.enumerationUtil, enumeration))
            AllBinary.putF(this.logUtil, key, this, commonStrings.INIT)
            idsWithTypeList = (AllBinary.get(tileTypeToTileIdsMap, key))
            basicPlatormGeographicMapCellType = AllBinary.newBasicPlatormGeographicMapCellType(idsWithTypeList)
            if (key == PLATFORM)
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType
            end
            if (key == JUMP_TRHU)
                JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType
            end
            if (key == LADDER)
                LADDER_CELL_TYPE = basicPlatormGeographicMapCellType
            end
        end
        this.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
        this.JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE
        this.LADDER_CELL_TYPE = LADDER_CELL_TYPE
        AllBinary.newGeographicMapCellType(this.maxTileId - (1 % Int32), (0 % Int32))
        AllBinary.newGeographicMapCellType(this.maxTileId - (2 % Int32), (0 % Int32))
        nothing
end

function newBasicPlatormGeographicMapCellTypeFactory(tileTypeToTileIdsMap::jOverloadType(:ABHashtable), maxTileId)
    initializeJavaClass(BasicPlatormGeographicMapCellTypeFactory)
    this = BasicPlatormGeographicMapCellTypeFactory()
    initBasicPlatormGeographicMapCellTypeFactory(this, tileTypeToTileIdsMap, maxTileId)
    this
end


function getStartType(this::BasicPlatormGeographicMapCellTypeFactory)
        return this.maxTileId - (1 % Int32)
end


function getEndType(this::BasicPlatormGeographicMapCellTypeFactory)
        return this.maxTileId - (2 % Int32)
end


function getEmptyType(this::BasicPlatormGeographicMapCellTypeFactory)
        return (0 % Int32)
end


function isPath(this::BasicPlatormGeographicMapCellTypeFactory, cellType::jOverloadType(:GeographicMapCellType))
        if AllBinary.getType(cellType) == (0 % Int32)
            return true
        end
        return false
end

