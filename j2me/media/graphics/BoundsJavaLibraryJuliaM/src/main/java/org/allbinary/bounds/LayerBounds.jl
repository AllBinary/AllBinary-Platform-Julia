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
# package org.allbinary.bounds
# java-import org.allbinary.bounds.event.BoundsChangeEvent
# java-import org.allbinary.bounds.event.BoundsChangeEventListener
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.EventStrings
# java-interfaces LayerBounds BoundsChangeEventListener

mutable struct LayerBounds <: JObject
    logUtil::Any
    rectangle::Any
    LayerBounds() = new(nothing, nothing)
end


function initFieldsLayerBounds(this::LayerBounds)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    nothing
end


function initLayerBounds(this::LayerBounds, rectangle::jOverloadType(:Rectangle))
        initFieldsLayerBounds(this)
        this.rectangle = rectangle
        nothing
end

function newLayerBounds(rectangle::jOverloadType(:Rectangle))
    initializeJavaClass(LayerBounds)
    this = LayerBounds()
    initLayerBounds(this, rectangle)
    this
end


function getRectangleP(this::LayerBounds)
        return this.rectangle
end


function visit(this::LayerBounds, boundsVisitorInterface::jOverloadType(:BoundsVisitorInterface))
        nothing
        nothing
end


function onEvent(this::LayerBounds, eventObject::jOverloadType(:AllBinaryEventObject))
        AllBinary.log(ForcedLogUtil, AllBinary.getInstance(EventStrings).PERFORMANCE_MESSAGE, this)
        nothing
end


function onBoundsChangeEvent(this::LayerBounds, boundsChangeEvent::jOverloadType(:BoundsChangeEvent))
        this.rectangle = AllBinary.getRectangle(boundsChangeEvent)
        nothing
end

