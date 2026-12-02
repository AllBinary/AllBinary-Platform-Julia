# Generated Code Do Not Modify
# package org.allbinary.graphics
# java-import java.io.IOException
# java-import java.io.InputStream
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.platform.graphics.PlatformBitmapBase
# java-import org.allbinary.platform.graphics.PlatformBitmapBaseFactory

# extends PlatformBitmapBaseFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLBitmapFactory <: JObject
    ARGB_8888::Any
    OpenGLBitmapFactory() = new(nothing)
end

const OpenGLBitmapFactory_instanceValue = Ref{Any}(nothing)
const OpenGLBitmapFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLBitmapFactory})
    if !OpenGLBitmapFactory_instanceSet[]
        OpenGLBitmapFactory_instanceSet[] = true
        OpenGLBitmapFactory_instanceValue[] = AllBinary.newOpenGLBitmapFactory()
    end
    OpenGLBitmapFactory_instanceValue[]
end
function staticSet_instance(::Type{OpenGLBitmapFactory}, value)
    OpenGLBitmapFactory_instanceSet[] = true
    OpenGLBitmapFactory_instanceValue[] = value
end

function initFieldsOpenGLBitmapFactory(this::OpenGLBitmapFactory)
    this.ARGB_8888 = AllBinary.newOpenGLBitmapConfig(AllBinary.getInstance(NullUtil).NULL_OBJECT)
    nothing
end

function initOpenGLBitmapFactory(this::OpenGLBitmapFactory)
    jInitBase(:PlatformBitmapBaseFactory, this)
    initFieldsOpenGLBitmapFactory(this)
end

function newOpenGLBitmapFactory()
    this = OpenGLBitmapFactory()
    initOpenGLBitmapFactory(this)
    this
end


function getInstance(::Type{OpenGLBitmapFactory})
        return staticGet_instance(OpenGLBitmapFactory)
end


function createBitmap(this::OpenGLBitmapFactory, width, height, config::jOverloadType(:OpenGLBitmapConfig))
        return AllBinary.newOpenGLBitmap(AllBinary.getInstance(NullUtil).NULL_OBJECT)
end


function decodeStream(this::OpenGLBitmapFactory, inputStream::jOverloadType(:InputStream))
        return AllBinary.newOpenGLBitmap(AllBinary.getInstance(NullUtil).NULL_OBJECT)
end


function createBitmap(this::OpenGLBitmapFactory, image::jOverloadType(:Image))
        return AllBinary.newOpenGLBitmap(AllBinary.getInstance(NullUtil).NULL_OBJECT)
end

