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
# package org.allbinary.game.combat.destroy.event
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.util.event.AllBinaryEventCircularPool

mutable struct DestroyEventCircularStaticPool <: JObject
    EVENT_POOL::Any
    DestroyEventCircularStaticPool() = new(nothing)
end

const DestroyEventCircularStaticPool_instanceValue = Ref{Any}(nothing)
const DestroyEventCircularStaticPool_instanceSet = Ref(false)
function staticGet_instance(::Type{DestroyEventCircularStaticPool})
    if !DestroyEventCircularStaticPool_instanceSet[]
        DestroyEventCircularStaticPool_instanceSet[] = true
        DestroyEventCircularStaticPool_instanceValue[] = AllBinary.newDestroyEventCircularStaticPool()
    end
    DestroyEventCircularStaticPool_instanceValue[]
end
function staticSet_instance(::Type{DestroyEventCircularStaticPool}, value)
    DestroyEventCircularStaticPool_instanceSet[] = true
    DestroyEventCircularStaticPool_instanceValue[] = value
end

function initFieldsDestroyEventCircularStaticPool(this::DestroyEventCircularStaticPool)
    this.EVENT_POOL = AllBinary.newAllBinaryEventCircularPool((20 % Int32))
    nothing
end


function getInstance(::Type{DestroyEventCircularStaticPool})
        return staticGet_instance(DestroyEventCircularStaticPool)
end


function initDestroyEventCircularStaticPool(this::DestroyEventCircularStaticPool)
        initFieldsDestroyEventCircularStaticPool(this)
        nothing
        nothing
end

function newDestroyEventCircularStaticPool()
    initializeJavaClass(DestroyEventCircularStaticPool)
    this = DestroyEventCircularStaticPool()
    initDestroyEventCircularStaticPool(this)
    this
end


function init(this::DestroyEventCircularStaticPool, combatGameCanvas::jOverloadType(:AllBinaryGameCanvas))
        AllBinary.initAllBinaryEventCircularPool(this.EVENT_POOL, AllBinary.newDestroyEventFactory(combatGameCanvas))
        nothing
end


function getInstanceForLayer(this::DestroyEventCircularStaticPool, layerInterface::jOverloadType(:AllBinaryLayer))
        local destroyedEvent = (AllBinary.getNextInstance(this.EVENT_POOL))
        AllBinary.setLayerInterfaceForCircularStaticPool(destroyedEvent, layerInterface)
        return destroyedEvent
end

