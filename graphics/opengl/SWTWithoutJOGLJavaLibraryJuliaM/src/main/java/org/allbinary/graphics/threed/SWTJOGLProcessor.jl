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
# package org.allbinary.graphics.threed
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.midlet.MIDlet
# java-interfaces SWTJOGLProcessor Runnable

#SWTWithoutJOGL
mutable struct SWTJOGLProcessor <: JObject
    glHolder::Any
    SWTJOGLProcessor() = new(nothing)
end

const SWTJOGLProcessor_instanceValue = Ref{Any}(nothing)
const SWTJOGLProcessor_instanceSet = Ref(false)
function staticGet_instance(::Type{SWTJOGLProcessor})
    if !SWTJOGLProcessor_instanceSet[]
        SWTJOGLProcessor_instanceSet[] = true
        SWTJOGLProcessor_instanceValue[] = AllBinary.newSWTJOGLProcessor()
    end
    SWTJOGLProcessor_instanceValue[]
end
function staticSet_instance(::Type{SWTJOGLProcessor}, value)
    SWTJOGLProcessor_instanceSet[] = true
    SWTJOGLProcessor_instanceValue[] = value
end

function initFieldsSWTJOGLProcessor(this::SWTJOGLProcessor)
    this.glHolder = (let jObject = JAnonymous_org_allbinary_graphics_threed_SWTJOGLProcessor_1()
    jObject.jmethod1 = function (jAnonThis, renderer)
            nothing
        nothing
    end
    jAnonymousInit(jObject, :GLHolder)
    jObject
end)
    nothing
end

function initSWTJOGLProcessor(this::SWTJOGLProcessor)
    initFieldsSWTJOGLProcessor(this)
end

function newSWTJOGLProcessor()
    this = SWTJOGLProcessor()
    initSWTJOGLProcessor(this)
    this
end


function getInstance(::Type{SWTJOGLProcessor})
        return staticGet_instance(SWTJOGLProcessor)
end


function init(this::SWTJOGLProcessor, display, comp)
        nothing
        nothing
end


function isHolderCreated(this::SWTJOGLProcessor)
        return this.glHolder.isCreated
end


function setRenderer(this::SWTJOGLProcessor, renderer)
        nothing
        nothing
end


function isJOGL(this::SWTJOGLProcessor)
        return false
end


function createSurface(this::SWTJOGLProcessor)
        nothing
        nothing
end


function onSurfaceCreated(this::SWTJOGLProcessor)
        nothing
        nothing
end


function onSurfaceChangedForEvent(this::SWTJOGLProcessor, event)
        nothing
        nothing
end


function onSurfaceChanged(this::SWTJOGLProcessor)
        nothing
        nothing
end


function onSurfaceChangedWH(this::SWTJOGLProcessor, width, height)
        nothing
        nothing
end


function addListener(this::SWTJOGLProcessor)
        nothing
        nothing
end


function addListeners(this::SWTJOGLProcessor, midlet::jOverloadType(:MIDlet))
        nothing
        nothing
end


function run(this::SWTJOGLProcessor)
        nothing
        nothing
end


function clear(this::SWTJOGLProcessor)
        nothing
        nothing
end


function setCustom(this::SWTJOGLProcessor, width, height, ratio)
        nothing
        nothing
end


function setRatioProcessor(this::SWTJOGLProcessor, ratioProcessor::jOverloadType(:RatioProcessor))
        nothing
        nothing
end


function charWidth(this::SWTJOGLProcessor, font::jOverloadType(:Font), ch)
        throw(jNewException("RuntimeException", ""))
end


function charsWidth(this::SWTJOGLProcessor, font::jOverloadType(:Font), ch, offset, length)
        throw(jNewException("RuntimeException", ""))
end


function stringWidth(this::SWTJOGLProcessor, font::jOverloadType(:Font), str)
        throw(jNewException("RuntimeException", ""))
end


function substringWidth(this::SWTJOGLProcessor, font::jOverloadType(:Font), str, offset, len)
        throw(jNewException("RuntimeException", ""))
end

# extends GLHolder: Java anonymous class
mutable struct JAnonymous_org_allbinary_graphics_threed_SWTJOGLProcessor_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_graphics_threed_SWTJOGLProcessor_1() = new()
end
function run(this::JAnonymous_org_allbinary_graphics_threed_SWTJOGLProcessor_1, renderer)
    this.jmethod1(this, renderer)
end

