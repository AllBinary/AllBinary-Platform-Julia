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

# extends Layer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AllBinaryTiledLayer <: JObject
    cellWidth::Int32
    cellHeight::Int32
    halfWidth::Int32
    halfHeight::Int32
    halfCellWidth::Int32
    halfCellHeight::Int32
    dataId::Any
    AllBinaryTiledLayer() = new()
end


function initFieldsAllBinaryTiledLayer(this::AllBinaryTiledLayer)
    this.cellWidth = Int32(0)
    this.cellHeight = Int32(0)
    this.halfWidth = Int32(0)
    this.halfHeight = Int32(0)
    this.halfCellWidth = Int32(0)
    this.halfCellHeight = Int32(0)
    this.dataId = nothing
    
    
    
    
    
    
    
    nothing
end


function initAllBinaryTiledLayer(this::AllBinaryTiledLayer, dataId, width, height, cellWidth, cellHeight)
        initLayer(this, Int32(0), Int32(0))
        initFieldsAllBinaryTiledLayer(this)
        this.dataId = dataId
        AllBinary.setLayerWidth(this, width)
        AllBinary.setLayerHeight(this, height)
        AllBinary.setPosition(this, Int32(0), Int32(0), Int32(0))
        this.cellWidth = cellWidth
        this.cellHeight = cellHeight
        this.halfWidth = (AllBinary.getWidth(this) >> Int32(1))
        this.halfHeight = (AllBinary.getHeight(this) >> Int32(1))
        this.halfCellWidth = (cellWidth >> Int32(1))
        this.halfCellHeight = (cellHeight >> Int32(1))
        nothing
end

function newAllBinaryTiledLayer(dataId, width, height, cellWidth, cellHeight)
    this = AllBinaryTiledLayer()
    initAllBinaryTiledLayer(this, dataId, width, height, cellWidth, cellHeight)
    this
end


function setCells(this::AllBinaryTiledLayer, mapTwoDArray)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "Start: r: ")
        AllBinary.appendint(stringBuffer, jArrayLength(mapTwoDArray))
        AllBinary.append(stringBuffer, " c: ")
        AllBinary.appendint(stringBuffer, jArrayLength(mapTwoDArray[Int32(0) + 1]))
        AllBinary.append(stringBuffer, " rows: ")
        AllBinary.appendint(stringBuffer, AllBinary.getRows(this))
        AllBinary.append(stringBuffer, " columns: ")
        AllBinary.appendint(stringBuffer, AllBinary.getColumns(this))
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, "setCells")
        local rows::Int32 = AllBinary.getRows(this)
        local columns::Int32 = AllBinary.getColumns(this)
        let
            local col::Int32 = Int32(0)
            while col < columns
            try
            let
                local row::Int32 = Int32(0)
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
            local col::Int32 = Int32(0)
            while col < columns
            try
            let
                local row::Int32 = Int32(0)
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
        return jClassName(this)
end


function paint(this::AllBinaryTiledLayer, graphics)
        nothing
        nothing
end


function paintThreed(this::AllBinaryTiledLayer, graphics)
        nothing
        nothing
end


function getX2(this::AllBinaryTiledLayer)
        return this.x + AllBinary.getWidth(this)
end


function getY2(this::AllBinaryTiledLayer)
        return this.y + AllBinary.getHeight(this)
end


function getZ2(this::AllBinaryTiledLayer)
        return (((this.z + AllBinary.getDepth(this))) % Int32)
end


function getCellWidth(this::AllBinaryTiledLayer)
        return this.cellWidth
end


function getCellHeight(this::AllBinaryTiledLayer)
        return this.cellHeight
end


function getCell(this::AllBinaryTiledLayer, col, row)
        return -Int32(1)
end


function getColumns(this::AllBinaryTiledLayer)
        return -Int32(1)
end


function getRows(this::AllBinaryTiledLayer)
        return -Int32(1)
end


function setCell(this::AllBinaryTiledLayer, col, row, tileIndex)
        nothing
        nothing
end


function getHalfWidth(this::AllBinaryTiledLayer)
        return this.halfWidth
end


function getHalfHeight(this::AllBinaryTiledLayer)
        return this.halfHeight
end


function getDataId(this::AllBinaryTiledLayer)
        return this.dataId
end


function getHalfCellWidth(this::AllBinaryTiledLayer)
        return this.halfCellWidth
end


function getHalfCellHeight(this::AllBinaryTiledLayer)
        return this.halfCellHeight
end


function isOnTileLayer(this::AllBinaryTiledLayer, column, row)
        if AllBinary.getColumns(this) > column && AllBinary.getRows(this) > row && row >= Int32(0) && column >= Int32(0)
            return true
        else
            return false
        end
end


function getAnimatedTile(this::AllBinaryTiledLayer, animationTileIndex)
        return animationTileIndex
end

