#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
=#
# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology.event
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventListenerInterface
# java-import org.allbinary.logic.util.event.handler.BasicEventHandler

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TechEventHandler <: JObject
    TechEventHandler() = new()
end

const TechEventHandler_eventHandlerValue = Ref{Any}(nothing)
const TechEventHandler_eventHandlerSet = Ref(false)
function staticGet_eventHandler(::Type{TechEventHandler})
    if !TechEventHandler_eventHandlerSet[]
        TechEventHandler_eventHandlerSet[] = true
        TechEventHandler_eventHandlerValue[] = AllBinary.newTechEventHandler()
    end
    TechEventHandler_eventHandlerValue[]
end
function staticSet_eventHandler(::Type{TechEventHandler}, value)
    TechEventHandler_eventHandlerSet[] = true
    TechEventHandler_eventHandlerValue[] = value
end

function initFieldsTechEventHandler(this::TechEventHandler)
    nothing
end


function initTechEventHandler(this::TechEventHandler)
        jInitBase(:BasicEventHandler, this)
        initFieldsTechEventHandler(this)
        nothing
        nothing
end

function newTechEventHandler()
    initializeJavaClass(TechEventHandler)
    this = TechEventHandler()
    initTechEventHandler(this)
    this
end


function getInstance(::Type{TechEventHandler})
        return staticGet_eventHandler(TechEventHandler)
end


function process(this::TechEventHandler, eventObject::jOverloadType(:AllBinaryEventObject), eventListenerInterface::jOverloadType(:EventListenerInterface))
        local techEventListenerInterface = ((eventListenerInterface))
        AllBinary.onTechEvent(techEventListenerInterface, eventObject)
        nothing
end

