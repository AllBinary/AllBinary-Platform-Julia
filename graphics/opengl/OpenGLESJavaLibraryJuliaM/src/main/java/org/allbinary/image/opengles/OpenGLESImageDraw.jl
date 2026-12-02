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
# package org.allbinary.image.opengles
# java-import javax.microedition.khronos.opengles.GL10

mutable struct OpenGLESImageDraw <: JObject
    OpenGLESImageDraw() = new()
end

const OpenGLESImageDraw_instanceValue = Ref{Any}(nothing)
const OpenGLESImageDraw_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLESImageDraw})
    if !OpenGLESImageDraw_instanceSet[]
        OpenGLESImageDraw_instanceSet[] = true
        OpenGLESImageDraw_instanceValue[] = AllBinary.newOpenGLESImageDraw()
    end
    OpenGLESImageDraw_instanceValue[]
end
function staticSet_instance(::Type{OpenGLESImageDraw}, value)
    OpenGLESImageDraw_instanceSet[] = true
    OpenGLESImageDraw_instanceValue[] = value
end

function initFieldsOpenGLESImageDraw(this::OpenGLESImageDraw)
    nothing
end

function initOpenGLESImageDraw(this::OpenGLESImageDraw)
    initFieldsOpenGLESImageDraw(this)
end

function newOpenGLESImageDraw()
    this = OpenGLESImageDraw()
    initOpenGLESImageDraw(this)
    this
end


function getInstance(::Type{OpenGLESImageDraw})
        return staticGet_instance(OpenGLESImageDraw)
end


function drawRegion(this::OpenGLESImageDraw, gl::jOverloadType(:GL10), viewHeight, x_src, y_src, width, height, x, y, z)
        nothing
        nothing
end


function draw(this::OpenGLESImageDraw, gl::jOverloadType(:GL10), x, y, z)
        nothing
        nothing
end

