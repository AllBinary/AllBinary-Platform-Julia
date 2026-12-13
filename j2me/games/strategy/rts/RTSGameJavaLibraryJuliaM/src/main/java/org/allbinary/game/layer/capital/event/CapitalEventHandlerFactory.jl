#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.capital.event
# java-import org.allbinary.game.identification.Group

mutable struct CapitalEventHandlerFactory <: JObject
    CapitalEventHandlerFactory() = new()
end

const CapitalEventHandlerFactory_capitalEventHandlerArrayValue = Ref{Any}(nothing)
const CapitalEventHandlerFactory_capitalEventHandlerArraySet = Ref(false)
function staticGet_capitalEventHandlerArray(::Type{CapitalEventHandlerFactory})
    initializeJavaClass(CapitalEventHandlerFactory)
    if !CapitalEventHandlerFactory_capitalEventHandlerArraySet[]
        CapitalEventHandlerFactory_capitalEventHandlerArraySet[] = true
        CapitalEventHandlerFactory_capitalEventHandlerArrayValue[] = jNewArray(Any, (10 % Int32), nothing)
    end
    CapitalEventHandlerFactory_capitalEventHandlerArrayValue[]
end
function staticSet_capitalEventHandlerArray(::Type{CapitalEventHandlerFactory}, value)
    initializeJavaClass(CapitalEventHandlerFactory)
    CapitalEventHandlerFactory_capitalEventHandlerArraySet[] = true
    CapitalEventHandlerFactory_capitalEventHandlerArrayValue[] = value
end
const CapitalEventHandlerFactory_javaInit = JClassInit()
function initializeJavaClass(::Type{CapitalEventHandlerFactory})
    jInitialize!(CapitalEventHandlerFactory_javaInit) do
        CapitalEventHandlerFactory_capitalEventHandlerArrayValue[] = nothing
        CapitalEventHandlerFactory_capitalEventHandlerArraySet[] = true
        CapitalEventHandlerFactory_capitalEventHandlerArrayValue[] = jNewArray(Any, (10 % Int32), nothing)
        staticInitializerCapitalEventHandlerFactory_1()
    end
    nothing
end


function initFieldsCapitalEventHandlerFactory(this::CapitalEventHandlerFactory)
    nothing
end

function initCapitalEventHandlerFactory(this::CapitalEventHandlerFactory)
    initFieldsCapitalEventHandlerFactory(this)
end

function newCapitalEventHandlerFactory()
    this = CapitalEventHandlerFactory()
    initCapitalEventHandlerFactory(this)
    this
end


# Java initializer: call it from the static field getters or the init function
function staticInitializerCapitalEventHandlerFactory_1()
        let
            local index::Int32 = jArrayLength(staticGet_capitalEventHandlerArray(CapitalEventHandlerFactory)) - (1 % Int32)
            while index >= (0 % Int32)
            try
            staticGet_capitalEventHandlerArray(CapitalEventHandlerFactory)[index + 1] = AllBinary.newCapitalEventHandler()
            finally
                index -= Int32(1)
            end
            end
        end
    nothing
end


function getInstance(::Type{CapitalEventHandlerFactory}, groupInterface::jOverloadType(:Group))
        initializeJavaClass(CapitalEventHandlerFactory)
        local groupId::Int32 = jNarrow(Int32, AllBinary.getGroupId(groupInterface))
        return staticGet_capitalEventHandlerArray(CapitalEventHandlerFactory)[groupId + 1]
end


function removeAll(::Type{CapitalEventHandlerFactory})
        initializeJavaClass(CapitalEventHandlerFactory)
        let
            local index::Int32 = jArrayLength(staticGet_capitalEventHandlerArray(CapitalEventHandlerFactory)) - (1 % Int32)
            while index >= (0 % Int32)
            try
            AllBinary.removeAllListeners(staticGet_capitalEventHandlerArray(CapitalEventHandlerFactory)[index + 1])
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end

