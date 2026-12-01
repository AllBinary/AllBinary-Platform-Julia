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

mutable struct CapitalEventHandlerFactory <: JObject
    CapitalEventHandlerFactory() = new()
end

const CapitalEventHandlerFactory_capitalEventHandlerArrayValue = Ref{Any}(nothing)
const CapitalEventHandlerFactory_capitalEventHandlerArraySet = Ref(false)
function staticGet_capitalEventHandlerArray(::Type{CapitalEventHandlerFactory})
    if !CapitalEventHandlerFactory_capitalEventHandlerArraySet[]
        CapitalEventHandlerFactory_capitalEventHandlerArraySet[] = true
        CapitalEventHandlerFactory_capitalEventHandlerArrayValue[] = jNewArray(Any, Int32(10), nothing)
    end
    CapitalEventHandlerFactory_capitalEventHandlerArrayValue[]
end
function staticSet_capitalEventHandlerArray(::Type{CapitalEventHandlerFactory}, value)
    CapitalEventHandlerFactory_capitalEventHandlerArraySet[] = true
    CapitalEventHandlerFactory_capitalEventHandlerArrayValue[] = value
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
function staticInitializerCapitalEventHandlerFactory()
        let
            local index::Int32 = jArrayLength(staticGet_capitalEventHandlerArray(CapitalEventHandlerFactory)) - Int32(1)
            while index >= Int32(0)
            try
            staticGet_capitalEventHandlerArray(CapitalEventHandlerFactory)[index + 1] = newCapitalEventHandler()
            finally
                index -= Int32(1)
            end
            end
        end
    nothing
end


function getInstance(::Type{CapitalEventHandlerFactory}, groupInterface)
        local groupId::Int32 = ((AllBinary.getGroupId(groupInterface)) % Int32)
        return staticGet_capitalEventHandlerArray(CapitalEventHandlerFactory)[groupId + 1]
end


function removeAll(::Type{CapitalEventHandlerFactory})
        let
            local index::Int32 = jArrayLength(staticGet_capitalEventHandlerArray(CapitalEventHandlerFactory)) - Int32(1)
            while index >= Int32(0)
            try
            AllBinary.removeAllListeners(staticGet_capitalEventHandlerArray(CapitalEventHandlerFactory)[index + 1])
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end

