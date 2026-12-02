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
# package org.allbinary.game.ag.ai
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.time.NoTimeDelayHelper
# java-import org.allbinary.util.ABHashtable

mutable struct BasicProbabilityAIDataFactory <: JObject
    BasicProbabilityAIDataFactory() = new()
end


function initFieldsBasicProbabilityAIDataFactory(this::BasicProbabilityAIDataFactory)
    nothing
end

function initBasicProbabilityAIDataFactory(this::BasicProbabilityAIDataFactory)
    initFieldsBasicProbabilityAIDataFactory(this)
end

function newBasicProbabilityAIDataFactory()
    this = BasicProbabilityAIDataFactory()
    initBasicProbabilityAIDataFactory(this)
    this
end


function getInstance(this::BasicProbabilityAIDataFactory)
        local likelyhoodIntegerArray = jNewArrayOf(Vector{Int32}, jAdd(staticGet_KEY_NUM9(Canvas), (1 % Int32)), () -> jNewArray(Int32, (2 % Int32), nothing))
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        likelyhoodIntegerArray[staticGet_UP(Canvas) + 1][(0 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32))
        likelyhoodIntegerArray[staticGet_UP(Canvas) + 1][(1 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32))
        likelyhoodIntegerArray[staticGet_DOWN(Canvas) + 1][(0 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32))
        likelyhoodIntegerArray[staticGet_DOWN(Canvas) + 1][(1 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (14 % Int32))
        likelyhoodIntegerArray[staticGet_LEFT(Canvas) + 1][(0 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (14 % Int32))
        likelyhoodIntegerArray[staticGet_LEFT(Canvas) + 1][(1 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (18 % Int32))
        likelyhoodIntegerArray[staticGet_RIGHT(Canvas) + 1][(0 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (18 % Int32))
        likelyhoodIntegerArray[staticGet_RIGHT(Canvas) + 1][(1 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (22 % Int32))
        likelyhoodIntegerArray[staticGet_KEY_NUM7(Canvas) + 1][(0 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (22 % Int32))
        likelyhoodIntegerArray[staticGet_KEY_NUM7(Canvas) + 1][(1 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (26 % Int32))
        likelyhoodIntegerArray[staticGet_KEY_NUM9(Canvas) + 1][(0 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (26 % Int32))
        likelyhoodIntegerArray[staticGet_KEY_NUM9(Canvas) + 1][(1 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (30 % Int32))
        likelyhoodIntegerArray[staticGet_KEY_NUM1(Canvas) + 1][(0 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (30 % Int32))
        likelyhoodIntegerArray[staticGet_KEY_NUM1(Canvas) + 1][(1 % Int32) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (40 % Int32))
        local repeatLikelyhoodIntegerArray = jNewArray(Int32, jAdd(staticGet_KEY_NUM9(Canvas), (1 % Int32)), nothing)
        repeatLikelyhoodIntegerArray[staticGet_UP(Canvas) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32))
        repeatLikelyhoodIntegerArray[staticGet_DOWN(Canvas) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32))
        repeatLikelyhoodIntegerArray[staticGet_LEFT(Canvas) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32))
        repeatLikelyhoodIntegerArray[staticGet_RIGHT(Canvas) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32))
        repeatLikelyhoodIntegerArray[staticGet_KEY_NUM7(Canvas) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32))
        repeatLikelyhoodIntegerArray[staticGet_KEY_NUM9(Canvas) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (0 % Int32))
        repeatLikelyhoodIntegerArray[staticGet_KEY_NUM1(Canvas) + 1] = AllBinary.getAt(smallIntegerSingletonFactory, (10 % Int32))
        local inputProbability = AllBinary.newInputProbability(likelyhoodIntegerArray, repeatLikelyhoodIntegerArray, (42 % Int32), staticGet_SINGLETON(NoTimeDelayHelper))
        return AllBinary.toHashtable(inputProbability)
end

