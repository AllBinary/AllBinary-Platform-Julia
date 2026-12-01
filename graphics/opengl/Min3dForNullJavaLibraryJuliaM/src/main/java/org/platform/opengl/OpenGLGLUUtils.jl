# Generated Code Do Not Modify
# package org.platform.opengl

mutable struct OpenGLGLUUtils <: JObject
    OpenGLGLUUtils() = new()
end

const OpenGLGLUUtils_instanceValue = Ref{Any}(nothing)
const OpenGLGLUUtils_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLGLUUtils})
    if !OpenGLGLUUtils_instanceSet[]
        OpenGLGLUUtils_instanceSet[] = true
        OpenGLGLUUtils_instanceValue[] = newOpenGLGLUUtils()
    end
    OpenGLGLUUtils_instanceValue[]
end
function staticSet_instance(::Type{OpenGLGLUUtils}, value)
    OpenGLGLUUtils_instanceSet[] = true
    OpenGLGLUUtils_instanceValue[] = value
end

function initFieldsOpenGLGLUUtils(this::OpenGLGLUUtils)
    nothing
end

function initOpenGLGLUUtils(this::OpenGLGLUUtils)
    initFieldsOpenGLGLUUtils(this)
end

function newOpenGLGLUUtils()
    this = OpenGLGLUUtils()
    initOpenGLGLUUtils(this)
    this
end


function getInstance(::Type{OpenGLGLUUtils})
        return staticGet_instance(OpenGLGLUUtils)
end


function makeByteBuffer(this::OpenGLGLUUtils, bmp, flip)
        throw(jNewException("RuntimeException", ""))
end


function texImage2D(this::OpenGLGLUUtils, gl, glVersion, target, level, generateMipMap, openGLESImage, border, flip)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function texImage2D(this::OpenGLGLUUtils, gl, glVersion, target, level, generateMipMap, bitmap, border, flip)
        throw(jNewException("RuntimeException", ""))
        nothing
end

