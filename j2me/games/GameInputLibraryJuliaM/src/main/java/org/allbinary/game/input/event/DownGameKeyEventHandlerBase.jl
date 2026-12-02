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
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventListenerInterface
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.logic.util.event.handler.BasicEventHandler
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DownGameKeyEventHandlerBase <: JObject
    list::Any
    DownGameKeyEventHandlerBase() = new(nothing)
end

const DownGameKeyEventHandlerBase_TOTAL_LISTENERSValue = Ref{Any}(nothing)
const DownGameKeyEventHandlerBase_TOTAL_LISTENERSSet = Ref(false)
function staticGet_TOTAL_LISTENERS(::Type{DownGameKeyEventHandlerBase})
    if !DownGameKeyEventHandlerBase_TOTAL_LISTENERSSet[]
        DownGameKeyEventHandlerBase_TOTAL_LISTENERSSet[] = true
        DownGameKeyEventHandlerBase_TOTAL_LISTENERSValue[] = " Total PlayerGameInput Listeners: "
    end
    DownGameKeyEventHandlerBase_TOTAL_LISTENERSValue[]
end
function staticSet_TOTAL_LISTENERS(::Type{DownGameKeyEventHandlerBase}, value)
    DownGameKeyEventHandlerBase_TOTAL_LISTENERSSet[] = true
    DownGameKeyEventHandlerBase_TOTAL_LISTENERSValue[] = value
end
const DownGameKeyEventHandlerBase_LISTENER_LABELValue = Ref{Any}(nothing)
const DownGameKeyEventHandlerBase_LISTENER_LABELSet = Ref(false)
function staticGet_LISTENER_LABEL(::Type{DownGameKeyEventHandlerBase})
    if !DownGameKeyEventHandlerBase_LISTENER_LABELSet[]
        DownGameKeyEventHandlerBase_LISTENER_LABELSet[] = true
        DownGameKeyEventHandlerBase_LISTENER_LABELValue[] = " PlayerGameInput Listener: "
    end
    DownGameKeyEventHandlerBase_LISTENER_LABELValue[]
end
function staticSet_LISTENER_LABEL(::Type{DownGameKeyEventHandlerBase}, value)
    DownGameKeyEventHandlerBase_LISTENER_LABELSet[] = true
    DownGameKeyEventHandlerBase_LISTENER_LABELValue[] = value
end

function initFieldsDownGameKeyEventHandlerBase(this::DownGameKeyEventHandlerBase)
    this.list = AllBinary.newBasicArrayListD()
    nothing
end


function initDownGameKeyEventHandlerBase(this::DownGameKeyEventHandlerBase)
        jInitBase(:BasicEventHandler, this)
        initFieldsDownGameKeyEventHandlerBase(this)
        nothing
        nothing
end

function newDownGameKeyEventHandlerBase()
    initializeJavaClass(DownGameKeyEventHandlerBase)
    this = DownGameKeyEventHandlerBase()
    initDownGameKeyEventHandlerBase(this)
    this
end


function addListener(this::DownGameKeyEventHandlerBase, playerGameInput::jOverloadType(:PlayerGameInput))
        if !AllBinary.contains(this.list, playerGameInput)
            AllBinary.add(this.list, playerGameInput)
        end
        nothing
end


function removeAllListeners(this::DownGameKeyEventHandlerBase)
        AllBinary.clear(this.list)
        jSuperInvoke(AllBinary.removeAllListeners, BasicEventHandler, this)
        nothing
end


function removeListenerSingleThreaded(this::DownGameKeyEventHandlerBase, eventListenerInterface::jOverloadType(:EventListenerInterface))
        AllBinary.remove(this.list, eventListenerInterface)
        jSuperInvoke(AllBinary.removeListenerSingleThreaded, BasicEventHandler, this, eventListenerInterface)
        nothing
end


function removeListener(this::DownGameKeyEventHandlerBase, eventListenerInterface::jOverloadType(:EventListenerInterface))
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


function fireEvent(this::DownGameKeyEventHandlerBase, eventObject::jOverloadType(:AllBinaryEventObject))
        let
            local index::Int32 = AllBinary.size(this.list)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            try
                local playerGameInput = (this.list.objectArray[index + 1])
                AllBinary.onDownGameKeyEvent(playerGameInput, (eventObject))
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


function process(this::DownGameKeyEventHandlerBase, eventObject::jOverloadType(:AllBinaryEventObject), eventListenerInterface::jOverloadType(:EventListenerInterface))
        local downGameKeyEventListenerInterface = (eventListenerInterface)
        AllBinary.onDownGameKeyEvent(downGameKeyEventListenerInterface, (eventObject))
        nothing
end


function toString(this::DownGameKeyEventHandlerBase)
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.append(stringBuffer, jSuperInvoke(AllBinary.toString, BasicEventHandler, this))
        AllBinary.append(stringBuffer, staticGet_TOTAL_LISTENERS(DownGameKeyEventHandlerBase))
        AllBinary.appendint(stringBuffer, AllBinary.size(this.list))
        local eventListenerInterface = nothing
        local size::Int32 = AllBinary.size(this.list)
        local index::Int32 = (0 % Int32)
        while index < size
            try
                eventListenerInterface = (AllBinary.get(this.list, index))
                AllBinary.append(stringBuffer, staticGet_LISTENER_LABEL(DownGameKeyEventHandlerBase))
                AllBinary.append(stringBuffer, AllBinary.toString(eventListenerInterface))
            catch e
                AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.TOSTRING, e)
            end
            index += Int32(1)
        end
        return AllBinary.toString(stringBuffer)
end

