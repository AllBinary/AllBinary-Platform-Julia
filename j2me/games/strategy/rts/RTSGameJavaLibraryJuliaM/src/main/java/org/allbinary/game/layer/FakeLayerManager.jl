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
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCellType
# java-import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface
# java-interfaces FakeLayerManager GeographicMapCompositeInterface

# extends AllBinaryGameLayerManager: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct FakeLayerManager <: JObject
    geographicMapInterfaceArray_pFakeLayerManager::Any
    cachedGeographicMapCellTypes_pFakeLayerManager::Any
    FakeLayerManager() = new(nothing, nothing)
end


function initFieldsFakeLayerManager(this::FakeLayerManager)
    this.geographicMapInterfaceArray_pFakeLayerManager = staticGet_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY(BasicGeographicMap)
    this.cachedGeographicMapCellTypes_pFakeLayerManager = staticGet_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY(GeographicMapCellType)
    nothing
end


function initFakeLayerManager(this::FakeLayerManager, gameInfo::jOverloadType(:GameInfo))
        jInitBase(:AllBinaryGameLayerManager, this, AllBinary.getInstance(BasicColorFactory).BLACK, AllBinary.getInstance(BasicColorFactory).WHITE, gameInfo)
        initFieldsFakeLayerManager(this)
        nothing
end

function newFakeLayerManager(gameInfo::jOverloadType(:GameInfo))
    initializeJavaClass(FakeLayerManager)
    this = FakeLayerManager()
    initFakeLayerManager(this, gameInfo)
    this
end


function getGeographicMapInterface(this::FakeLayerManager)
        return this.geographicMapInterfaceArray_pFakeLayerManager
end


function setGeographicMapInterface(this::FakeLayerManager, geographicMapInterfaceArray)
        this.geographicMapInterfaceArray_pFakeLayerManager = geographicMapInterfaceArray
        this.cachedGeographicMapCellTypes_pFakeLayerManager = jNewArray(Any, jArrayLength(this.geographicMapInterfaceArray_pFakeLayerManager), nothing)
        nothing
end


function geographicMapCellTypeArray(this::FakeLayerManager)
        return this.cachedGeographicMapCellTypes_pFakeLayerManager
end

