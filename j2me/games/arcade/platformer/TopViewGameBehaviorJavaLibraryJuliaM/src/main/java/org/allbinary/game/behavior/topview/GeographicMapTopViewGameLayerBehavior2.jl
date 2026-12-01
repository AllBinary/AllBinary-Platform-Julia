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
# package org.allbinary.game.behavior.topview

# extends GeographicMapTopViewLayerBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapTopViewGameLayerBehavior2 <: JObject
    gravityUtil::Any
    geographicMapBehavior::Any
    autoStepBlocks::Bool
    offsetY::Int32
    previousGeographicMapCellPosition::Any
    GeographicMapTopViewGameLayerBehavior2() = new()
end


function initFieldsGeographicMapTopViewGameLayerBehavior2(this::GeographicMapTopViewGameLayerBehavior2)
    this.gravityUtil = nothing
    this.geographicMapBehavior = nothing
    this.autoStepBlocks = false
    this.offsetY = Int32(0)
    this.previousGeographicMapCellPosition = nothing
    this.gravityUtil = AllBinary.getInstance(GravityUtil)
    this.geographicMapBehavior = newMultiGeographicMapBehavior()
    
    
    this.previousGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    nothing
end


function initGeographicMapTopViewGameLayerBehavior2(this::GeographicMapTopViewGameLayerBehavior2, maxGravityActionIndex, autoStepBlocks, offsetY)
        initGeographicMapTopViewLayerBehavior(this, maxGravityActionIndex)
        initFieldsGeographicMapTopViewGameLayerBehavior2(this)
        this.autoStepBlocks = autoStepBlocks
        this.offsetY = offsetY
        nothing
end

function newGeographicMapTopViewGameLayerBehavior2(maxGravityActionIndex, autoStepBlocks, offsetY)
    this = GeographicMapTopViewGameLayerBehavior2()
    initGeographicMapTopViewGameLayerBehavior2(this, maxGravityActionIndex, autoStepBlocks, offsetY)
    this
end


