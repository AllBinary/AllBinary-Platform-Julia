# Generated Code Do Not Modify
# package org.platform.graphics
# java-import org.allbinary.image.opengles.OpenGLImageUtilBase

# extends OpenGLImageUtilBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLImageUtil <: JObject
    OpenGLImageUtil() = new()
end

const OpenGLImageUtil_instanceValue = Ref{Any}(nothing)
const OpenGLImageUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLImageUtil})
    if !OpenGLImageUtil_instanceSet[]
        OpenGLImageUtil_instanceSet[] = true
        OpenGLImageUtil_instanceValue[] = AllBinary.newOpenGLImageUtil()
    end
    OpenGLImageUtil_instanceValue[]
end
function staticSet_instance(::Type{OpenGLImageUtil}, value)
    OpenGLImageUtil_instanceSet[] = true
    OpenGLImageUtil_instanceValue[] = value
end

function initFieldsOpenGLImageUtil(this::OpenGLImageUtil)
    nothing
end

function initOpenGLImageUtil(this::OpenGLImageUtil)
    jInitBase(:OpenGLImageUtilBase, this)
    initFieldsOpenGLImageUtil(this)
end

function newOpenGLImageUtil()
    this = OpenGLImageUtil()
    initOpenGLImageUtil(this)
    this
end


function getInstance(::Type{OpenGLImageUtil})
        return staticGet_instance(OpenGLImageUtil)
end

