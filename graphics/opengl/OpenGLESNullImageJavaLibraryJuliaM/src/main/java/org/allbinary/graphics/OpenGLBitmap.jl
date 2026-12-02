# Generated Code Do Not Modify
# package org.allbinary.graphics
# java-import org.allbinary.platform.graphics.PlatformBitmapBase

# extends PlatformBitmapBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLBitmap <: JObject
    bitmap::Any
    OpenGLBitmap() = new(nothing)
end


function initFieldsOpenGLBitmap(this::OpenGLBitmap)
    
    nothing
end


function initOpenGLBitmap(this::OpenGLBitmap, bitmap)
        jInitBase(:PlatformBitmapBase, this)
        initFieldsOpenGLBitmap(this)
        this.bitmap = bitmap
        nothing
end

function newOpenGLBitmap(bitmap)
    initializeJavaClass(OpenGLBitmap)
    this = OpenGLBitmap()
    initOpenGLBitmap(this, bitmap)
    this
end


function getPixels(this::OpenGLBitmap, pixels, offset, stride, x, y, width, height)
        nothing
        nothing
end


function setPixels(this::OpenGLBitmap, pixels, offset, stride, x, y, width, height)
        nothing
        nothing
end


function recycle(this::OpenGLBitmap)
        nothing
        nothing
end

