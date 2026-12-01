# Generated Code Do Not Modify
# package org.allbinary.image.opengles

mutable struct OpenGLStrings <: JObject
    GL_ERROR_LABEL::Any
    SET::Any
    OpenGLStrings() = new()
end

const OpenGLStrings_instanceValue = Ref{Any}(nothing)
const OpenGLStrings_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLStrings})
    if !OpenGLStrings_instanceSet[]
        OpenGLStrings_instanceSet[] = true
        OpenGLStrings_instanceValue[] = newOpenGLStrings()
    end
    OpenGLStrings_instanceValue[]
end
function staticSet_instance(::Type{OpenGLStrings}, value)
    OpenGLStrings_instanceSet[] = true
    OpenGLStrings_instanceValue[] = value
end

function initFieldsOpenGLStrings(this::OpenGLStrings)
    this.GL_ERROR_LABEL = nothing
    this.SET = nothing
    this.GL_ERROR_LABEL = "GLError: "
    this.SET = "set(GL10)"
    nothing
end

function initOpenGLStrings(this::OpenGLStrings)
    initFieldsOpenGLStrings(this)
end

function newOpenGLStrings()
    this = OpenGLStrings()
    initOpenGLStrings(this)
    this
end


function getInstance(::Type{OpenGLStrings})
        return staticGet_instance(OpenGLStrings)
end

