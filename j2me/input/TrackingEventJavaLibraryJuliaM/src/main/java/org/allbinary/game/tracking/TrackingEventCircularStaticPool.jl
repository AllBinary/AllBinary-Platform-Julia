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
# package org.allbinary.game.tracking
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.util.event.AllBinaryEventCircularPool

mutable struct TrackingEventCircularStaticPool <: JObject
    EVENT_POOL::Any
    TrackingEventCircularStaticPool() = new(nothing)
end

const TrackingEventCircularStaticPool_instanceValue = Ref{Any}(nothing)
const TrackingEventCircularStaticPool_instanceSet = Ref(false)
function staticGet_instance(::Type{TrackingEventCircularStaticPool})
    if !TrackingEventCircularStaticPool_instanceSet[]
        TrackingEventCircularStaticPool_instanceSet[] = true
        TrackingEventCircularStaticPool_instanceValue[] = AllBinary.newTrackingEventCircularStaticPool()
    end
    TrackingEventCircularStaticPool_instanceValue[]
end
function staticSet_instance(::Type{TrackingEventCircularStaticPool}, value)
    TrackingEventCircularStaticPool_instanceSet[] = true
    TrackingEventCircularStaticPool_instanceValue[] = value
end

function initFieldsTrackingEventCircularStaticPool(this::TrackingEventCircularStaticPool)
    this.EVENT_POOL = AllBinary.newAllBinaryEventCircularPool((20 % Int32))
    nothing
end

function initTrackingEventCircularStaticPool(this::TrackingEventCircularStaticPool)
    initFieldsTrackingEventCircularStaticPool(this)
end

function newTrackingEventCircularStaticPool()
    this = TrackingEventCircularStaticPool()
    initTrackingEventCircularStaticPool(this)
    this
end


function getInstance(::Type{TrackingEventCircularStaticPool})
        return staticGet_instance(TrackingEventCircularStaticPool)
end


function init(this::TrackingEventCircularStaticPool)
        AllBinary.initAllBinaryEventCircularPool(this.EVENT_POOL, AllBinary.newTrackingEventFactory())
        nothing
end


function getNextInstance(this::TrackingEventCircularStaticPool, layerInterface::jOverloadType(:AllBinaryLayer))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local trackingEvent = (AllBinary.getNextInstance(this.EVENT_POOL))
        AllBinary.setLayerInterfaceForCircularStaticPool(trackingEvent, layerInterface)
        return trackingEvent
        finally
            Base.unlock(jLock)
        end
    end
end

