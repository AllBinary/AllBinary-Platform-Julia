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
# package org.allbinary.game.terrain
# java-import org.allbinary.logic.util.event.AllBinaryEventCircularPool

mutable struct TerrainEventCircularStaticPool <: JObject
    EVENT_POOL::Any
    TerrainEventCircularStaticPool() = new(nothing)
end

const TerrainEventCircularStaticPool_instanceValue = Ref{Any}(nothing)
const TerrainEventCircularStaticPool_instanceSet = Ref(false)
function staticGet_instance(::Type{TerrainEventCircularStaticPool})
    if !TerrainEventCircularStaticPool_instanceSet[]
        TerrainEventCircularStaticPool_instanceSet[] = true
        TerrainEventCircularStaticPool_instanceValue[] = AllBinary.newTerrainEventCircularStaticPool()
    end
    TerrainEventCircularStaticPool_instanceValue[]
end
function staticSet_instance(::Type{TerrainEventCircularStaticPool}, value)
    TerrainEventCircularStaticPool_instanceSet[] = true
    TerrainEventCircularStaticPool_instanceValue[] = value
end

function initFieldsTerrainEventCircularStaticPool(this::TerrainEventCircularStaticPool)
    this.EVENT_POOL = AllBinary.newAllBinaryEventCircularPool((20 % Int32))
    nothing
end

function initTerrainEventCircularStaticPool(this::TerrainEventCircularStaticPool)
    initFieldsTerrainEventCircularStaticPool(this)
end

function newTerrainEventCircularStaticPool()
    this = TerrainEventCircularStaticPool()
    initTerrainEventCircularStaticPool(this)
    this
end


function getInstance(::Type{TerrainEventCircularStaticPool})
        return staticGet_instance(TerrainEventCircularStaticPool)
end


function init(this::TerrainEventCircularStaticPool)
        AllBinary.initAllBinaryEventCircularPool(this.EVENT_POOL, AllBinary.newTerrainEventFactory())
        nothing
end


function getNext(this::TerrainEventCircularStaticPool, basicTerrainInfo::jOverloadType(:BasicTerrainInfo))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local trackingEvent = (AllBinary.getNextInstance(this.EVENT_POOL))
        AllBinary.setBasicTerrainInfoForCircularStaticPool(trackingEvent, basicTerrainInfo)
        return trackingEvent
        finally
            Base.unlock(jLock)
        end
    end
end

