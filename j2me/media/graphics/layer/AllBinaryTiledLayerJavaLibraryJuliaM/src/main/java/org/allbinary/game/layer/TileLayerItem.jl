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
# package org.allbinary.game.layer

# extends ABCustomItem: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TileLayerItem <: JObject
    tiledLayer::Any
    TileLayerItem() = new()
end


function initFieldsTileLayerItem(this::TileLayerItem)
    this.tiledLayer = nothing
    
    nothing
end


function initTileLayerItem(this::TileLayerItem, label, tiledLayer, layout, altText, backgroundBasicColor, foregroundBasicColor)
        initABCustomItem(this, label, backgroundBasicColor, foregroundBasicColor)
        initFieldsTileLayerItem(this)
        this.tiledLayer = tiledLayer
        nothing
end

function newTileLayerItem(label, tiledLayer, layout, altText, backgroundBasicColor, foregroundBasicColor)
    this = TileLayerItem()
    initTileLayerItem(this, label, tiledLayer, layout, altText, backgroundBasicColor, foregroundBasicColor)
    this
end


function setOwner(this::TileLayerItem, owner)
        nothing
        nothing
end


function getMinimumWidth(this::TileLayerItem)
        return AllBinary.getWidth(this.tiledLayer)
end


function getMinimumHeight(this::TileLayerItem)
        return AllBinary.getHeight(this.tiledLayer)
end


function getMinContentHeight(this::TileLayerItem)
        return AllBinary.getHeight(this.tiledLayer)
end


function getMinContentWidth(this::TileLayerItem)
        return AllBinary.getWidth(this.tiledLayer)
end


function getPrefContentHeight(this::TileLayerItem, width)
        return AllBinary.getHeight(this.tiledLayer)
end


function getPrefContentWidth(this::TileLayerItem, height)
        return AllBinary.getWidth(this.tiledLayer)
end


function paintXY(this::TileLayerItem, graphics, x, y)
        AllBinary.setPosition(this.tiledLayer, x, y, AllBinary.getZP(this.tiledLayer))
        AllBinary.paint(this.tiledLayer, graphics)
        nothing
end


function paintUnselected(this::TileLayerItem, graphics, x, y)
        nothing
        nothing
end


function getLabel(this::TileLayerItem)
        return AllBinary.getLabel(this)
end

