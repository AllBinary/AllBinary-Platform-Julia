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

# extends GeographicMapCellPositionBaseFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapCellPositionFactory <: JObject
    logUtil::Any
    GeographicMapCellPositionFactory() = new()
end

const GeographicMapCellPositionFactory_hashtableValue = Ref{Any}(nothing)
const GeographicMapCellPositionFactory_hashtableSet = Ref(false)
function staticGet_hashtable(::Type{GeographicMapCellPositionFactory})
    if !GeographicMapCellPositionFactory_hashtableSet[]
        GeographicMapCellPositionFactory_hashtableSet[] = true
        GeographicMapCellPositionFactory_hashtableValue[] = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    end
    GeographicMapCellPositionFactory_hashtableValue[]
end
function staticSet_hashtable(::Type{GeographicMapCellPositionFactory}, value)
    GeographicMapCellPositionFactory_hashtableSet[] = true
    GeographicMapCellPositionFactory_hashtableValue[] = value
end

function initFieldsGeographicMapCellPositionFactory(this::GeographicMapCellPositionFactory)
    this.logUtil = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end

function initGeographicMapCellPositionFactory(this::GeographicMapCellPositionFactory)
    initGeographicMapCellPositionBaseFactory(this)
    initFieldsGeographicMapCellPositionFactory(this)
end

function newGeographicMapCellPositionFactory()
    this = GeographicMapCellPositionFactory()
    initGeographicMapCellPositionFactory(this)
    this
end


function getInstance(this::GeographicMapCellPositionFactory, geographicMapInterface)
        local commonStrings = AllBinary.getInstance(CommonStrings)
        local allBinaryTiledLayer = AllBinary.getAllBinaryTiledLayer(geographicMapInterface)
        local geographicMapCellPositionFactoryCanBeNull = AllBinary.get(staticGet_hashtable(GeographicMapCellPositionFactory), AllBinary.getDataId(allBinaryTiledLayer))
        if geographicMapCellPositionFactoryCanBeNull === nothing
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(newStringMaker(), "Creating GeographicMapCellPositionFactory for TileLayer: "), ((AllBinary.intValue(AllBinary.getDataId(allBinaryTiledLayer))) % Int32))), this, commonStrings.GET_INSTANCE)
            geographicMapCellPositionFactoryCanBeNull = newBasicGeographicMapCellPositionFactory(geographicMapInterface)
            AllBinary.put(staticGet_hashtable(GeographicMapCellPositionFactory), AllBinary.getDataId(allBinaryTiledLayer), geographicMapCellPositionFactoryCanBeNull)
            return (geographicMapCellPositionFactoryCanBeNull)
        else
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(newStringMaker(), "Reusing GeographicMapCellPositionFactory for TileLayer: "), ((AllBinary.intValue(AllBinary.getDataId(allBinaryTiledLayer))) % Int32))), this, commonStrings.GET_INSTANCE)
            return (geographicMapCellPositionFactoryCanBeNull)
        end
end


function getHashtable(::Type{GeographicMapCellPositionFactory})
        return staticGet_hashtable(GeographicMapCellPositionFactory)
end

