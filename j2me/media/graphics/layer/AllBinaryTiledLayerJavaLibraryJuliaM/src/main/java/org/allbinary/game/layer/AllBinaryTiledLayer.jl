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
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.graphics.paint.PaintableInterface
# java-import org.allbinary.layer.Layer
# java-import org.allbinary.layer.NamedInterface
# java-import org.allbinary.string.CommonStrings
# java-interfaces AllBinaryTiledLayer NamedInterface PaintableInterface

# extends Layer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AllBinaryTiledLayer <: JObject
    cellWidth_pAllBinaryTiledLayer::Int32
    cellHeight_pAllBinaryTiledLayer::Int32
    halfWidth_pAllBinaryTiledLayer::Int32
    halfHeight_pAllBinaryTiledLayer::Int32
    halfCellWidth_pAllBinaryTiledLayer::Int32
    halfCellHeight_pAllBinaryTiledLayer::Int32
    dataId_pAllBinaryTiledLayer::Any
    AllBinaryTiledLayer() = new(Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), Int32(0), nothing)
end


function initFieldsAllBinaryTiledLayer(this::AllBinaryTiledLayer)
    
    
    
    
    
    
    
    nothing
end


function initAllBinaryTiledLayer(this::AllBinaryTiledLayer, dataId::jOverloadType(:Integer), width, height, cellWidth, cellHeight)
        jInitBase(:Layer, this, (0 % Int32), (0 % Int32))
        initFieldsAllBinaryTiledLayer(this)
        this.dataId_pAllBinaryTiledLayer = dataId
        AllBinary.setLayerWidth(this, width)
        AllBinary.setLayerHeight(this, height)
        jSuperInvoke(AllBinary.setPosition, Layer, this, (0 % Int32), (0 % Int32), (0 % Int32))
        this.cellWidth_pAllBinaryTiledLayer = cellWidth
        this.cellHeight_pAllBinaryTiledLayer = cellHeight
        this.halfWidth_pAllBinaryTiledLayer = (AllBinary.getWidth(this) >> (1 % Int32))
        this.halfHeight_pAllBinaryTiledLayer = (AllBinary.getHeight(this) >> (1 % Int32))
        this.halfCellWidth_pAllBinaryTiledLayer = (cellWidth >> (1 % Int32))
        this.halfCellHeight_pAllBinaryTiledLayer = (cellHeight >> (1 % Int32))
        nothing
end

function newAllBinaryTiledLayer(dataId::jOverloadType(:Integer), width, height, cellWidth, cellHeight)
    initializeJavaClass(AllBinaryTiledLayer)
    this = AllBinaryTiledLayer()
    initAllBinaryTiledLayer(this, dataId, width, height, cellWidth, cellHeight)
    this
end


function setCells(this::AllBinaryTiledLayer, mapTwoDArray)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "Start: r: ")
        AllBinary.appendint(stringBuffer, jArrayLength(mapTwoDArray))
        AllBinary.append(stringBuffer, " c: ")
        AllBinary.appendint(stringBuffer, jArrayLength(mapTwoDArray[(0 % Int32) + 1]))
        AllBinary.append(stringBuffer, " rows: ")
        AllBinary.appendint(stringBuffer, AllBinary.getRows(this))
        AllBinary.append(stringBuffer, " columns: ")
        AllBinary.appendint(stringBuffer, AllBinary.getColumns(this))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "setCells")
        local rows::Int32 = AllBinary.getRows(this)
        local columns::Int32 = AllBinary.getColumns(this)
        let
            local col::Int32 = (0 % Int32)
            while col < columns
            try
            let
                local row::Int32 = (0 % Int32)
                while row < rows
                try
                AllBinary.setCell(this, col, row, mapTwoDArray[row + 1][col + 1])
                finally
                    row += Int32(1)
                end
                end
            end
            finally
                col += Int32(1)
            end
            end
        end
        nothing
end


function updateCells(this::AllBinaryTiledLayer, mapTwoDArray, fromTileId, toTileId)
        local rows::Int32 = AllBinary.getRows(this)
        local columns::Int32 = AllBinary.getColumns(this)
        let
            local col::Int32 = (0 % Int32)
            while col < columns
            try
            let
                local row::Int32 = (0 % Int32)
                while row < rows
                try
                if fromTileId == mapTwoDArray[row + 1][col + 1]
                    mapTwoDArray[row + 1][col + 1] = toTileId
                    AllBinary.setCell(this, col, row, mapTwoDArray[row + 1][col + 1])
                end
                finally
                    row += Int32(1)
                end
                end
            end
            finally
                col += Int32(1)
            end
            end
        end
        nothing
end


function getName(this::AllBinaryTiledLayer)
        return getName(getClass(this))
end


function paint(this::AllBinaryTiledLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function paintThreed(this::AllBinaryTiledLayer, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function getX2(this::AllBinaryTiledLayer)
        return jAdd(this.x, AllBinary.getWidth(this))
end


function getY2(this::AllBinaryTiledLayer)
        return jAdd(this.y, AllBinary.getHeight(this))
end


function getZ2(this::AllBinaryTiledLayer)
        return jNarrow(Int32, (jAdd(this.z, AllBinary.getDepth(this))))
end


function getCellWidth(this::AllBinaryTiledLayer)
        return this.cellWidth_pAllBinaryTiledLayer
end


function getCellHeight(this::AllBinaryTiledLayer)
        return this.cellHeight_pAllBinaryTiledLayer
end


function getCell(this::AllBinaryTiledLayer, col, row)
        return -(1 % Int32)
end


function getColumns(this::AllBinaryTiledLayer)
        return -(1 % Int32)
end


function getRows(this::AllBinaryTiledLayer)
        return -(1 % Int32)
end


function setCell(this::AllBinaryTiledLayer, col, row, tileIndex)
        nothing
        nothing
end


function getHalfWidth(this::AllBinaryTiledLayer)
        return this.halfWidth_pAllBinaryTiledLayer
end


function getHalfHeight(this::AllBinaryTiledLayer)
        return this.halfHeight_pAllBinaryTiledLayer
end


function getDataId(this::AllBinaryTiledLayer)
        return this.dataId_pAllBinaryTiledLayer
end


function getHalfCellWidth(this::AllBinaryTiledLayer)
        return this.halfCellWidth_pAllBinaryTiledLayer
end


function getHalfCellHeight(this::AllBinaryTiledLayer)
        return this.halfCellHeight_pAllBinaryTiledLayer
end


function isOnTileLayer(this::AllBinaryTiledLayer, column, row)
        if AllBinary.getColumns(this) > column && AllBinary.getRows(this) > row && row >= (0 % Int32) && column >= (0 % Int32)
            return true
        else
            return false
        end
end


function getAnimatedTile(this::AllBinaryTiledLayer, animationTileIndex)
        return animationTileIndex
end

