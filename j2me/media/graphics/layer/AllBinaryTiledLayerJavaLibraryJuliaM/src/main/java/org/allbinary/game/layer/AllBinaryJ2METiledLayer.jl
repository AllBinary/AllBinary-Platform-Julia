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
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.game.TiledLayer
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.logic.string.StringMaker

# extends AllBinaryTiledLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AllBinaryJ2METiledLayer <: JObject
    tiledLayerP::Any
    debugColor::Int32
    font2::Any
    AllBinaryJ2METiledLayer() = new(nothing, Int32(0), nothing)
end


function initFieldsAllBinaryJ2METiledLayer(this::AllBinaryJ2METiledLayer)
    
    
    this.font2 = AllBinary.getFont(Font, staticGet_FACE_SYSTEM(Font), staticGet_STYLE_PLAIN(Font), (4 % Int32))
    nothing
end


function initAllBinaryJ2METiledLayer(this::AllBinaryJ2METiledLayer, dataId::jOverloadType(:Integer), tiledLayer::jOverloadType(:TiledLayer), mapTwoDArray, debugColor)
        jInitBase(:AllBinaryTiledLayer, this, dataId, AllBinary.getWidth(tiledLayer), AllBinary.getHeight(tiledLayer), AllBinary.getCellWidth(tiledLayer), AllBinary.getCellHeight(tiledLayer))
        initFieldsAllBinaryJ2METiledLayer(this)
        this.tiledLayerP = tiledLayer
        this.debugColor = debugColor
        AllBinary.setCells(this, mapTwoDArray)
        nothing
end

function newAllBinaryJ2METiledLayer(dataId::jOverloadType(:Integer), tiledLayer::jOverloadType(:TiledLayer), mapTwoDArray, debugColor)
    initializeJavaClass(AllBinaryJ2METiledLayer)
    this = AllBinaryJ2METiledLayer()
    initAllBinaryJ2METiledLayer(this, dataId, tiledLayer, mapTwoDArray, debugColor)
    this
end


function paint(this::AllBinaryJ2METiledLayer, graphics::jOverloadType(:Graphics))
        AllBinary.paint(this.tiledLayerP, graphics)
        nothing
end


function paintDebug(this::AllBinaryJ2METiledLayer, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        AllBinary.setFont(graphics, this.font2)
        AllBinary.setColor(graphics, this.debugColor)
        local x::Int32 = AllBinary.getX(this.tiledLayerP)
        local y::Int32 = AllBinary.getY(this.tiledLayerP)
        local firstColumn::Int32 = (0 % Int32)
        local firstRow::Int32 = (0 % Int32)
        local totalColumns::Int32 = AllBinary.getColumns(this.tiledLayerP)
        local totalRows::Int32 = AllBinary.getRows(this.tiledLayerP)
        local x0::Int32 = x
        local tile::Int32 = (0 % Int32)
        local tileHeight::Int32 = AllBinary.getCellHeight(this.tiledLayerP)
        local tileWidth::Int32 = AllBinary.getCellWidth(this.tiledLayerP)
        local commonSeps = AllBinary.getInstance(CommonSeps)
        local stringMaker = AllBinary.newStringMaker()
        let
            local rowIndex::Int32 = firstRow
            while rowIndex < totalRows
            try
            x = x0
            let
                local columnIndex::Int32 = firstColumn
                while columnIndex < totalColumns
                try
                tile = AllBinary.getCell(this.tiledLayerP, columnIndex, rowIndex)
                if tile < (0 % Int32)
                    tile = AllBinary.getAnimatedTile(this.tiledLayerP, tile)
                end
                if tile == (0 % Int32)
                    continue
                end
                tile -= Int32(1)
                AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
                AllBinary.drawString(graphics, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.appendint(stringMaker, columnIndex), commonSeps.COMMA), rowIndex), commonSeps.COLON), tile)), x + (5 % Int32), y + (10 % Int32), (0 % Int32))
                finally
                    columnIndex += Int32(1)
                    x += tileWidth
                end
                end
            end
            finally
                rowIndex += Int32(1)
                y += tileHeight
            end
            end
        end
        AllBinary.setFont(graphics, font)
        nothing
end


function moveDXY(this::AllBinaryJ2METiledLayer, dx, dy)
        AllBinary.move(this.tiledLayerP, dx, dy)
        jSuperInvoke(AllBinary.moveDXY, AllBinaryTiledLayer, this, -dx, -dy)
        nothing
end


function setPosition(this::AllBinaryJ2METiledLayer, x, y, z)
        AllBinary.setPosition(this.tiledLayerP, x, y)
        jSuperInvoke(AllBinary.setPosition, AllBinaryTiledLayer, this, -x, -y, z)
        nothing
end


function getTiledLayer(this::AllBinaryJ2METiledLayer)
        return this.tiledLayerP
end


function getCellWidth(this::AllBinaryJ2METiledLayer)
        return AllBinary.getCellWidth(this.tiledLayerP)
end


function getCellHeight(this::AllBinaryJ2METiledLayer)
        return AllBinary.getCellHeight(this.tiledLayerP)
end


function getCell(this::AllBinaryJ2METiledLayer, col, row)
        return AllBinary.getCell(this.tiledLayerP, col, row)
end


function getColumns(this::AllBinaryJ2METiledLayer)
        return AllBinary.getColumns(this.tiledLayerP)
end


function getRows(this::AllBinaryJ2METiledLayer)
        return AllBinary.getRows(this.tiledLayerP)
end


function setCell(this::AllBinaryJ2METiledLayer, col, row, index)
        AllBinary.setCell(this.tiledLayerP, col, row, index)
        nothing
end


function getAnimatedTile(this::AllBinaryJ2METiledLayer, animationTileIndex)
        return AllBinary.getAnimatedTile(this.tiledLayerP, animationTileIndex)
end

