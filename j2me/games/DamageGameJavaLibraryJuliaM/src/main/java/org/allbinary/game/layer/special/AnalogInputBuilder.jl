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
# package org.allbinary.game.layer.special
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.game.input.GameInputProcessor

mutable struct AnalogInputBuilder <: JObject
    AnalogInputBuilder() = new()
end

const AnalogInputBuilder_instanceValue = Ref{Any}(nothing)
const AnalogInputBuilder_instanceSet = Ref(false)
function staticGet_instance(::Type{AnalogInputBuilder})
    if !AnalogInputBuilder_instanceSet[]
        AnalogInputBuilder_instanceSet[] = true
        AnalogInputBuilder_instanceValue[] = AllBinary.newAnalogInputBuilder()
    end
    AnalogInputBuilder_instanceValue[]
end
function staticSet_instance(::Type{AnalogInputBuilder}, value)
    AnalogInputBuilder_instanceSet[] = true
    AnalogInputBuilder_instanceValue[] = value
end

function initFieldsAnalogInputBuilder(this::AnalogInputBuilder)
    nothing
end

function initAnalogInputBuilder(this::AnalogInputBuilder)
    initFieldsAnalogInputBuilder(this)
end

function newAnalogInputBuilder()
    this = AnalogInputBuilder()
    initAnalogInputBuilder(this)
    this
end


function getInstance(::Type{AnalogInputBuilder})
        return staticGet_instance(AnalogInputBuilder)
end


function disable(this::AnalogInputBuilder, inputProcessorArray, collidableDestroyableDamageableLayer::jOverloadType(:CollidableDestroyableDamageableLayer))
        inputProcessorArray[staticGet_UP(Canvas) + 1] = AllBinary.newSpecialUpGameInputProcessor(collidableDestroyableDamageableLayer)
        inputProcessorArray[staticGet_DOWN(Canvas) + 1] = AllBinary.newSpecialDownGameInputProcessor(collidableDestroyableDamageableLayer)
        inputProcessorArray[staticGet_RIGHT(Canvas) + 1] = AllBinary.newSpecialRightGameInputProcessor(collidableDestroyableDamageableLayer)
        inputProcessorArray[staticGet_LEFT(Canvas) + 1] = AllBinary.newSpecialLeftGameInputProcessor(collidableDestroyableDamageableLayer)
        inputProcessorArray[staticGet_KEY_NUM0(Canvas) + 1] = AllBinary.newSpecial1GameInputProcessor(collidableDestroyableDamageableLayer)
        inputProcessorArray[staticGet_KEY_NUM5(Canvas) + 1] = AllBinary.newSpecial3GameInputProcessor(collidableDestroyableDamageableLayer)
        nothing
end


function enable(this::AnalogInputBuilder, inputProcessorArray, collidableDestroyableDamageableLayer::jOverloadType(:CollidableDestroyableDamageableLayer))
        inputProcessorArray[staticGet_UP(Canvas) + 1] = AllBinary.newSpecialAnalogUpGameInputProcessor(collidableDestroyableDamageableLayer)
        inputProcessorArray[staticGet_DOWN(Canvas) + 1] = AllBinary.newSpecialAnalogDownGameInputProcessor(collidableDestroyableDamageableLayer)
        inputProcessorArray[staticGet_RIGHT(Canvas) + 1] = AllBinary.newSpecialAnalogRightGameInputProcessor(collidableDestroyableDamageableLayer)
        inputProcessorArray[staticGet_LEFT(Canvas) + 1] = AllBinary.newSpecialAnalogLeftGameInputProcessor(collidableDestroyableDamageableLayer)
        inputProcessorArray[staticGet_KEY_NUM0(Canvas) + 1] = AllBinary.newSpecialAnalogLeftTriggerGameInputProcessor(collidableDestroyableDamageableLayer)
        inputProcessorArray[staticGet_KEY_NUM5(Canvas) + 1] = AllBinary.newSpecialAnalogRightTriggerGameInputProcessor(collidableDestroyableDamageableLayer)
        nothing
end

