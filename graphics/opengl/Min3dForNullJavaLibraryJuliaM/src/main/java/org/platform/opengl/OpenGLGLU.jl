# Generated Code Do Not Modify
# package org.platform.opengl
# java-import javax.microedition.khronos.opengles.GL10

mutable struct OpenGLGLU <: JObject
    OpenGLGLU() = new()
end

const OpenGLGLU_instanceValue = Ref{Any}(nothing)
const OpenGLGLU_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLGLU})
    if !OpenGLGLU_instanceSet[]
        OpenGLGLU_instanceSet[] = true
        OpenGLGLU_instanceValue[] = AllBinary.newOpenGLGLU()
    end
    OpenGLGLU_instanceValue[]
end
function staticSet_instance(::Type{OpenGLGLU}, value)
    OpenGLGLU_instanceSet[] = true
    OpenGLGLU_instanceValue[] = value
end

function initFieldsOpenGLGLU(this::OpenGLGLU)
    nothing
end

function initOpenGLGLU(this::OpenGLGLU)
    initFieldsOpenGLGLU(this)
end

function newOpenGLGLU()
    this = OpenGLGLU()
    initOpenGLGLU(this)
    this
end


function getInstance(::Type{OpenGLGLU})
        return staticGet_instance(OpenGLGLU)
end


function gluLookAt(this::OpenGLGLU, gl::jOverloadType(:GL10), eyeX, eyeY, eyeZ, centerX, centerY, centerZ, upX, upY, upZ)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function gluProject(this::OpenGLGLU, gl::jOverloadType(:GL10), objX, objY, objZ, model, modelOffset, project, projectOffset, view, viewOffset, win, winOffset)
        throw(jNewException("RuntimeException", ""))
end


function gluUnProject(this::OpenGLGLU, gl::jOverloadType(:GL10), winX, winY, winZ, model, modelOffset, project, projectOffset, view, viewOffset, obj, objOffset)
        throw(jNewException("RuntimeException", ""))
end


function glFrustumf(this::OpenGLGLU, gl::jOverloadType(:GL10), lt, rt, btm, top, zNear, zFar)
        throw(jNewException("RuntimeException", ""))
        nothing
end

