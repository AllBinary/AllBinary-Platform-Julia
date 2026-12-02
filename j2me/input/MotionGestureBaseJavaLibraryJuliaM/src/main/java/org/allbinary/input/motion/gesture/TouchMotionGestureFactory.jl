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
# package org.allbinary.input.motion.gesture
# java-import org.allbinary.game.input.InputFactory
# java-import org.allbinary.logic.NullUtil

mutable struct TouchMotionGestureFactory <: JObject
    LEFT::Any
    RIGHT::Any
    UP::Any
    DOWN::Any
    PRESSED::Any
    RELEASED::Any
    DIAGONAL_DOWN_RIGHT::Any
    DIAGONAL_DOWN_LEFT::Any
    DIAGONAL_UP_RIGHT::Any
    DIAGONAL_UP_LEFT::Any
    SCROLL_UP::Any
    SCROLL_DOWN::Any
    NO_MOTION::Any
    LAST_MOTION::Any
    TouchMotionGestureFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const TouchMotionGestureFactory_instanceValue = Ref{Any}(nothing)
const TouchMotionGestureFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{TouchMotionGestureFactory})
    if !TouchMotionGestureFactory_instanceSet[]
        TouchMotionGestureFactory_instanceSet[] = true
        TouchMotionGestureFactory_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    TouchMotionGestureFactory_instanceValue[]
end
function staticSet_instance(::Type{TouchMotionGestureFactory}, value)
    TouchMotionGestureFactory_instanceSet[] = true
    TouchMotionGestureFactory_instanceValue[] = value
end

function initFieldsTouchMotionGestureFactory(this::TouchMotionGestureFactory)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    nothing
end


function getInstance(::Type{TouchMotionGestureFactory})
        if staticGet_instance(TouchMotionGestureFactory) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(TouchMotionGestureFactory, AllBinary.newTouchMotionGestureFactory())
        end
        return (staticGet_instance(TouchMotionGestureFactory))
end


function initTouchMotionGestureFactory(this::TouchMotionGestureFactory)
        initFieldsTouchMotionGestureFactory(this)
        local MAX::Int32 = AllBinary.getInstance(InputFactory).MAX
        this.LEFT = AllBinary.newMotionGestureInput(MAX - (3 % Int32), "Left Touch")
        this.RIGHT = AllBinary.newMotionGestureInput(MAX - (4 % Int32), "Right Touch")
        this.UP = AllBinary.newMotionGestureInput(MAX - (5 % Int32), "Up Touch")
        this.DOWN = AllBinary.newMotionGestureInput(MAX - (6 % Int32), "Down Touch")
        this.PRESSED = AllBinary.newMotionGestureInput(MAX - (7 % Int32), "Screen Press")
        this.RELEASED = AllBinary.newMotionGestureInput(MAX - (8 % Int32), "Released")
        this.DIAGONAL_DOWN_RIGHT = AllBinary.newMotionGestureInput(MAX - (9 % Int32), "Diagonal Dn R")
        this.DIAGONAL_DOWN_LEFT = AllBinary.newMotionGestureInput(MAX - (10 % Int32), "Diagonal Dn L")
        this.DIAGONAL_UP_RIGHT = AllBinary.newMotionGestureInput(MAX - (11 % Int32), "Diagonal Up R")
        this.DIAGONAL_UP_LEFT = AllBinary.newMotionGestureInput(MAX - (12 % Int32), "Diagonal Up L")
        this.SCROLL_UP = AllBinary.newMotionGestureInput(MAX - (13 % Int32), "Scroll Up")
        this.SCROLL_DOWN = AllBinary.newMotionGestureInput(MAX - (14 % Int32), "Scroll Down")
        this.NO_MOTION = AllBinary.newMotionGestureInput(MAX - (2 % Int32), "No Motion")
        this.LAST_MOTION = AllBinary.newMotionGestureInput(MAX - (19 % Int32), "Last Motion")
        nothing
end

function newTouchMotionGestureFactory()
    initializeJavaClass(TouchMotionGestureFactory)
    this = TouchMotionGestureFactory()
    initTouchMotionGestureFactory(this)
    this
end

