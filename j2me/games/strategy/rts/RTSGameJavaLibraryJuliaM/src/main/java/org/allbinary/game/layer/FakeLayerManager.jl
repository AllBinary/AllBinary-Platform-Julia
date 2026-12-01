#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

# extends AllBinaryGameLayerManager: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct FakeLayerManager <: JObject
    geographicMapInterfaceArray::Any
    cachedGeographicMapCellTypes::Any
    FakeLayerManager() = new()
end


function initFieldsFakeLayerManager(this::FakeLayerManager)
    this.geographicMapInterfaceArray = nothing
    this.cachedGeographicMapCellTypes = nothing
    this.geographicMapInterfaceArray = staticGet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(BasicGeographicMap)
    this.cachedGeographicMapCellTypes = staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(GeographicMapCellType)
    nothing
end


function initFakeLayerManager(this::FakeLayerManager, gameInfo)
        initAllBinaryGameLayerManager(this, AllBinary.getInstance(BasicColorFactory).BLACK, AllBinary.getInstance(BasicColorFactory).WHITE, gameInfo)
        initFieldsFakeLayerManager(this)
        nothing
end

function newFakeLayerManager(gameInfo)
    this = FakeLayerManager()
    initFakeLayerManager(this, gameInfo)
    this
end


function getGeographicMapInterface(this::FakeLayerManager)
        return this.geographicMapInterfaceArray
end


function setGeographicMapInterface(this::FakeLayerManager, geographicMapInterfaceArray)
        this.geographicMapInterfaceArray = geographicMapInterfaceArray
        this.cachedGeographicMapCellTypes = jNewArray(Any, jArrayLength(this.geographicMapInterfaceArray), nothing)
        nothing
end


function geographicMapCellTypeArray(this::FakeLayerManager)
        return this.cachedGeographicMapCellTypes
end