function gravity(this::GeographicMapTopViewGameLayerBehavior2, velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            AllBinary.getCellTypeAt(this.geographicMapBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
            local hasSolidBlock::Bool = AllBinary.hasSolidBlock(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
            if !hasSolidBlock
                AllBinary.process(this.gravityUtil, velocityProperties, this.gravityUtil.GAME_GRAVITY_VELOCITY)
                AllBinary.limitXYToForwardAndReverseMaxVelocity(velocityProperties)
                AllBinary.gravity(this)
            else
                nothing
            end
        end
        nothing
end


function getPositionTopLeft(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, layer, x, y)
        local xCellPosition::Int32 = AllBinary.getXP(layer) + -x
        local yCellPosition::Int32 = AllBinary.getYP(layer) + -y
        return AllBinary.getCellPositionAtXYNoThrow(geographicMapInterfaceArray[Int32(0) + 1], xCellPosition, yCellPosition)
end


function getPositionTopRight(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, layer, x, y)
        local xCellPosition::Int32 = AllBinary.getXP(layer) + -x + AllBinary.getWidth(layer)
        local yCellPosition::Int32 = AllBinary.getYP(layer) + -y
        return AllBinary.getCellPositionAtXYNoThrow(geographicMapInterfaceArray[Int32(0) + 1], xCellPosition, yCellPosition)
end


function getPositionBottomLeft(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, layer, x, y)
        local xCellPosition::Int32 = AllBinary.getXP(layer) + -x
        local yCellPosition::Int32 = AllBinary.getYP(layer) + -y + AllBinary.getHeight(layer)
        return AllBinary.getCellPositionAtXYNoThrow(geographicMapInterfaceArray[Int32(0) + 1], xCellPosition, yCellPosition)
end


function getPositionBottomRight(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, layer, x, y)
        local xCellPosition::Int32 = AllBinary.getXP(layer) + -x + AllBinary.getWidth(layer)
        local yCellPosition::Int32 = AllBinary.getYP(layer) + -y + AllBinary.getHeight(layer)
        return AllBinary.getCellPositionAtXYNoThrow(geographicMapInterfaceArray[Int32(0) + 1], xCellPosition, yCellPosition)
end


function getLeftPosition(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, layer)
        local xCellPosition::Int32 = AllBinary.getXP(layer)
        local yCellPosition::Int32 = AllBinary.getYP(layer) + AllBinary.getHeight(layer)
        return AllBinary.getCellPositionAtXYNoThrow(geographicMapInterfaceArray[Int32(0) + 1], xCellPosition, yCellPosition)
end


function getRightPosition(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, layer)
        local xCellPosition::Int32 = AllBinary.getXP(layer) + AllBinary.getWidth(layer)
        local yCellPosition::Int32 = AllBinary.getYP(layer) + AllBinary.getHeight(layer)
        return AllBinary.getCellPositionAtXYNoThrow(geographicMapInterfaceArray[Int32(0) + 1], xCellPosition, yCellPosition)
end


function getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        local geographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        local topLeftGeographicMapCellPosition = AllBinary.getPositionTopLeft(this, geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition = AllBinary.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(this, geographicMapInterfaceArray, geographicMapCellTypeArray, topLeftGeographicMapCellPosition, velocityProperties, layer)
        if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        end
        local topRightGeographicMapCellPosition = AllBinary.getPositionTopRight(this, geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition = AllBinary.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(this, geographicMapInterfaceArray, geographicMapCellTypeArray, topRightGeographicMapCellPosition, velocityProperties, layer)
        if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        end
        local bottomLeftGeographicMapCellPosition = AllBinary.getPositionBottomLeft(this, geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition = AllBinary.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(this, geographicMapInterfaceArray, geographicMapCellTypeArray, bottomLeftGeographicMapCellPosition, velocityProperties, layer)
        if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        end
        local bottomRightGeographicMapCellPosition = AllBinary.getPositionBottomRight(this, geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition = AllBinary.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(this, geographicMapInterfaceArray, geographicMapCellTypeArray, bottomRightGeographicMapCellPosition, velocityProperties, layer)
        if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            nothing
        else
            nothing
        end
        return geographicMapCellPosition
end


function getGeographicMapCellPositionIfNotSolidBlockOrOffMap(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local possibleStepGeographicMapCellPosition = geographicMapCellPosition
            local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterfaceArray[Int32(0) + 1])
            if AllBinary.getColumn(possibleStepGeographicMapCellPosition) > Int32(0) && AllBinary.getRow(possibleStepGeographicMapCellPosition) > Int32(0) && AllBinary.getColumn(possibleStepGeographicMapCellPosition) < AllBinary.getColumns(tiledLayer) && AllBinary.getRow(possibleStepGeographicMapCellPosition) < AllBinary.getRows(tiledLayer)
                AllBinary.getCellTypeAt(this.geographicMapBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                local hasSolidBlock::Bool = AllBinary.hasSolidBlock(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
                local hasOffMap::Bool = AllBinary.isOffMap(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
                if hasSolidBlock || hasOffMap
                    this.previousGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                    return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                else
                    this.previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition
                    return possibleStepGeographicMapCellPosition
                end
            end
        else
            nothing
        end
        this.previousGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
end


function moveAndLand(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local topViewCharacterInterface = ((layer))
            AllBinary.terrainMove(topViewCharacterInterface, geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        else
            nothing
        end
        nothing
end


function move(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        local geographicMapCellPosition = AllBinary.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        AllBinary.moveAndLand(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            return false
        else
            return true
        end
end


function left(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
        local geographicMapCellPosition = AllBinary.getLeftPosition(this, geographicMapInterfaceArray, layer)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local possibleStepGeographicMapCellPosition = AllBinary.getAt(AllBinary.getGeographicMapCellPositionFactory(geographicMapInterfaceArray[Int32(0) + 1]), AllBinary.getColumn(geographicMapCellPosition), AllBinary.getRow(geographicMapCellPosition) - Int32(1))
            AllBinary.getCellTypeAt(this.geographicMapBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            local hasSolidBlock::Bool = AllBinary.hasSolidBlock(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
            if hasSolidBlock
                if this.autoStepBlocks
                    topViewCharacterInterface = ((layer))
                    AllBinary.leftp(topViewCharacterInterface)
                else
                    AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(velocityProperties), Int32(0))
                end
            else
                local topViewCharacterInterface = ((layer))
                AllBinary.leftp(topViewCharacterInterface)
            end
        end
        nothing
end


function right(this::GeographicMapTopViewGameLayerBehavior2, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
        local geographicMapCellPosition = AllBinary.getRightPosition(this, geographicMapInterfaceArray, layer)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local possibleStepGeographicMapCellPosition = AllBinary.getAt(AllBinary.getGeographicMapCellPositionFactory(geographicMapInterfaceArray[Int32(0) + 1]), AllBinary.getColumn(geographicMapCellPosition), AllBinary.getRow(geographicMapCellPosition) - Int32(1))
            AllBinary.getCellTypeAt(this.geographicMapBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            local hasSolidBlock::Bool = AllBinary.hasSolidBlock(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
            if hasSolidBlock
                if this.autoStepBlocks
                    topViewCharacterInterface = ((layer))
                    AllBinary.rightp(topViewCharacterInterface)
                else
                    AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(velocityProperties), Int32(0))
                end
            else
                local topViewCharacterInterface = ((layer))
                AllBinary.rightp(topViewCharacterInterface)
            end
        end
        nothing
end

