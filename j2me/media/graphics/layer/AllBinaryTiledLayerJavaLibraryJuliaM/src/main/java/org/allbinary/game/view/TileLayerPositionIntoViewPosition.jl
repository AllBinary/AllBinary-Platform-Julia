#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.view

# extends ViewPosition: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TileLayerPositionIntoViewPosition <: JObject
    tiledLayer::Any
    TileLayerPositionIntoViewPosition() = new()
end


function initFieldsTileLayerPositionIntoViewPosition(this::TileLayerPositionIntoViewPosition)
    this.tiledLayer = nothing
    this.tiledLayer = AllBinary.getInstance(NullLayer)
    nothing
end


function initTileLayerPositionIntoViewPosition(this::TileLayerPositionIntoViewPosition)
        initViewPosition(this, Int32(0), Int32(0), Int32(0))
        initFieldsTileLayerPositionIntoViewPosition(this)
        nothing
end

function newTileLayerPositionIntoViewPosition()
    this = TileLayerPositionIntoViewPosition()
    initTileLayerPositionIntoViewPosition(this)
    this
end


function getX(this::TileLayerPositionIntoViewPosition)
        return AllBinary.getX(this) - AllBinary.getXP(this.tiledLayer)
end


function getY(this::TileLayerPositionIntoViewPosition)
        return AllBinary.getY(this) - AllBinary.getYP(this.tiledLayer)
end


function getZ(this::TileLayerPositionIntoViewPosition)
        return AllBinary.getZ(this) - AllBinary.getZP(this.tiledLayer)
end


function setTiledLayer(this::TileLayerPositionIntoViewPosition, tiledLayer)
        this.tiledLayer = tiledLayer
        nothing
end

