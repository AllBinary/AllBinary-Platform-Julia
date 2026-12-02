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
# package org.allbinary.input.gyro
# java-import org.allbinary.game.input.InputFactory
# java-import org.allbinary.input.motion.gesture.MotionGestureInput
# java-import org.allbinary.logic.NullUtil

mutable struct OrientationMotionGestureFactory <: JObject
    LEFT::Any
    RIGHT::Any
    UP::Any
    DOWN::Any
    ROLL_LEFT::Any
    ROLL_RIGHT::Any
    OrientationMotionGestureFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end

const OrientationMotionGestureFactory_instanceValue = Ref{Any}(nothing)
const OrientationMotionGestureFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{OrientationMotionGestureFactory})
    if !OrientationMotionGestureFactory_instanceSet[]
        OrientationMotionGestureFactory_instanceSet[] = true
        OrientationMotionGestureFactory_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    OrientationMotionGestureFactory_instanceValue[]
end
function staticSet_instance(::Type{OrientationMotionGestureFactory}, value)
    OrientationMotionGestureFactory_instanceSet[] = true
    OrientationMotionGestureFactory_instanceValue[] = value
end

function initFieldsOrientationMotionGestureFactory(this::OrientationMotionGestureFactory)
    
    
    
    
    
    
    nothing
end


function getInstance(::Type{OrientationMotionGestureFactory})
        if staticGet_instance(OrientationMotionGestureFactory) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(OrientationMotionGestureFactory, AllBinary.newOrientationMotionGestureFactory())
        end
        return (staticGet_instance(OrientationMotionGestureFactory))
end


function initOrientationMotionGestureFactory(this::OrientationMotionGestureFactory)
        initFieldsOrientationMotionGestureFactory(this)
        local MAX::Int32 = AllBinary.getInstance(InputFactory).MAX
        this.LEFT = AllBinary.newMotionGestureInput(MAX - (20 % Int32), "Left Orient")
        this.RIGHT = AllBinary.newMotionGestureInput(MAX - (21 % Int32), "Right Orient")
        this.UP = AllBinary.newMotionGestureInput(MAX - (22 % Int32), "Up Orient")
        this.DOWN = AllBinary.newMotionGestureInput(MAX - (23 % Int32), "Down Orient")
        this.ROLL_LEFT = AllBinary.newMotionGestureInput(MAX - (24 % Int32), "Roll Left")
        this.ROLL_RIGHT = AllBinary.newMotionGestureInput(MAX - (25 % Int32), "Roll Right")
        nothing
end

function newOrientationMotionGestureFactory()
    initializeJavaClass(OrientationMotionGestureFactory)
    this = OrientationMotionGestureFactory()
    initOrientationMotionGestureFactory(this)
    this
end

