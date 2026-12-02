# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
# java-import javax.microedition.khronos.opengles.GL10
# java-import org.allbinary.string.CommonStrings

mutable struct OpenGLObject3dProcessor <: JObject
    commonStrings::Any
    OpenGLObject3dProcessor() = new(nothing)
end


function initFieldsOpenGLObject3dProcessor(this::OpenGLObject3dProcessor)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    nothing
end

function initOpenGLObject3dProcessor(this::OpenGLObject3dProcessor)
    initFieldsOpenGLObject3dProcessor(this)
end

function newOpenGLObject3dProcessor()
    this = OpenGLObject3dProcessor()
    initOpenGLObject3dProcessor(this)
    this
end


function process(this::OpenGLObject3dProcessor, gl::jOverloadType(:GL10), object3d)
        nothing
        nothing
end


function process(this::OpenGLObject3dProcessor, gl::jOverloadType(:GL10), object3d, index)
        nothing
        nothing
end

