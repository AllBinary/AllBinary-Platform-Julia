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
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Screen
# java-import org.allbinary.graphics.form.item.ABCustomItem
# java-import org.allbinary.graphics.form.item.ABCustomItemInterface
# java-import org.allbinary.graphics.color.BasicColor
# java-interfaces TileLayerItem ABCustomItemInterface

# extends ABCustomItem: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TileLayerItem <: JObject
    tiledLayer_pTileLayerItem::Any
    TileLayerItem() = new(nothing)
end


function initFieldsTileLayerItem(this::TileLayerItem)
    
    nothing
end


function initTileLayerItem(this::TileLayerItem, label, tiledLayer::jOverloadType(:AllBinaryTiledLayer), layout, altText, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:ABCustomItem, this, label, backgroundBasicColor, foregroundBasicColor)
        initFieldsTileLayerItem(this)
        this.tiledLayer_pTileLayerItem = tiledLayer
        nothing
end

function newTileLayerItem(label, tiledLayer::jOverloadType(:AllBinaryTiledLayer), layout, altText, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(TileLayerItem)
    this = TileLayerItem()
    initTileLayerItem(this, label, tiledLayer, layout, altText, backgroundBasicColor, foregroundBasicColor)
    this
end


function setOwner(this::TileLayerItem, owner::jOverloadType(:Screen))
        nothing
        nothing
end


function getMinimumWidth(this::TileLayerItem)
        return AllBinary.getWidth(this.tiledLayer_pTileLayerItem)
end


function getMinimumHeight(this::TileLayerItem)
        return AllBinary.getHeight(this.tiledLayer_pTileLayerItem)
end


function getMinContentHeight(this::TileLayerItem)
        return AllBinary.getHeight(this.tiledLayer_pTileLayerItem)
end


function getMinContentWidth(this::TileLayerItem)
        return AllBinary.getWidth(this.tiledLayer_pTileLayerItem)
end


function getPrefContentHeight(this::TileLayerItem, width)
        return AllBinary.getHeight(this.tiledLayer_pTileLayerItem)
end


function getPrefContentWidth(this::TileLayerItem, height)
        return AllBinary.getWidth(this.tiledLayer_pTileLayerItem)
end


function paintXY(this::TileLayerItem, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.setPosition(this.tiledLayer_pTileLayerItem, x, y, AllBinary.getZP(this.tiledLayer_pTileLayerItem))
        AllBinary.paint(this.tiledLayer_pTileLayerItem, graphics)
        nothing
end


function paintUnselected(this::TileLayerItem, graphics::jOverloadType(:Graphics), x, y)
        nothing
        nothing
end


function getLabel(this::TileLayerItem)
        return jSuperInvoke(AllBinary.getLabel, ABCustomItem, this)
end

