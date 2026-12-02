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
# package org.allbinary.graphics
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonStrings

mutable struct CellPositionFactory <: JObject
    logUtil::Any
    NONE::Any
    cellPositionArray::Any
    columns::Int32
    rows::Int32
    CellPositionFactory() = new(nothing, nothing, nothing, Int32(0), Int32(0))
end

const CellPositionFactory_SINGLETONValue = Ref{Any}(nothing)
const CellPositionFactory_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{CellPositionFactory})
    if !CellPositionFactory_SINGLETONSet[]
        CellPositionFactory_SINGLETONSet[] = true
        CellPositionFactory_SINGLETONValue[] = AllBinary.newCellPositionFactory()
    end
    CellPositionFactory_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{CellPositionFactory}, value)
    CellPositionFactory_SINGLETONSet[] = true
    CellPositionFactory_SINGLETONValue[] = value
end

function initFieldsCellPositionFactory(this::CellPositionFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.NONE = AllBinary.newCellPosition(-(1 % Int32), -(1 % Int32), -(1 % Int32), -(1 % Int32))
    this.cellPositionArray = jNewArrayOf(Vector{Any}, (0 % Int32), () -> jNewArray(Any, (0 % Int32), nothing))
    
    
    nothing
end


function getInstance(::Type{CellPositionFactory})
        return staticGet_SINGLETON(CellPositionFactory)
end


function initCellPositionFactory(this::CellPositionFactory)
        initFieldsCellPositionFactory(this)
        nothing
        nothing
end

function newCellPositionFactory()
    initializeJavaClass(CellPositionFactory)
    this = CellPositionFactory()
    initCellPositionFactory(this)
    this
end


function init(this::CellPositionFactory, columns, rows)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, "Init: columns: ")
        AllBinary.appendint(stringBuffer, columns)
        AllBinary.append(stringBuffer, " rows: ")
        AllBinary.appendint(stringBuffer, rows)
        AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), this, commonStrings.INIT)
        this.cellPositionArray = jNewArrayOf(Vector{Any}, columns, () -> jNewArray(Any, rows, nothing))
        this.columns = columns
        this.rows = rows
        let
            local column::Int32 = (0 % Int32)
            while column < columns
            try
            let
                local row::Int32 = (0 % Int32)
                while row < rows
                try
                AllBinary.createInstance(this, column, row)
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


function getInstanceColRow(this::CellPositionFactory, i_column, i_row)
        try
            return this.cellPositionArray[i_column + 1][i_row + 1]
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), "columns: "), AllBinary.getColumns(this)), " rows: "), AllBinary.getRows(this)), " col: "), i_column), " row: "), i_row)), this, commonStrings.GET_INSTANCE, e)
            return this.NONE
        end
end


function createInstance(this::CellPositionFactory, i_column, i_row)
        local cellPositionCanBeNull = this.cellPositionArray[i_column + 1][i_row + 1]
        if cellPositionCanBeNull === nothing
            cellPositionCanBeNull = AllBinary.newCellPosition(i_column, i_row, this.columns, this.rows)
            this.cellPositionArray[i_column + 1][i_row + 1] = cellPositionCanBeNull
        end
        return cellPositionCanBeNull
end


function getColumns(this::CellPositionFactory)
        return this.columns
end


function getRows(this::CellPositionFactory)
        return this.rows
end

