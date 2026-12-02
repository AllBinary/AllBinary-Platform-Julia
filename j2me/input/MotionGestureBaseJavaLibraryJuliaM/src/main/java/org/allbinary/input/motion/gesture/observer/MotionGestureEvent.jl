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
# package org.allbinary.input.motion.gesture.observer
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
# java-import org.allbinary.TsUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.string.CommonLabels

# extends AllBinaryEventObject: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MotionGestureEvent <: JObject
    motionGesture::Any
    id::Int32
    previousPoint::Any
    currentPoint::Any
    commonLabels::Any
    MotionGestureEvent() = new(nothing, Int32(0), nothing, nothing, nothing)
end

const MotionGestureEvent_PREVIOUSValue = Ref{Any}(nothing)
const MotionGestureEvent_PREVIOUSSet = Ref(false)
function staticGet_PREVIOUS(::Type{MotionGestureEvent})
    if !MotionGestureEvent_PREVIOUSSet[]
        MotionGestureEvent_PREVIOUSSet[] = true
        MotionGestureEvent_PREVIOUSValue[] = " Previous: "
    end
    MotionGestureEvent_PREVIOUSValue[]
end
function staticSet_PREVIOUS(::Type{MotionGestureEvent}, value)
    MotionGestureEvent_PREVIOUSSet[] = true
    MotionGestureEvent_PREVIOUSValue[] = value
end
const MotionGestureEvent_HASHCODEValue = Ref{Any}(nothing)
const MotionGestureEvent_HASHCODESet = Ref(false)
function staticGet_HASHCODE(::Type{MotionGestureEvent})
    if !MotionGestureEvent_HASHCODESet[]
        MotionGestureEvent_HASHCODESet[] = true
        MotionGestureEvent_HASHCODEValue[] = " hashcode: "
    end
    MotionGestureEvent_HASHCODEValue[]
end
function staticSet_HASHCODE(::Type{MotionGestureEvent}, value)
    MotionGestureEvent_HASHCODESet[] = true
    MotionGestureEvent_HASHCODEValue[] = value
end

function initFieldsMotionGestureEvent(this::MotionGestureEvent)
    this.motionGesture = AllBinary.getInstance(TouchMotionGestureFactory).NO_MOTION
    
    this.previousPoint = AllBinary.getInstance(PointFactory).ZERO_ZERO
    this.currentPoint = AllBinary.getInstance(PointFactory).ZERO_ZERO
    this.commonLabels = AllBinary.getInstance(CommonLabels)
    nothing
end


function initMotionGestureEvent(this::MotionGestureEvent, source, id, motionGesture::jOverloadType(:MotionGestureInput))
        jInitBase(:AllBinaryEventObject, this, source)
        initFieldsMotionGestureEvent(this)
        this.id = id
        AllBinary.setMotionGesture(this, motionGesture)
        nothing
end

function newMotionGestureEvent(source, id, motionGesture::jOverloadType(:MotionGestureInput))
    initializeJavaClass(MotionGestureEvent)
    this = MotionGestureEvent()
    initMotionGestureEvent(this, source, id, motionGesture)
    this
end


function getMotionGesture(this::MotionGestureEvent)
        return this.motionGesture
end


function setMotionGesture(this::MotionGestureEvent, motionGesture::jOverloadType(:MotionGestureInput))
        this.motionGesture = motionGesture
        nothing
end


function getPreviousPoint(this::MotionGestureEvent)
        return this.previousPoint
end


function setPreviousPoint(this::MotionGestureEvent, previousPoint::jOverloadType(:GPoint))
        this.previousPoint = previousPoint
        nothing
end


function getCurrentPoint(this::MotionGestureEvent)
        return this.currentPoint
end


function setCurrentPoint(this::MotionGestureEvent, currentPoint::jOverloadType(:GPoint))
        this.currentPoint = currentPoint
        nothing
end


function toString(this::MotionGestureEvent)
        local stringBuffer = AllBinary.newStringMaker()
        local stringUtil = AllBinary.getInstance(StringUtil)
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, this.motionGesture))
        AllBinary.append(stringBuffer, this.commonLabels.CURRENT)
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, this.currentPoint))
        AllBinary.append(stringBuffer, staticGet_PREVIOUS(MotionGestureEvent))
        AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, this.previousPoint))
        AllBinary.append(stringBuffer, staticGet_HASHCODE(MotionGestureEvent))
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.hashCode(AllBinary.getInstance(TsUtil), this)))
        return AllBinary.toString(stringBuffer)
end


function getId(this::MotionGestureEvent)
        return this.id
end

