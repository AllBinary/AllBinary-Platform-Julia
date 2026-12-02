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
# package org.allbinary.game.displayable.canvas
# java-import javax.microedition.lcdui.Canvas
# java-import javax.microedition.lcdui.NullCanvas
# java-import org.allbinary.game.input.PlayerGameInput
# java-import org.allbinary.graphics.displayable.MyCanvas
# java-import org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
# java-import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-interfaces BasicMenuInputProcessor BaseMotionGestureEventListener

# extends PlayerGameInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicMenuInputProcessor <: JObject
    motionGestureEventList::Any
    canvas::Any
    BasicMenuInputProcessor() = new(nothing, nothing)
end


function initFieldsBasicMenuInputProcessor(this::BasicMenuInputProcessor)
    this.motionGestureEventList = AllBinary.newBasicArrayListD()
    this.canvas = staticGet_NULL_CANVAS(NullCanvas)
    nothing
end


function initBasicMenuInputProcessor(this::BasicMenuInputProcessor, gameKeyEventList::jOverloadType(:BasicArrayList), playerInputId, gameCanvas::jOverloadType(:Canvas))
        jInitBase(:PlayerGameInput, this, gameKeyEventList, AllBinary.newBasicArrayListD(), playerInputId)
        initFieldsBasicMenuInputProcessor(this)
        this.canvas = gameCanvas
        nothing
end

function newBasicMenuInputProcessor(gameKeyEventList::jOverloadType(:BasicArrayList), playerInputId, gameCanvas::jOverloadType(:Canvas))
    initializeJavaClass(BasicMenuInputProcessor)
    this = BasicMenuInputProcessor()
    initBasicMenuInputProcessor(this, gameKeyEventList, playerInputId, gameCanvas)
    this
end


function onMotionGestureEvent(this::BasicMenuInputProcessor, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        AllBinary.add(this.motionGestureEventList, motionGestureEvent)
        nothing
end


function onScrolledMotionGestureEvent(this::BasicMenuInputProcessor, motionGestureEvent::jOverloadType(:MotionGestureEvent))
        nothing
        nothing
end


function setCanvas(this::BasicMenuInputProcessor, canvas::jOverloadType(:MyCanvas))
        this.canvas = canvas
        nothing
end


function getCanvas(this::BasicMenuInputProcessor)
        return (this.canvas)
end


function processInputList(this::BasicMenuInputProcessor)
        return -(1 % Int32)
end

