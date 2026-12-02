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

mutable struct TrackballMotionGestureFactory <: JObject
    LEFT::Any
    RIGHT::Any
    UP::Any
    DOWN::Any
    TrackballMotionGestureFactory() = new(nothing, nothing, nothing, nothing)
end

const TrackballMotionGestureFactory_instanceValue = Ref{Any}(nothing)
const TrackballMotionGestureFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{TrackballMotionGestureFactory})
    if !TrackballMotionGestureFactory_instanceSet[]
        TrackballMotionGestureFactory_instanceSet[] = true
        TrackballMotionGestureFactory_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    TrackballMotionGestureFactory_instanceValue[]
end
function staticSet_instance(::Type{TrackballMotionGestureFactory}, value)
    TrackballMotionGestureFactory_instanceSet[] = true
    TrackballMotionGestureFactory_instanceValue[] = value
end

function initFieldsTrackballMotionGestureFactory(this::TrackballMotionGestureFactory)
    
    
    
    
    nothing
end


function getInstance(::Type{TrackballMotionGestureFactory})
        if staticGet_instance(TrackballMotionGestureFactory) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(TrackballMotionGestureFactory, AllBinary.newTrackballMotionGestureFactory())
        end
        return (staticGet_instance(TrackballMotionGestureFactory))
end


function initTrackballMotionGestureFactory(this::TrackballMotionGestureFactory)
        initFieldsTrackballMotionGestureFactory(this)
        local MAX::Int32 = AllBinary.getInstance(InputFactory).MAX
        this.LEFT = AllBinary.newMotionGestureInput(MAX - (26 % Int32), "L Trackball")
        this.RIGHT = AllBinary.newMotionGestureInput(MAX - (27 % Int32), "R Trackball")
        this.UP = AllBinary.newMotionGestureInput(MAX - (28 % Int32), "Up Trackball")
        this.DOWN = AllBinary.newMotionGestureInput(MAX - (29 % Int32), "D Trackball")
        nothing
end

function newTrackballMotionGestureFactory()
    initializeJavaClass(TrackballMotionGestureFactory)
    this = TrackballMotionGestureFactory()
    initTrackballMotionGestureFactory(this)
    this
end

