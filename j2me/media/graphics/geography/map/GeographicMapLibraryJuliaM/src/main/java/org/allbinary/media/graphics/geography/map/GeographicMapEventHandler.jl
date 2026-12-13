#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
# java-import org.allbinary.game.layer.AllBinaryGameLayer
# java-import org.allbinary.logic.util.event.EventListenerInterface
# java-import org.allbinary.logic.util.event.handler.BasicEventHandler
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeographicMapEventHandler <: JObject
    list_pGeographicMapEventHandler::Any
    GeographicMapEventHandler() = new(nothing)
end

const GeographicMapEventHandler_instanceValue = Ref{Any}(nothing)
const GeographicMapEventHandler_instanceSet = Ref(false)
function staticGet_instance(::Type{GeographicMapEventHandler})
    if !GeographicMapEventHandler_instanceSet[]
        GeographicMapEventHandler_instanceSet[] = true
        GeographicMapEventHandler_instanceValue[] = AllBinary.newGeographicMapEventHandler()
    end
    GeographicMapEventHandler_instanceValue[]
end
function staticSet_instance(::Type{GeographicMapEventHandler}, value)
    GeographicMapEventHandler_instanceSet[] = true
    GeographicMapEventHandler_instanceValue[] = value
end

function initFieldsGeographicMapEventHandler(this::GeographicMapEventHandler)
    this.list_pGeographicMapEventHandler = AllBinary.newBasicArrayListD()
    nothing
end


function getInstance(::Type{GeographicMapEventHandler})
        return staticGet_instance(GeographicMapEventHandler)
end


function initGeographicMapEventHandler(this::GeographicMapEventHandler)
        jInitBase(:BasicEventHandler, this)
        initFieldsGeographicMapEventHandler(this)
        nothing
        nothing
end

function newGeographicMapEventHandler()
    initializeJavaClass(GeographicMapEventHandler)
    this = GeographicMapEventHandler()
    initGeographicMapEventHandler(this)
    this
end


function addListener(this::GeographicMapEventHandler, gameLayer::jOverloadType(:AllBinaryGameLayer))
        if !AllBinary.contains(this.list_pGeographicMapEventHandler, gameLayer)
            AllBinary.add(this.list_pGeographicMapEventHandler, gameLayer)
        end
        nothing
end


function removeAllListeners(this::GeographicMapEventHandler)
        AllBinary.clear(this.list_pGeographicMapEventHandler)
        jSuperInvoke(AllBinary.removeAllListeners, BasicEventHandler, this)
        nothing
end


function removeListener(this::GeographicMapEventHandler, eventListenerInterface::jOverloadType(:EventListenerInterface))
        AllBinary.remove(this.list_pGeographicMapEventHandler, eventListenerInterface)
        jSuperInvoke(AllBinary.removeListener, BasicEventHandler, this, eventListenerInterface)
        nothing
end


function fireEvent(this::GeographicMapEventHandler)
        let
            local index::Int32 = AllBinary.size(this.list_pGeographicMapEventHandler)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            try
                local gameLayer = (AllBinary.get(this.list_pGeographicMapEventHandler, index))
                AllBinary.move(gameLayer)
            catch e
                AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, AllBinary.getInstance(EventStrings).FIRE_EVENT, e)
            end
            finally
            end
            end
        end
        nothing
end

