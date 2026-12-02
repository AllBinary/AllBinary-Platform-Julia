# Generated Code Do Not Modify
# package org.platform.opengl
# java-import java.nio.ByteBuffer
# java-import javax.microedition.khronos.opengles.GL10
# java-import org.allbinary.graphics.OpenGLBitmap
# java-import org.allbinary.image.opengles.OpenGLESImage

mutable struct OpenGLGLUUtils <: JObject
    OpenGLGLUUtils() = new()
end

const OpenGLGLUUtils_instanceValue = Ref{Any}(nothing)
const OpenGLGLUUtils_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLGLUUtils})
    if !OpenGLGLUUtils_instanceSet[]
        OpenGLGLUUtils_instanceSet[] = true
        OpenGLGLUUtils_instanceValue[] = AllBinary.newOpenGLGLUUtils()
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


function makeByteBuffer(this::OpenGLGLUUtils, bmp::jOverloadType(:OpenGLBitmap), flip)
        throw(jNewException("RuntimeException", ""))
end


function texImage2D(this::OpenGLGLUUtils, gl::jOverloadType(:GL10), glVersion::Union{Nothing,AbstractString}, target::Signed, level::Signed, generateMipMap::Bool, openGLESImage::jOverloadType(:OpenGLESImage), border::Signed, flip::Bool)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function texImage2D(this::OpenGLGLUUtils, gl::jOverloadType(:GL10), glVersion::Union{Nothing,AbstractString}, target::Signed, level::Signed, generateMipMap::Bool, bitmap::jOverloadType(:OpenGLBitmap), border::Signed, flip::Bool)
        throw(jNewException("RuntimeException", ""))
        nothing
end

