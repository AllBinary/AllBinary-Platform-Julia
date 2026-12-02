#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.emulator.swt
# java-import org.allbinary.thread.NullRunnable
# java-import org.eclipse.swt.widgets.Display

mutable struct SWTProcessor <: JObject
    runnable::Any
    SWTProcessor() = new(nothing)
end

const SWTProcessor_instanceValue = Ref{Any}(nothing)
const SWTProcessor_instanceSet = Ref(false)
function staticGet_instance(::Type{SWTProcessor})
    if !SWTProcessor_instanceSet[]
        SWTProcessor_instanceSet[] = true
        SWTProcessor_instanceValue[] = AllBinary.newSWTProcessor()
    end
    SWTProcessor_instanceValue[]
end
function staticSet_instance(::Type{SWTProcessor}, value)
    SWTProcessor_instanceSet[] = true
    SWTProcessor_instanceValue[] = value
end

function initFieldsSWTProcessor(this::SWTProcessor)
    this.runnable = AllBinary.getInstance(NullRunnable)
    nothing
end


function getInstance(::Type{SWTProcessor})
        return staticGet_instance(SWTProcessor)
end


function initSWTProcessor(this::SWTProcessor)
        initFieldsSWTProcessor(this)
        nothing
        nothing
end

function newSWTProcessor()
    initializeJavaClass(SWTProcessor)
    this = SWTProcessor()
    initSWTProcessor(this)
    this
end


function process(this::SWTProcessor, display::jOverloadType(:Display))
        AllBinary.sleep(display)
        nothing
end

