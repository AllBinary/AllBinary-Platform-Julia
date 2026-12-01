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

# extends GeographicMapCellTypeFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicPlatormGeographicMapCellTypeFactory <: JObject
    enumerationUtil::Any
    BLOCK_CELL_TYPE::Any
    JUMP_THRU_CELL_TYPE::Any
    LADDER_CELL_TYPE::Any
    maxTileId::Int32
    BasicPlatormGeographicMapCellTypeFactory() = new()
end


function initFieldsBasicPlatormGeographicMapCellTypeFactory(this::BasicPlatormGeographicMapCellTypeFactory)
    this.enumerationUtil = nothing
    this.BLOCK_CELL_TYPE = nothing
    this.JUMP_THRU_CELL_TYPE = nothing
    this.LADDER_CELL_TYPE = nothing
    this.maxTileId = Int32(0)
    this.enumerationUtil = AllBinary.getInstance(EnumerationUtil)
    
    
    
    
    nothing
end


function initBasicPlatormGeographicMapCellTypeFactory(this::BasicPlatormGeographicMapCellTypeFactory, tileTypeToTileIdsMap, maxTileId)
        initGeographicMapCellTypeFactory(this)
        initFieldsBasicPlatormGeographicMapCellTypeFactory(this)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(this.logUtil, commonStrings.START, this, commonStrings.INIT)
        this.maxTileId = maxTileId
        newGeographicMapCellType(Int32(0), Int32(0))
        local BLOCK_CELL_TYPE = AllBinary.createType(BasicPlatormGeographicMapCellType, Int32(1))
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
            basicPlatormGeographicMapCellType = newBasicPlatormGeographicMapCellType(idsWithTypeList)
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
        newGeographicMapCellType(this.maxTileId - Int32(1), Int32(0))
        newGeographicMapCellType(this.maxTileId - Int32(2), Int32(0))
        nothing
end

function newBasicPlatormGeographicMapCellTypeFactory(tileTypeToTileIdsMap, maxTileId)
    this = BasicPlatormGeographicMapCellTypeFactory()
    initBasicPlatormGeographicMapCellTypeFactory(this, tileTypeToTileIdsMap, maxTileId)
    this
end


function getStartType(this::BasicPlatormGeographicMapCellTypeFactory)
        return this.maxTileId - Int32(1)
end


function getEndType(this::BasicPlatormGeographicMapCellTypeFactory)
        return this.maxTileId - Int32(2)
end


function getEmptyType(this::BasicPlatormGeographicMapCellTypeFactory)
        return Int32(0)
end


function isPath(this::BasicPlatormGeographicMapCellTypeFactory, cellType)
        if AllBinary.getType(cellType) == Int32(0)
            return true
        end
        return false
end

