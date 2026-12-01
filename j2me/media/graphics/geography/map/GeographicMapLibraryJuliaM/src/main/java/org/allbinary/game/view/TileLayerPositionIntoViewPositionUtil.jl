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
# package org.allbinary.game.view

mutable struct TileLayerPositionIntoViewPositionUtil <: JObject
    TileLayerPositionIntoViewPositionUtil() = new()
end


function initFieldsTileLayerPositionIntoViewPositionUtil(this::TileLayerPositionIntoViewPositionUtil)
    nothing
end

function initTileLayerPositionIntoViewPositionUtil(this::TileLayerPositionIntoViewPositionUtil)
    initFieldsTileLayerPositionIntoViewPositionUtil(this)
end

function newTileLayerPositionIntoViewPositionUtil()
    this = TileLayerPositionIntoViewPositionUtil()
    initTileLayerPositionIntoViewPositionUtil(this)
    this
end


function init(::Type{TileLayerPositionIntoViewPositionUtil}, gameCanvasInterface, viewPosition)
        local geographicMapCompositeInterface = (AllBinary.getLayerManager(gameCanvasInterface))
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[Int32(0) + 1]
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        AllBinary.setTiledLayer(viewPosition, tiledLayer)
        nothing
end

