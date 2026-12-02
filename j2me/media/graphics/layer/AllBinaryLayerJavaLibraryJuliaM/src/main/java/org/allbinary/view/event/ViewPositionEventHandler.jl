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
# package org.allbinary.view.event
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventListenerInterface
# java-import org.allbinary.logic.util.event.EventStrings
# java-import org.allbinary.logic.util.event.handler.BasicEventHandler
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends BasicEventHandler: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ViewPositionEventHandler <: JObject
    list::Any
    ViewPositionEventHandler() = new(nothing)
end

const ViewPositionEventHandler_SINGLETONValue = Ref{Any}(nothing)
const ViewPositionEventHandler_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{ViewPositionEventHandler})
    if !ViewPositionEventHandler_SINGLETONSet[]
        ViewPositionEventHandler_SINGLETONSet[] = true
        ViewPositionEventHandler_SINGLETONValue[] = AllBinary.newViewPositionEventHandler()
    end
    ViewPositionEventHandler_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{ViewPositionEventHandler}, value)
    ViewPositionEventHandler_SINGLETONSet[] = true
    ViewPositionEventHandler_SINGLETONValue[] = value
end

function initFieldsViewPositionEventHandler(this::ViewPositionEventHandler)
    this.list = AllBinary.newBasicArrayListD()
    nothing
end


function getInstance(::Type{ViewPositionEventHandler})
        return staticGet_SINGLETON(ViewPositionEventHandler)
end


function initViewPositionEventHandler(this::ViewPositionEventHandler)
        jInitBase(:BasicEventHandler, this)
        initFieldsViewPositionEventHandler(this)
        nothing
        nothing
end

function newViewPositionEventHandler()
    initializeJavaClass(ViewPositionEventHandler)
    this = ViewPositionEventHandler()
    initViewPositionEventHandler(this)
    this
end


function addListener(this::ViewPositionEventHandler, layerInterface::jOverloadType(:AllBinaryLayer))
        if !AllBinary.contains(this.list, layerInterface)
            AllBinary.add(this.list, layerInterface)
        end
        nothing
end


function removeAllListeners(this::ViewPositionEventHandler)
        AllBinary.clear(this.list)
        jSuperInvoke(AllBinary.removeAllListeners, BasicEventHandler, this)
        nothing
end


function removeListener(this::ViewPositionEventHandler, eventListenerInterface::jOverloadType(:EventListenerInterface))
        AllBinary.remove(this.list, eventListenerInterface)
        jSuperInvoke(AllBinary.removeListener, BasicEventHandler, this, eventListenerInterface)
        nothing
end


function fireEvent(this::ViewPositionEventHandler, eventObject::jOverloadType(:AllBinaryEventObject))
        let
            local index::Int32 = AllBinary.size(this.list)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            try
                local layerInterface = (this.list.objectArray[index + 1])
                AllBinary.onChangeEvent(layerInterface, (eventObject))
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


function process(this::ViewPositionEventHandler, eventObject::jOverloadType(:AllBinaryEventObject), eventListenerInterface::jOverloadType(:EventListenerInterface))
        local viewPositionEventListenerInterface = ((eventListenerInterface))
        AllBinary.onChangeEvent(viewPositionEventListenerInterface, (eventObject))
        nothing
end

