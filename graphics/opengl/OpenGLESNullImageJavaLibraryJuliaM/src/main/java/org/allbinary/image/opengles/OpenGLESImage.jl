#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.image.opengles
# java-import javax.microedition.khronos.opengles.GL
# java-import javax.microedition.khronos.opengles.GL10
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.NullImage
# java-import org.allbinary.platform.graphics.PlatformBitmapBase
# java-import org.allbinary.platform.graphics.PlatformBitmapBaseFactory
# java-import org.allbinary.platform.opengles.PlatformTextureBaseFactory
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-interfaces OpenGLESImage OpenGLSurfaceChangedInterface

#OpenGLESNullImageJavaLibrary
# extends Image: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLESImage <: JObject
    commonStrings::Any
    textureFactory::Any
    openGLBitmap::Any
    openGLESImageProperties::Any
    imageProcessor::Any
    openGLESImageTranslate::Any
    OpenGLESImage() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end

const OpenGLESImage_NULL_OPENGL_IMAGEValue = Ref{Any}(nothing)
const OpenGLESImage_NULL_OPENGL_IMAGESet = Ref(false)
function staticGet_NULL_OPENGL_IMAGE(::Type{OpenGLESImage})
    if !OpenGLESImage_NULL_OPENGL_IMAGESet[]
        OpenGLESImage_NULL_OPENGL_IMAGESet[] = true
        OpenGLESImage_NULL_OPENGL_IMAGEValue[] = AllBinary.newOpenGLESImage(staticGet_NULL_IMAGE(NullImage), staticGet_NULL_PLATFORM_BITMAP_BASE_FACTORY(PlatformBitmapBaseFactory), staticGet_NULL_PLATFORM_TEXTURE_BASE_FACTORY(PlatformTextureBaseFactory))
    end
    OpenGLESImage_NULL_OPENGL_IMAGEValue[]
end
function staticSet_NULL_OPENGL_IMAGE(::Type{OpenGLESImage}, value)
    OpenGLESImage_NULL_OPENGL_IMAGESet[] = true
    OpenGLESImage_NULL_OPENGL_IMAGEValue[] = value
end
const OpenGLESImage_texture2dListValue = Ref{Any}(nothing)
const OpenGLESImage_texture2dListSet = Ref(false)
function staticGet_texture2dList(::Type{OpenGLESImage})
    if !OpenGLESImage_texture2dListSet[]
        OpenGLESImage_texture2dListSet[] = true
        OpenGLESImage_texture2dListValue[] = AllBinary.newBasicArrayListD()
    end
    OpenGLESImage_texture2dListValue[]
end
function staticSet_texture2dList(::Type{OpenGLESImage}, value)
    OpenGLESImage_texture2dListSet[] = true
    OpenGLESImage_texture2dListValue[] = value
end
const OpenGLESImage_TYPEValue = Ref{Any}(nothing)
const OpenGLESImage_TYPESet = Ref(false)
function staticGet_TYPE(::Type{OpenGLESImage})
    if !OpenGLESImage_TYPESet[]
        OpenGLESImage_TYPESet[] = true
        OpenGLESImage_TYPEValue[] = (4 % Int32)
    end
    OpenGLESImage_TYPEValue[]
end
function staticSet_TYPE(::Type{OpenGLESImage}, value)
    OpenGLESImage_TYPESet[] = true
    OpenGLESImage_TYPEValue[] = value
end

function initFieldsOpenGLESImage(this::OpenGLESImage)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    
    this.openGLESImageProperties = AllBinary.newOpenGLESImageProperties()
    this.imageProcessor = AllBinary.getInstance(OpenGLESImageProcessor)
    this.openGLESImageTranslate = AllBinary.getInstance(OpenGLESImageTranslate)
    nothing
end


function initOpenGLESImage(this::OpenGLESImage, image::jOverloadType(:Image), bitmapFactory::jOverloadType(:PlatformBitmapBaseFactory), textureFactory::jOverloadType(:PlatformTextureBaseFactory))
        jInitBase(:Image, this)
        initFieldsOpenGLESImage(this)
        this.openGLBitmap = AllBinary.createBitmap(bitmapFactory, image)
        this.textureFactory = textureFactory
        nothing
end

function newOpenGLESImage(image::jOverloadType(:Image), bitmapFactory::jOverloadType(:PlatformBitmapBaseFactory), textureFactory::jOverloadType(:PlatformTextureBaseFactory))
    initializeJavaClass(OpenGLESImage)
    this = OpenGLESImage()
    initOpenGLESImage(this, image, bitmapFactory, textureFactory)
    this
end


function set(this::OpenGLESImage, gl::jOverloadType(:GL))
        throw(jNewException("Exception", this.commonStrings.NOT_IMPLEMENTED))
        nothing
end


function initTexture(this::OpenGLESImage, gl::jOverloadType(:GL10))
        return false
end


function drawRegion(this::OpenGLESImage, gl::jOverloadType(:GL10), viewHeight, x_src, y_src, width, height, x, y, z)
        nothing
        nothing
end


function draw(this::OpenGLESImage, gl::jOverloadType(:GL10), x, y, z)
        nothing
        nothing
end


function getType(this::OpenGLESImage)
        return staticGet_TYPE(OpenGLESImage)
end

