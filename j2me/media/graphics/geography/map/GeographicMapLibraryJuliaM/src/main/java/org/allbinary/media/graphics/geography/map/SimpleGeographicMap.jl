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

mutable struct SimpleGeographicMap <: JObject
    commonStrings::Any
    id::Any
    name::Any
    cellTypeIdToGeographicMapCellType::Any
    tiledLayer::Any
    foregroundBasicColor::Any
    backgroundBasicColor::Any
    geographicMapCellTypeFactory::Any
    SimpleGeographicMap() = new()
end


function initFieldsSimpleGeographicMap(this::SimpleGeographicMap)
    this.commonStrings = nothing
    this.id = nothing
    this.name = nothing
    this.cellTypeIdToGeographicMapCellType = nothing
    this.tiledLayer = nothing
    this.foregroundBasicColor = nothing
    this.backgroundBasicColor = nothing
    this.geographicMapCellTypeFactory = nothing
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    
    
    
    this.foregroundBasicColor = AllBinary.getInstance(BasicColorFactory).NULL_COLOR
    this.backgroundBasicColor = AllBinary.getInstance(BasicColorFactory).NULL_COLOR
    this.geographicMapCellTypeFactory = AllBinary.getInstance(GeographicMapCellTypeFactory)
    nothing
end


function initSimpleGeographicMap(this::SimpleGeographicMap, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
        initFieldsSimpleGeographicMap(this)
        this.id = id
        this.name = name
        this.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType
        this.tiledLayer = tiledLayer
        AllBinary.setBackgroundBasicColor(this, backgroundBasicColor)
        AllBinary.setForegroundBasicColor(this, foregroundBasicColor)
        nothing
end

function newSimpleGeographicMap(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
    this = SimpleGeographicMap()
    initSimpleGeographicMap(this, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
    this
end


function getId(this::SimpleGeographicMap)
        return this.id
end


function getName(this::SimpleGeographicMap)
        return this.name
end


function reset(this::SimpleGeographicMap)
        nothing
        nothing
end


function getAllBinaryTiledLayer(this::SimpleGeographicMap)
        return this.tiledLayer
end


function getCellTypeAt(this::SimpleGeographicMap, cellPosition)
        local i_column::Int32 = AllBinary.getColumn(cellPosition)
        local i_row::Int32 = AllBinary.getRow(cellPosition)
        local cellTypeId::Int32 = AllBinary.getCell(this.tiledLayer, i_column, i_row)
        if cellTypeId < Int32(0)
            cellTypeId = AllBinary.getAnimatedTile(this.tiledLayer, cellTypeId)
        end
        return AllBinary.get(this.geographicMapCellTypeFactory, this.cellTypeIdToGeographicMapCellType[cellTypeId + 1])
end


function getCellTypeFromMapCellTypeInt(this::SimpleGeographicMap, cellTypeId)
        return this.cellTypeIdToGeographicMapCellType[cellTypeId + 1]
end


function getForegroundBasicColor(this::SimpleGeographicMap)
        return this.foregroundBasicColor
end


function setForegroundBasicColor(this::SimpleGeographicMap, foregroundBasicColor)
        this.foregroundBasicColor = foregroundBasicColor
        nothing
end


function getBackgroundBasicColor(this::SimpleGeographicMap)
        return this.backgroundBasicColor
end


function setBackgroundBasicColor(this::SimpleGeographicMap, backgroundBasicColor)
        this.backgroundBasicColor = backgroundBasicColor
        nothing
end

