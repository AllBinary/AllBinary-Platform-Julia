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

# extends TopViewCharacterBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NonPlayerTopViewCharacterBehavior <: JObject
    geographicMapBehavior::Any
    CLIFF::Any
    NonPlayerTopViewCharacterBehavior() = new()
end


function initFieldsNonPlayerTopViewCharacterBehavior(this::NonPlayerTopViewCharacterBehavior)
    this.geographicMapBehavior = nothing
    this.CLIFF = nothing
    this.geographicMapBehavior = newMultiGeographicMapBehavior()
    this.CLIFF = newBasicTerrainInfo(AllBinary.getInstance(AngleFactory).DOWN)
    nothing
end

function initNonPlayerTopViewCharacterBehavior(this::NonPlayerTopViewCharacterBehavior)
    initTopViewCharacterBehavior(this)
    initFieldsNonPlayerTopViewCharacterBehavior(this)
end

function newNonPlayerTopViewCharacterBehavior()
    this = NonPlayerTopViewCharacterBehavior()
    initNonPlayerTopViewCharacterBehavior(this)
    this
end


function terrainEvent(this::NonPlayerTopViewCharacterBehavior, layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition)
        local maxColumns::Int32 = AllBinary.getColumns(AllBinary.getAllBinaryTiledLayer(geographicMapInterfaceArray[Int32(0) + 1]))
        if AllBinary.getColumn(geographicMapCellPosition) > Int32(0) && AllBinary.getColumn(geographicMapCellPosition) < maxColumns
            local nextTerrainGeographicMapCellPosition = staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION(SimpleGeographicMapCellPositionFactory)
            local geographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterfaceArray[Int32(0) + 1])
            if direction === AllBinary.getInstance(DirectionFactory).LEFT
                nextTerrainGeographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, AllBinary.getColumn(geographicMapCellPosition) - Int32(1), AllBinary.getRow(geographicMapCellPosition))
            elseif direction === AllBinary.getInstance(DirectionFactory).RIGHT
                nextTerrainGeographicMapCellPosition = AllBinary.getAt(geographicMapCellPositionFactory, AllBinary.getColumn(geographicMapCellPosition) + Int32(1), AllBinary.getRow(geographicMapCellPosition))
            end
            AllBinary.getCellTypeAt(this.geographicMapBehavior, geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition)
            local hasSolidBlock::Bool = AllBinary.hasSolidBlock(this, geographicMapInterfaceArray, geographicMapCellTypeArray)
            if !hasSolidBlock
                local terrainEvent = AllBinary.getNext(AllBinary.getInstance(TerrainEventCircularStaticPool), this.CLIFF)
                AllBinary.fireEvent(AllBinary.getInstance(TerrainEventHandler, layer), terrainEvent)
            end
        end
        nothing
end


function terrainMove(this::NonPlayerTopViewCharacterBehavior, layer, geographicMapInterfaceArray, x, y)
        AllBinary.moveDXY(layer, x, y)
        nothing
end

