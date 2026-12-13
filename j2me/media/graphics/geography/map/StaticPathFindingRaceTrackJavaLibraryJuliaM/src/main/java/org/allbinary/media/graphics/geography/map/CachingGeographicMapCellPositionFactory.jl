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
# java-import org.allbinary.graphics.CellPosition
# java-import org.allbinary.util.ABHashtable

# extends BasicGeographicMapCellPositionFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CachingGeographicMapCellPositionFactory <: JObject
    CachingGeographicMapCellPositionFactory() = new()
end


function initFieldsCachingGeographicMapCellPositionFactory(this::CachingGeographicMapCellPositionFactory)
    nothing
end


function initCachingGeographicMapCellPositionFactory(this::CachingGeographicMapCellPositionFactory, geographicMapInterface::jOverloadType(:BasicGeographicMap))
        jInitBase(:BasicGeographicMapCellPositionFactory, this, geographicMapInterface)
        nothing
end

function newCachingGeographicMapCellPositionFactory(geographicMapInterface::jOverloadType(:BasicGeographicMap))
    initializeJavaClass(CachingGeographicMapCellPositionFactory)
    this = CachingGeographicMapCellPositionFactory()
    initCachingGeographicMapCellPositionFactory(this, geographicMapInterface)
    this
end


function createInstance(this::CachingGeographicMapCellPositionFactory, i_column, i_row, width, height)
        local hashtable = AllBinary.getHashtable(GeographicMapCellPositionFactory)
        local cellPositionKey = AllBinary.toStringColRow(CellPosition, i_column, i_row)
        local cellPositionCanBeNull = AllBinary.get(hashtable, cellPositionKey)
        if cellPositionCanBeNull === nothing
            cellPositionCanBeNull = AllBinary.getInstance(this.geographicMapCellPositionFactoryInterface, this.geographicMapInterface, i_column, i_row, AllBinary.getColumns(this), AllBinary.getRows(this), width, height)
            this.geographicMapCellPositionArray[i_row + 1][i_column + 1] = (cellPositionCanBeNull)
            AllBinary.put(hashtable, cellPositionKey, cellPositionCanBeNull)
        end
        return (cellPositionCanBeNull)
end

