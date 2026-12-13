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
# package org.allbinary.media.graphics.geography.map.event
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.game.layer.geographic.map.MiniMapLayer
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventListenerInterface
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.logic.util.event.handler.BasicEventHandler

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapCellPositionEventHandler <: JObject
    list_pGeographicMapCellPositionEventHandler::Any
    GeographicMapCellPositionEventHandler() = new(nothing)
end

const GeographicMapCellPositionEventHandler_instanceValue = Ref{Any}(nothing)
const GeographicMapCellPositionEventHandler_instanceSet = Ref(false)
function staticGet_instance(::Type{GeographicMapCellPositionEventHandler})
    if !GeographicMapCellPositionEventHandler_instanceSet[]
        GeographicMapCellPositionEventHandler_instanceSet[] = true
        GeographicMapCellPositionEventHandler_instanceValue[] = AllBinary.newGeographicMapCellPositionEventHandler()
    end
    GeographicMapCellPositionEventHandler_instanceValue[]
end
function staticSet_instance(::Type{GeographicMapCellPositionEventHandler}, value)
    GeographicMapCellPositionEventHandler_instanceSet[] = true
    GeographicMapCellPositionEventHandler_instanceValue[] = value
end

function initFieldsGeographicMapCellPositionEventHandler(this::GeographicMapCellPositionEventHandler)
    this.list_pGeographicMapCellPositionEventHandler = AllBinary.newBasicArrayListD()
    nothing
end


function getInstance(::Type{GeographicMapCellPositionEventHandler})
        return staticGet_instance(GeographicMapCellPositionEventHandler)
end


function initGeographicMapCellPositionEventHandler(this::GeographicMapCellPositionEventHandler)
        jInitBase(:BasicEventHandler, this)
        initFieldsGeographicMapCellPositionEventHandler(this)
        nothing
        nothing
end

function newGeographicMapCellPositionEventHandler()
    initializeJavaClass(GeographicMapCellPositionEventHandler)
    this = GeographicMapCellPositionEventHandler()
    initGeographicMapCellPositionEventHandler(this)
    this
end


function addListener(this::GeographicMapCellPositionEventHandler, miniMapLayer::jOverloadType(:MiniMapLayer))
        if !AllBinary.contains(this.list_pGeographicMapCellPositionEventHandler, miniMapLayer)
            AllBinary.add(this.list_pGeographicMapCellPositionEventHandler, miniMapLayer)
        end
        nothing
end


function removeAllListeners(this::GeographicMapCellPositionEventHandler)
        AllBinary.clear(this.list_pGeographicMapCellPositionEventHandler)
        jSuperInvoke(AllBinary.removeAllListeners, BasicEventHandler, this)
        nothing
end


function removeListener(this::GeographicMapCellPositionEventHandler, eventListenerInterface::jOverloadType(:EventListenerInterface))
        AllBinary.remove(this.list_pGeographicMapCellPositionEventHandler, eventListenerInterface)
        jSuperInvoke(AllBinary.removeListener, BasicEventHandler, this, eventListenerInterface)
        nothing
end


function fireEvent(this::GeographicMapCellPositionEventHandler, eventObject::jOverloadType(:AllBinaryEventObject))
        let
            local index::Int32 = AllBinary.size(this.list_pGeographicMapCellPositionEventHandler)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            try
                local miniMapLayer = (AllBinary.get(this.list_pGeographicMapCellPositionEventHandler, index))
                AllBinary.onGeographicMapCellPositionEvent(miniMapLayer, (eventObject))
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


function fireRemoveEvent(this::GeographicMapCellPositionEventHandler, eventObject::jOverloadType(:AllBinaryEventObject))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local list = this.eventListenerInterfaceList
        let
            local index::Int32 = AllBinary.size(this.list_pGeographicMapCellPositionEventHandler)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            try
                local miniMapLayer = (AllBinary.get(this.list_pGeographicMapCellPositionEventHandler, index))
                AllBinary.onRemoveGeographicMapCellPositionEvent(miniMapLayer, (eventObject))
            catch e
                AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, AllBinary.getInstance(EventStrings).FIRE_EVENT, e)
            end
            finally
            end
            end
        end
        local eventListenerInterface = nothing
        local geographicMapCellPositionEventListenerInterface = nothing
        local size::Int32 = AllBinary.size(list)
        let
            index = (0 % Int32)
            while index < size
            try
            try
                eventListenerInterface = (AllBinary.get(list, index))
                geographicMapCellPositionEventListenerInterface = ((eventListenerInterface))
                AllBinary.onRemoveGeographicMapCellPositionEvent(geographicMapCellPositionEventListenerInterface, (eventObject))
            catch e
                AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, AllBinary.getInstance(EventStrings).FIRE_EVENT, e)
            end
            finally
                index += Int32(1)
            end
            end
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function process(this::GeographicMapCellPositionEventHandler, eventObject::jOverloadType(:AllBinaryEventObject), eventListenerInterface::jOverloadType(:EventListenerInterface))
        local geographicMapCellPositionEventListenerInterface = ((eventListenerInterface))
        AllBinary.onGeographicMapCellPositionEvent(geographicMapCellPositionEventListenerInterface, (eventObject))
        nothing
end

