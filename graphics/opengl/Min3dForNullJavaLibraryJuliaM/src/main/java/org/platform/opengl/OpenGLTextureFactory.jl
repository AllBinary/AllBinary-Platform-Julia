# Generated Code Do Not Modify
# package org.platform.opengl
# java-import javax.microedition.khronos.opengles.GL10
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.platform.opengles.PlatformTextureBaseFactory

# extends PlatformTextureBaseFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLTextureFactory <: JObject
    gluUtils::Any
    OpenGLTextureFactory() = new(nothing)
end

const OpenGLTextureFactory_instanceValue = Ref{Any}(nothing)
const OpenGLTextureFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLTextureFactory})
    if !OpenGLTextureFactory_instanceSet[]
        OpenGLTextureFactory_instanceSet[] = true
        OpenGLTextureFactory_instanceValue[] = AllBinary.newOpenGLTextureFactory()
    end
    OpenGLTextureFactory_instanceValue[]
end
function staticSet_instance(::Type{OpenGLTextureFactory}, value)
    OpenGLTextureFactory_instanceSet[] = true
    OpenGLTextureFactory_instanceValue[] = value
end

function initFieldsOpenGLTextureFactory(this::OpenGLTextureFactory)
    this.gluUtils = AllBinary.getInstance(OpenGLGLUUtils)
    nothing
end


function getInstance(::Type{OpenGLTextureFactory})
        return staticGet_instance(OpenGLTextureFactory)
end


function initOpenGLTextureFactory(this::OpenGLTextureFactory)
        jInitBase(:PlatformTextureBaseFactory, this)
        initFieldsOpenGLTextureFactory(this)
        nothing
        nothing
end

function newOpenGLTextureFactory()
    initializeJavaClass(OpenGLTextureFactory)
    this = OpenGLTextureFactory()
    initOpenGLTextureFactory(this)
    this
end


function load(this::OpenGLTextureFactory, gl::jOverloadType(:GL10), target, level, image::jOverloadType(:Image), border, flip)
        throw(jNewException("RuntimeException", ""))
        nothing
end

