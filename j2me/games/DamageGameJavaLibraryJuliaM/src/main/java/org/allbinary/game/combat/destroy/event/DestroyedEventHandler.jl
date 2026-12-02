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
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventListenerInterface
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.logic.util.event.handler.BasicEventHandler
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DestroyedEventHandler <: JObject
    list::Any
    DestroyedEventHandler() = new(nothing)
end

const DestroyedEventHandler_instanceValue = Ref{Any}(nothing)
const DestroyedEventHandler_instanceSet = Ref(false)
function staticGet_instance(::Type{DestroyedEventHandler})
    if !DestroyedEventHandler_instanceSet[]
        DestroyedEventHandler_instanceSet[] = true
        DestroyedEventHandler_instanceValue[] = AllBinary.newDestroyedEventHandler()
    end
    DestroyedEventHandler_instanceValue[]
end
function staticSet_instance(::Type{DestroyedEventHandler}, value)
    DestroyedEventHandler_instanceSet[] = true
    DestroyedEventHandler_instanceValue[] = value
end

function initFieldsDestroyedEventHandler(this::DestroyedEventHandler)
    this.list = AllBinary.newBasicArrayListD()
    nothing
end


function getInstance(::Type{DestroyedEventHandler})
    let jLock = jMonitor(DestroyedEventHandler).lock
        Base.lock(jLock)
        try
        return staticGet_instance(DestroyedEventHandler)
        finally
            Base.unlock(jLock)
        end
    end
end


function initDestroyedEventHandler(this::DestroyedEventHandler)
        jInitBase(:BasicEventHandler, this)
        initFieldsDestroyedEventHandler(this)
        nothing
        nothing
end

function newDestroyedEventHandler()
    initializeJavaClass(DestroyedEventHandler)
    this = DestroyedEventHandler()
    initDestroyedEventHandler(this)
    this
end


function addListener(this::DestroyedEventHandler, collidableDestroyableDamageableLayer::jOverloadType(:CollidableDestroyableDamageableLayer))
        if !AllBinary.contains(this.list, collidableDestroyableDamageableLayer)
            AllBinary.add(this.list, collidableDestroyableDamageableLayer)
        end
        nothing
end


function removeAllListeners(this::DestroyedEventHandler)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.clear(this.list)
        jSuperInvoke(AllBinary.removeAllListeners, BasicEventHandler, this)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function removeListener(this::DestroyedEventHandler, eventListenerInterface::jOverloadType(:EventListenerInterface))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.remove(this.list, eventListenerInterface)
        jSuperInvoke(AllBinary.removeListener, BasicEventHandler, this, eventListenerInterface)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function fireEvent(this::DestroyedEventHandler, eventObject::jOverloadType(:AllBinaryEventObject))
        let
            local index::Int32 = AllBinary.size(this.list)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            try
                local collidableDestroyableDamageableLayer = (this.list.objectArray[index + 1])
                AllBinary.onDestroyed(collidableDestroyableDamageableLayer, (eventObject))
            catch e
                AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, AllBinary.getInstance(EventStrings).FIRE_EVENT, e)
            end
            finally
            end
            end
        end
        jSuperInvoke(AllBinary.fireEvent, BasicEventHandler, this, eventObject)
        nothing
end


function process(this::DestroyedEventHandler, eventObject::jOverloadType(:AllBinaryEventObject), eventListenerInterface::jOverloadType(:EventListenerInterface))
        local destroyedEventListenerInterface = (eventListenerInterface)
        AllBinary.onDestroyed(destroyedEventListenerInterface, (eventObject))
        nothing
end

