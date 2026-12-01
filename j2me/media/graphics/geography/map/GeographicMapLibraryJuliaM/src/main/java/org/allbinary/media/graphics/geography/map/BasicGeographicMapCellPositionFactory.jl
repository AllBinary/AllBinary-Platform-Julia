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
# package org.allbinary.media.graphics.geography.map

mutable struct BasicGeographicMapCellPositionFactory <: JObject
    logUtil::Any
    geographicMapCellPositionArray::Any
    geographicMapInterface::Any
    geographicMapCellPositionFactoryInterface::Any
    columns::Int32
    rows::Int32
    tiledLayer::Any
    BasicGeographicMapCellPositionFactory() = new()
end


function initFieldsBasicGeographicMapCellPositionFactory(this::BasicGeographicMapCellPositionFactory)
    this.logUtil = nothing
    this.geographicMapCellPositionArray = nothing
    this.geographicMapInterface = nothing
    this.geographicMapCellPositionFactoryInterface = nothing
    this.columns = Int32(0)
    this.rows = Int32(0)
    this.tiledLayer = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    
    
    
    
    nothing
end


function initBasicGeographicMapCellPositionFactory(this::BasicGeographicMapCellPositionFactory, geographicMapInterface)
        initFieldsBasicGeographicMapCellPositionFactory(this)
        this.geographicMapInterface = geographicMapInterface
        this.geographicMapCellPositionFactoryInterface = AllBinary.getGeographicMapCellPositionFactoryInterface(this.geographicMapInterface)
        this.tiledLayer = AllBinary.getAllBinaryTiledLayer(this.geographicMapInterface)
        this.columns = AllBinary.getColumns(this.tiledLayer)
        this.rows = AllBinary.getRows(this.tiledLayer)
        this.geographicMapCellPositionArray = jNewArrayOf(Vector{Any}, this.rows, () -> jNewArray(Any, this.columns, nothing))
        AllBinary.init(this)
        nothing
end

function newBasicGeographicMapCellPositionFactory(geographicMapInterface)
    this = BasicGeographicMapCellPositionFactory()
    initBasicGeographicMapCellPositionFactory(this, geographicMapInterface)
    this
end


function init(this::BasicGeographicMapCellPositionFactory)
        local tiledLayer = this.tiledLayer
        local columns::Int32 = AllBinary.getColumns(this)
        local rows::Int32 = AllBinary.getRows(this)
        local width::Int32 = AllBinary.getCellWidth(tiledLayer)
        local height::Int32 = AllBinary.getCellHeight(tiledLayer)
        let
            local column::Int32 = Int32(0)
            while column < columns
            try
            let
                local row::Int32 = Int32(0)
                while row < rows
                try
                AllBinary.createInstance(this, column, row, width, height)
                finally
                    row += Int32(1)
                end
                end
            end
            finally
                column += Int32(1)
            end
            end
        end
        nothing
end


function visit(this::BasicGeographicMapCellPositionFactory, geographicMapCelPositionFactoryInitVisitorInterface)
        local tiledLayer = this.tiledLayer
        local columns::Int32 = AllBinary.getColumns(this)
        local rows::Int32 = AllBinary.getRows(this)
        try
            local cellPosition = nothing
            let
                local column::Int32 = Int32(0)
                while column < columns
                try
                let
                    local row::Int32 = Int32(0)
                    while row < rows
                    try
                    cellPosition = AllBinary.getAt(this, column, row)
                    AllBinary.visit(geographicMapCelPositionFactoryInitVisitorInterface, tiledLayer, cellPosition)
                    finally
                        row += Int32(1)
                    end
                    end
                end
                finally
                    column += Int32(1)
                end
                end
            end
        catch e
            local commonSeps = AllBinary.getInstance(CommonSeps)
            AllBinary.put(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.append(AllBinary.appendint(AllBinary.append(newStringMaker(), commonSeps.BRACKET_OPEN), rows), commonSeps.BRACKET_CLOSE), commonSeps.BRACKET_OPEN), columns), commonSeps.BRACKET_CLOSE)), this, "visit", e)
            throw(e)
        end
        nothing
end


function getAt(this::BasicGeographicMapCellPositionFactory, i_column, i_row)
        return this.geographicMapCellPositionArray[i_row + 1][i_column + 1]
end


function getInstance(this::BasicGeographicMapCellPositionFactory, anotherMapGeographicMapCellPosition)
        return AllBinary.getAt(this, AllBinary.getColumn(anotherMapGeographicMapCellPosition), AllBinary.getRow(anotherMapGeographicMapCellPosition))
end


function createInstance(this::BasicGeographicMapCellPositionFactory, i_column, i_row, width, height)
        local cellPositionCanBeNull = this.geographicMapCellPositionArray[i_row + 1][i_column + 1]
        if cellPositionCanBeNull === nothing
            cellPositionCanBeNull = AllBinary.getInstance(this.geographicMapCellPositionFactoryInterface, this.geographicMapInterface, i_column, i_row, this.columns, this.rows, width, height)
            this.geographicMapCellPositionArray[i_row + 1][i_column + 1] = (cellPositionCanBeNull)
        end
        return (cellPositionCanBeNull)
end


function getColumns(this::BasicGeographicMapCellPositionFactory)
        return this.columns
end


function getRows(this::BasicGeographicMapCellPositionFactory)
        return this.rows
end

