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
mutable struct GeographicMapTopViewGameLayerBehavior1 <: JObject
    logUtil::Any
    gravityUtil::Any
    geographicMapBehavior::Any
    autoStepBlocks::Bool
    offsetY::Int32
    previousGeographicMapCellPosition::Any
    GeographicMapTopViewGameLayerBehavior1() = new()
end


function initFieldsGeographicMapTopViewGameLayerBehavior1(this::GeographicMapTopViewGameLayerBehavior1)
    this.logUtil = nothing
    this.gravityUtil = nothing
    this.geographicMapBehavior = nothing
    this.autoStepBlocks = false
    this.offsetY = Int32(0)
    this.previousGeographicMapCellPosition = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.gravityUtil = AllBinary.getInstance(GravityUtil)
    this.geographicMapBehavior = newMultiGeographicMapBehavior()
    
    
    this.previousGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
    nothing
end


function initGeographicMapTopViewGameLayerBehavior1(this::GeographicMapTopViewGameLayerBehavior1, maxGravityActionIndex, autoStepBlocks, offsetY)
        initGeographicMapTopViewLayerBehavior(this, maxGravityActionIndex)
        initFieldsGeographicMapTopViewGameLayerBehavior1(this)
        this.autoStepBlocks = autoStepBlocks
        this.offsetY = offsetY
        nothing
end

function newGeographicMapTopViewGameLayerBehavior1(maxGravityActionIndex, autoStepBlocks, offsetY)
    this = GeographicMapTopViewGameLayerBehavior1()
    initGeographicMapTopViewGameLayerBehavior1(this, maxGravityActionIndex, autoStepBlocks, offsetY)
    this
end


function gravity(this::GeographicMapTopViewGameLayerBehavior1, velocityProperties, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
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


function getPosition(this::GeographicMapTopViewGameLayerBehavior1, geographicMapInterfaceArray, layer, x, y)
        local xCellPosition::Int32 = AllBinary.getXP(layer) + -x + AllBinary.getWidth(layer)
        local yCellPosition::Int32 = AllBinary.getYP(layer) + -y + AllBinary.getHeight(layer)
        return AllBinary.getCellPositionAtXYNoThrow(geographicMapInterfaceArray[Int32(0) + 1], xCellPosition, yCellPosition)
end


function getLeftPosition(this::GeographicMapTopViewGameLayerBehavior1, geographicMapInterfaceArray, layer)
        local xCellPosition::Int32 = AllBinary.getXP(layer)
        local yCellPosition::Int32 = AllBinary.getYP(layer) + AllBinary.getHeight(layer)
        return AllBinary.getCellPositionAtXYNoThrow(geographicMapInterfaceArray[Int32(0) + 1], xCellPosition, yCellPosition)
end


function getRightPosition(this::GeographicMapTopViewGameLayerBehavior1, geographicMapInterfaceArray, layer)
        local xCellPosition::Int32 = AllBinary.getXP(layer) + AllBinary.getWidth(layer)
        local yCellPosition::Int32 = AllBinary.getYP(layer) + AllBinary.getHeight(layer)
        return AllBinary.getCellPositionAtXYNoThrow(geographicMapInterfaceArray[Int32(0) + 1], xCellPosition, yCellPosition)
end


function getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this::GeographicMapTopViewGameLayerBehavior1, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        local geographicMapCellPosition = AllBinary.getPosition(this, geographicMapInterfaceArray, layer, x, y)
        if this.previousGeographicMapCellPosition !== geographicMapCellPosition && geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local possibleStepGeographicMapCellPosition = geographicMapCellPosition
            local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterfaceArray[Int32(0) + 1])
            if AllBinary.getColumn(possibleStepGeographicMapCellPosition) > Int32(0) && AllBinary.getRow(possibleStepGeographicMapCellPosition) > Int32(0) && AllBinary.getColumn(possibleStepGeographicMapCellPosition) < AllBinary.getColumns(tiledLayer) && AllBinary.getRow(possibleStepGeographicMapCellPosition) < AllBinary.getRows(tiledLayer)
                AllBinary.getCellTypeAt(this.geographicMapBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                local hasSolidBlock::Bool = AllBinary.hasSolidBlock(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
                if hasSolidBlock
                    AllBinary.setint(AllBinary.getVelocityXBasicDecimalP(velocityProperties), Int32(0))
                    this.previousGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                    return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
                else
                    this.previousGeographicMapCellPosition = possibleStepGeographicMapCellPosition
                    return possibleStepGeographicMapCellPosition
                end
            end
        end
        this.previousGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
        return staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
end


function moveAndLand(this::GeographicMapTopViewGameLayerBehavior1, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if geographicMapCellPosition !== staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local topViewCharacterInterface = ((layer))
            AllBinary.terrainMove(topViewCharacterInterface, geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        else
            nothing
        end
        nothing
end


function move(this::GeographicMapTopViewGameLayerBehavior1, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        local geographicMapCellPosition = AllBinary.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(this, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer, x, y)
        AllBinary.moveAndLand(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition, velocityProperties, layer, x, y)
        if geographicMapCellPosition === staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            return false
        else
            return true
        end
end


function left(this::GeographicMapTopViewGameLayerBehavior1, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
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


function right(this::GeographicMapTopViewGameLayerBehavior1, geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties, layer)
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

