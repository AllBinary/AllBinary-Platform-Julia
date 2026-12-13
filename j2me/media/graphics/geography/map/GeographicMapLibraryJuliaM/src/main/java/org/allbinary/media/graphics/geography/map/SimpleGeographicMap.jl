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
# package org.allbinary.media.graphics.geography.map
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.string.CommonStrings

mutable struct SimpleGeographicMap <: JObject
    commonStrings::Any
    id_pSimpleGeographicMap::Any
    name_pSimpleGeographicMap::Any
    cellTypeIdToGeographicMapCellType::Any
    tiledLayer_pSimpleGeographicMap::Any
    foregroundBasicColor_pSimpleGeographicMap::Any
    backgroundBasicColor_pSimpleGeographicMap::Any
    geographicMapCellTypeFactory_pSimpleGeographicMap::Any
    SimpleGeographicMap() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsSimpleGeographicMap(this::SimpleGeographicMap)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    
    
    
    this.foregroundBasicColor_pSimpleGeographicMap = AllBinary.getInstance(BasicColorFactory).NULL_COLOR
    this.backgroundBasicColor_pSimpleGeographicMap = AllBinary.getInstance(BasicColorFactory).NULL_COLOR
    this.geographicMapCellTypeFactory_pSimpleGeographicMap = AllBinary.getInstance(GeographicMapCellTypeFactory)
    nothing
end


function initSimpleGeographicMap(this::SimpleGeographicMap, id::jOverloadType(:Integer), name, cellTypeIdToGeographicMapCellType, tiledLayer::jOverloadType(:AllBinaryTiledLayer), foregroundBasicColor::jOverloadType(:BasicColor), backgroundBasicColor::jOverloadType(:BasicColor))
        initFieldsSimpleGeographicMap(this)
        this.id_pSimpleGeographicMap = id
        this.name_pSimpleGeographicMap = name
        this.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType
        this.tiledLayer_pSimpleGeographicMap = tiledLayer
        AllBinary.setBackgroundBasicColor(this, backgroundBasicColor)
        AllBinary.setForegroundBasicColor(this, foregroundBasicColor)
        nothing
end

function newSimpleGeographicMap(id::jOverloadType(:Integer), name, cellTypeIdToGeographicMapCellType, tiledLayer::jOverloadType(:AllBinaryTiledLayer), foregroundBasicColor::jOverloadType(:BasicColor), backgroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(SimpleGeographicMap)
    this = SimpleGeographicMap()
    initSimpleGeographicMap(this, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
    this
end


function getId(this::SimpleGeographicMap)
        return this.id_pSimpleGeographicMap
end


function getName(this::SimpleGeographicMap)
        return this.name_pSimpleGeographicMap
end


function reset(this::SimpleGeographicMap)
        nothing
        nothing
end


function getAllBinaryTiledLayer(this::SimpleGeographicMap)
        return this.tiledLayer_pSimpleGeographicMap
end


function getCellTypeAt(this::SimpleGeographicMap, cellPosition::jOverloadType(:GeographicMapCellPosition))
        local i_column::Int32 = AllBinary.getColumn(cellPosition)
        local i_row::Int32 = AllBinary.getRow(cellPosition)
        local cellTypeId::Int32 = AllBinary.getCell(this.tiledLayer_pSimpleGeographicMap, i_column, i_row)
        if cellTypeId < (0 % Int32)
            cellTypeId = AllBinary.getAnimatedTile(this.tiledLayer_pSimpleGeographicMap, cellTypeId)
        end
        return AllBinary.get(this.geographicMapCellTypeFactory_pSimpleGeographicMap, this.cellTypeIdToGeographicMapCellType[cellTypeId + 1])
end


function getCellTypeFromMapCellTypeInt(this::SimpleGeographicMap, cellTypeId)
        return this.cellTypeIdToGeographicMapCellType[cellTypeId + 1]
end


function getForegroundBasicColor(this::SimpleGeographicMap)
        return this.foregroundBasicColor_pSimpleGeographicMap
end


function setForegroundBasicColor(this::SimpleGeographicMap, foregroundBasicColor::jOverloadType(:BasicColor))
        this.foregroundBasicColor_pSimpleGeographicMap = foregroundBasicColor
        nothing
end


function getBackgroundBasicColor(this::SimpleGeographicMap)
        return this.backgroundBasicColor_pSimpleGeographicMap
end


function setBackgroundBasicColor(this::SimpleGeographicMap, backgroundBasicColor::jOverloadType(:BasicColor))
        this.backgroundBasicColor_pSimpleGeographicMap = backgroundBasicColor
        nothing
end

