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

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapCellPositionEventHandler <: JObject
    list::Any
    GeographicMapCellPositionEventHandler() = new()
end

const GeographicMapCellPositionEventHandler_instanceValue = Ref{Any}(nothing)
const GeographicMapCellPositionEventHandler_instanceSet = Ref(false)
function staticGet_instance(::Type{GeographicMapCellPositionEventHandler})
    if !GeographicMapCellPositionEventHandler_instanceSet[]
        GeographicMapCellPositionEventHandler_instanceSet[] = true
        GeographicMapCellPositionEventHandler_instanceValue[] = newGeographicMapCellPositionEventHandler()
    end
    GeographicMapCellPositionEventHandler_instanceValue[]
end
function staticSet_instance(::Type{GeographicMapCellPositionEventHandler}, value)
    GeographicMapCellPositionEventHandler_instanceSet[] = true
    GeographicMapCellPositionEventHandler_instanceValue[] = value
end

function initFieldsGeographicMapCellPositionEventHandler(this::GeographicMapCellPositionEventHandler)
    this.list = nothing
    this.list = newBasicArrayListD()
    nothing
end


function getInstance(::Type{GeographicMapCellPositionEventHandler})
        return staticGet_instance(GeographicMapCellPositionEventHandler)
end


function initGeographicMapCellPositionEventHandler(this::GeographicMapCellPositionEventHandler)
        initBasicEventHandler(this)
        initFieldsGeographicMapCellPositionEventHandler(this)
        nothing
        nothing
end

function newGeographicMapCellPositionEventHandler()
    this = GeographicMapCellPositionEventHandler()
    initGeographicMapCellPositionEventHandler(this)
    this
end


function addListener(this::GeographicMapCellPositionEventHandler, miniMapLayer)
        if !AllBinary.contains(this.list, miniMapLayer)
            AllBinary.add(this.list, miniMapLayer)
        end
        nothing
end


function removeAllListeners(this::GeographicMapCellPositionEventHandler)
        AllBinary.clear(this.list)
        AllBinary.removeAllListeners(this)
        nothing
end


function removeListener(this::GeographicMapCellPositionEventHandler, eventListenerInterface)
        AllBinary.remove(this.list, eventListenerInterface)
        AllBinary.removeListener(this, eventListenerInterface)
        nothing
end


function fireEvent(this::GeographicMapCellPositionEventHandler, eventObject)
        let
            local index::Int32 = AllBinary.size(this.list)
            while (index -= Int32(1)) >= Int32(0)
            try
            try
                local miniMapLayer = (AllBinary.get(this.list, index))
                AllBinary.onGeographicMapCellPositionEvent(miniMapLayer, (eventObject))
            catch e
                AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, AllBinary.getInstance(EventStrings).FIRE_EVENT, e)
            end
            finally
            end
            end
        end
        AllBinary.fireEvent(this, eventObject)
        nothing
end


function fireRemoveEvent(this::GeographicMapCellPositionEventHandler, eventObject)
        local list = this.eventListenerInterfaceList
        let
            local index::Int32 = AllBinary.size(this.list)
            while (index -= Int32(1)) >= Int32(0)
            try
            try
                local miniMapLayer = (AllBinary.get(this.list, index))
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
            index = Int32(0)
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
end


function process(this::GeographicMapCellPositionEventHandler, eventObject, eventListenerInterface)
        local geographicMapCellPositionEventListenerInterface = ((eventListenerInterface))
        AllBinary.onGeographicMapCellPositionEvent(geographicMapCellPositionEventListenerInterface, (eventObject))
        nothing
end

