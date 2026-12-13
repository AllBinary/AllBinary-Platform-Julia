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
# java-import org.allbinary.game.layer.AllBinaryTiledLayer
# java-import org.allbinary.layer.Layer
# java-import org.allbinary.layer.NullLayer
# java-import org.allbinary.view.ViewPosition

# extends ViewPosition: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TileLayerPositionIntoViewPosition <: JObject
    tiledLayer_pTileLayerPositionIntoViewPosition::Any
    TileLayerPositionIntoViewPosition() = new(nothing)
end


function initFieldsTileLayerPositionIntoViewPosition(this::TileLayerPositionIntoViewPosition)
    this.tiledLayer_pTileLayerPositionIntoViewPosition = AllBinary.getInstance(NullLayer)
    nothing
end


function initTileLayerPositionIntoViewPosition(this::TileLayerPositionIntoViewPosition)
        jInitBase(:ViewPosition, this, (0 % Int32), (0 % Int32), (0 % Int32))
        initFieldsTileLayerPositionIntoViewPosition(this)
        nothing
end

function newTileLayerPositionIntoViewPosition()
    initializeJavaClass(TileLayerPositionIntoViewPosition)
    this = TileLayerPositionIntoViewPosition()
    initTileLayerPositionIntoViewPosition(this)
    this
end


function getX(this::TileLayerPositionIntoViewPosition)
        return jSuperInvoke(AllBinary.getX, ViewPosition, this) - AllBinary.getXP(this.tiledLayer_pTileLayerPositionIntoViewPosition)
end


function getY(this::TileLayerPositionIntoViewPosition)
        return jSuperInvoke(AllBinary.getY, ViewPosition, this) - AllBinary.getYP(this.tiledLayer_pTileLayerPositionIntoViewPosition)
end


function getZ(this::TileLayerPositionIntoViewPosition)
        return jSuperInvoke(AllBinary.getZ, ViewPosition, this) - AllBinary.getZP(this.tiledLayer_pTileLayerPositionIntoViewPosition)
end


function setTiledLayer(this::TileLayerPositionIntoViewPosition, tiledLayer::jOverloadType(:AllBinaryTiledLayer))
        this.tiledLayer_pTileLayerPositionIntoViewPosition = tiledLayer
        nothing
end

