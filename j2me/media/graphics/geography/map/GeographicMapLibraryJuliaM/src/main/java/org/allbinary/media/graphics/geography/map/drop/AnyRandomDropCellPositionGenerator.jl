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
# package org.allbinary.media.graphics.geography.map.drop
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.game.rand.MyRandomFactory
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap

# extends BaseDropCellPositionGenerator: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AnyRandomDropCellPositionGenerator <: JObject
    list::Any
    geographicMapInterface::Any
    AnyRandomDropCellPositionGenerator() = new(nothing, nothing)
end


function initFieldsAnyRandomDropCellPositionGenerator(this::AnyRandomDropCellPositionGenerator)
    this.list = AllBinary.newBasicArrayListD()
    this.geographicMapInterface = AllBinary.getInstance(NullUtil).NULL_OBJECT
    nothing
end

function initAnyRandomDropCellPositionGenerator(this::AnyRandomDropCellPositionGenerator)
    jInitBase(:BaseDropCellPositionGenerator, this)
    initFieldsAnyRandomDropCellPositionGenerator(this)
end

function newAnyRandomDropCellPositionGenerator()
    this = AnyRandomDropCellPositionGenerator()
    initAnyRandomDropCellPositionGenerator(this)
    this
end


function update(this::AnyRandomDropCellPositionGenerator, allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager), geographicMapInterface::jOverloadType(:BasicGeographicMap))
        this.geographicMapInterface = geographicMapInterface
        local basicGeographicMapCellPositionFactory = AllBinary.getGeographicMapCellPositionFactory(geographicMapInterface)
        local randomFactory = AllBinary.getInstance(MyRandomFactory)
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local total::Int32 = AllBinary.getColumns(tiledLayer) * AllBinary.getRows(tiledLayer)
        local randomColumn::Int32 = Int32(0)
        local randomRow::Int32 = Int32(0)
        local geographicMapCellPosition = nothing
        let
            local index::Int32 = total
            while (index -= Int32(1)) >= (0 % Int32)
            try
            randomColumn = AllBinary.getAbsoluteNextInt(randomFactory, AllBinary.getColumns(tiledLayer))
            randomRow = AllBinary.getAbsoluteNextInt(randomFactory, AllBinary.getRows(tiledLayer))
            geographicMapCellPosition = AllBinary.getAt(basicGeographicMapCellPositionFactory, randomColumn, randomRow)
            if AllBinary.isDropAllowedAt(this, geographicMapCellPosition)
                AllBinary.add(this.list, geographicMapCellPosition)
            end
            finally
            end
            end
        end
        nothing
end


function processTick(this::AnyRandomDropCellPositionGenerator, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        nothing
        nothing
end

