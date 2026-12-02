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
# package org.allbinary.game.input.event
# java-import org.allbinary.game.input.LocalPlayerInputIdFactory
# java-import org.allbinary.logic.util.event.EventListenerInterface

# extends UpKeyEventHandlerBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UpKeyEventHandler <: JObject
    playerInputIdFactory::Any
    UpKeyEventHandler() = new(nothing)
end

const UpKeyEventHandler_instanceValue = Ref{Any}(nothing)
const UpKeyEventHandler_instanceSet = Ref(false)
function staticGet_instance(::Type{UpKeyEventHandler})
    if !UpKeyEventHandler_instanceSet[]
        UpKeyEventHandler_instanceSet[] = true
        UpKeyEventHandler_instanceValue[] = AllBinary.newUpKeyEventHandler()
    end
    UpKeyEventHandler_instanceValue[]
end
function staticSet_instance(::Type{UpKeyEventHandler}, value)
    UpKeyEventHandler_instanceSet[] = true
    UpKeyEventHandler_instanceValue[] = value
end
const UpKeyEventHandler_instanceArrayValue = Ref{Any}(nothing)
const UpKeyEventHandler_instanceArraySet = Ref(false)
function staticGet_instanceArray(::Type{UpKeyEventHandler})
    if !UpKeyEventHandler_instanceArraySet[]
        UpKeyEventHandler_instanceArraySet[] = true
        UpKeyEventHandler_instanceArrayValue[] = Any[AllBinary.newUpKeyEventHandlerBase(), AllBinary.newUpKeyEventHandlerBase(), AllBinary.newUpKeyEventHandlerBase(), AllBinary.newUpKeyEventHandlerBase(), AllBinary.newUpKeyEventHandlerBase(), AllBinary.newUpKeyEventHandlerBase()]
    end
    UpKeyEventHandler_instanceArrayValue[]
end
function staticSet_instanceArray(::Type{UpKeyEventHandler}, value)
    UpKeyEventHandler_instanceArraySet[] = true
    UpKeyEventHandler_instanceArrayValue[] = value
end

function initFieldsUpKeyEventHandler(this::UpKeyEventHandler)
    this.playerInputIdFactory = AllBinary.getInstance(LocalPlayerInputIdFactory)
    nothing
end


function getInstance(::Type{UpKeyEventHandler})
        return staticGet_instance(UpKeyEventHandler)
end


function getInstanceForDevice(this::UpKeyEventHandler, deviceId)
        local playerInputId::Int32 = AllBinary.getPlayerForDevice(this.playerInputIdFactory, deviceId)
        return staticGet_instanceArray(UpKeyEventHandler)[playerInputId + 1]
end


function getInstanceForPlayer(this::UpKeyEventHandler, playerInputId)
        return staticGet_instanceArray(UpKeyEventHandler)[playerInputId + 1]
end


function initUpKeyEventHandler(this::UpKeyEventHandler)
        jInitBase(:UpKeyEventHandlerBase, this)
        initFieldsUpKeyEventHandler(this)
        nothing
        nothing
end

function newUpKeyEventHandler()
    initializeJavaClass(UpKeyEventHandler)
    this = UpKeyEventHandler()
    initUpKeyEventHandler(this)
    this
end


function removeAllListeners(this::UpKeyEventHandler)
        jSuperInvoke(AllBinary.removeAllListeners, UpKeyEventHandlerBase, this)
        let
            local index::Int32 = jArrayLength(staticGet_instanceArray(UpKeyEventHandler)) - (1 % Int32)
            while index >= (0 % Int32)
            try
            AllBinary.removeAllListeners(staticGet_instanceArray(UpKeyEventHandler)[index + 1])
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function removeListenerSingleThreaded(this::UpKeyEventHandler, eventListenerInterface::jOverloadType(:EventListenerInterface))
        jSuperInvoke(AllBinary.removeListenerSingleThreaded, UpKeyEventHandlerBase, this, eventListenerInterface)
        let
            local index::Int32 = jArrayLength(staticGet_instanceArray(UpKeyEventHandler)) - (1 % Int32)
            while index >= (0 % Int32)
            try
            AllBinary.removeListenerSingleThreaded(staticGet_instanceArray(UpKeyEventHandler)[index + 1], eventListenerInterface)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end


function removeListener(this::UpKeyEventHandler, eventListenerInterface::jOverloadType(:EventListenerInterface))
        jSuperInvoke(AllBinary.removeListener, UpKeyEventHandlerBase, this, eventListenerInterface)
        let
            local index::Int32 = jArrayLength(staticGet_instanceArray(UpKeyEventHandler)) - (1 % Int32)
            while index >= (0 % Int32)
            try
            AllBinary.removeListener(staticGet_instanceArray(UpKeyEventHandler)[index + 1], eventListenerInterface)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end

