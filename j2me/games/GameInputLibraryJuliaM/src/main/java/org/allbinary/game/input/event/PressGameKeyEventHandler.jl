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
# java-import org.allbinary.game.input.PlayerGameInput
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventListenerInterface
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.logic.util.event.handler.BasicEventHandler
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PressGameKeyEventHandler <: JObject
    list::Any
    PressGameKeyEventHandler() = new(nothing)
end

const PressGameKeyEventHandler_instanceValue = Ref{Any}(nothing)
const PressGameKeyEventHandler_instanceSet = Ref(false)
function staticGet_instance(::Type{PressGameKeyEventHandler})
    if !PressGameKeyEventHandler_instanceSet[]
        PressGameKeyEventHandler_instanceSet[] = true
        PressGameKeyEventHandler_instanceValue[] = AllBinary.newPressGameKeyEventHandler()
    end
    PressGameKeyEventHandler_instanceValue[]
end
function staticSet_instance(::Type{PressGameKeyEventHandler}, value)
    PressGameKeyEventHandler_instanceSet[] = true
    PressGameKeyEventHandler_instanceValue[] = value
end

function initFieldsPressGameKeyEventHandler(this::PressGameKeyEventHandler)
    this.list = AllBinary.newBasicArrayListD()
    nothing
end


function getInstance(::Type{PressGameKeyEventHandler})
        return staticGet_instance(PressGameKeyEventHandler)
end


function initPressGameKeyEventHandler(this::PressGameKeyEventHandler)
        jInitBase(:BasicEventHandler, this)
        initFieldsPressGameKeyEventHandler(this)
        nothing
        nothing
end

function newPressGameKeyEventHandler()
    initializeJavaClass(PressGameKeyEventHandler)
    this = PressGameKeyEventHandler()
    initPressGameKeyEventHandler(this)
    this
end


function addListener(this::PressGameKeyEventHandler, playerGameInput::jOverloadType(:PlayerGameInput))
        if !AllBinary.contains(this.list, playerGameInput)
            AllBinary.add(this.list, playerGameInput)
        end
        nothing
end


function removeAllListeners(this::PressGameKeyEventHandler)
        AllBinary.clear(this.list)
        jSuperInvoke(AllBinary.removeAllListeners, BasicEventHandler, this)
        nothing
end


function removeListener(this::PressGameKeyEventHandler, eventListenerInterface::jOverloadType(:EventListenerInterface))
        AllBinary.remove(this.list, eventListenerInterface)
        jSuperInvoke(AllBinary.removeListener, BasicEventHandler, this, eventListenerInterface)
        nothing
end


function fireEvent(this::PressGameKeyEventHandler, eventObject::jOverloadType(:AllBinaryEventObject))
        let
            local index::Int32 = AllBinary.size(this.list)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            try
                local playerGameInput = (this.list.objectArray[index + 1])
                AllBinary.onPressGameKeyEvent(playerGameInput, (eventObject))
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


function process(this::PressGameKeyEventHandler, eventObject::jOverloadType(:AllBinaryEventObject), eventListenerInterface::jOverloadType(:EventListenerInterface))
        local pressGameKeyEventListenerInterface = ((eventListenerInterface))
        AllBinary.onPressGameKeyEvent(pressGameKeyEventListenerInterface, (eventObject))
        nothing
end

