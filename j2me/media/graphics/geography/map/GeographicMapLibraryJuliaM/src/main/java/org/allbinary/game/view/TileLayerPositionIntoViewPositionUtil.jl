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
# java-import org.allbinary.game.view.TileLayerPositionIntoViewPosition
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface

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


function init(::Type{TileLayerPositionIntoViewPositionUtil}, gameCanvasInterface::jOverloadType(:AllBinaryGameCanvas), viewPosition::jOverloadType(:TileLayerPositionIntoViewPosition))
        local geographicMapCompositeInterface = (AllBinary.getLayerManager(gameCanvasInterface))
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
        local tiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        AllBinary.setTiledLayer(viewPosition, tiledLayer)
        nothing
end

