# Generated Code Do Not Modify
# package org.platform.opengl

# extends PlatformTextureBaseFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLTextureFactory <: JObject
    gluUtils::Any
    OpenGLTextureFactory() = new()
end

const OpenGLTextureFactory_instanceValue = Ref{Any}(nothing)
const OpenGLTextureFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLTextureFactory})
    if !OpenGLTextureFactory_instanceSet[]
        OpenGLTextureFactory_instanceSet[] = true
        OpenGLTextureFactory_instanceValue[] = newOpenGLTextureFactory()
    end
    OpenGLTextureFactory_instanceValue[]
end
function staticSet_instance(::Type{OpenGLTextureFactory}, value)
    OpenGLTextureFactory_instanceSet[] = true
    OpenGLTextureFactory_instanceValue[] = value
end

function initFieldsOpenGLTextureFactory(this::OpenGLTextureFactory)
    this.gluUtils = nothing
    this.gluUtils = AllBinary.getInstance(OpenGLGLUUtils)
    nothing
end


function getInstance(::Type{OpenGLTextureFactory})
        return staticGet_instance(OpenGLTextureFactory)
end


function initOpenGLTextureFactory(this::OpenGLTextureFactory)
        initPlatformTextureBaseFactory(this)
        initFieldsOpenGLTextureFactory(this)
        nothing
        nothing
end

function newOpenGLTextureFactory()
    this = OpenGLTextureFactory()
    initOpenGLTextureFactory(this)
    this
end


function load(this::OpenGLTextureFactory, gl, target, level, image, border, flip)
        throw(jNewException("RuntimeException", ""))
        nothing
end

