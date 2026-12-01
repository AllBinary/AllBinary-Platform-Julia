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

#ImageCacheOpenGLESJavaLibrary
# extends ImageCache: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLImageCache <: JObject
    imageCache::Any
    preResourceImageUtil::Any
    gl::Any
    lock::Any
    list::Any
    renderer::Any
    OpenGLImageCache() = new()
end


function initFieldsOpenGLImageCache(this::OpenGLImageCache)
    this.imageCache = nothing
    this.preResourceImageUtil = nothing
    this.gl = nothing
    this.lock = nothing
    this.list = nothing
    this.renderer = nothing
    this.imageCache = AllBinary.getInstance(ImageCacheFactory)
    this.preResourceImageUtil = AllBinary.getInstance(PreResourceImageUtil)
    this.gl = staticGet_NULL_GL10(NullGL10)
    this.lock = newSynchObject()
    this.list = newBasicArrayListD()
    this.renderer = newAllBinaryRendererBase3()
    nothing
end


function initOpenGLImageCache(this::OpenGLImageCache)
        initImageCache(this)
        initFieldsOpenGLImageCache(this)
        nothing
        nothing
end

function newOpenGLImageCache()
    this = OpenGLImageCache()
    initOpenGLImageCache(this)
    this
end


function addListener(this::OpenGLImageCache, renderer)
        this.renderer = (renderer)
        nothing
end


function update(this::OpenGLImageCache, gl)
        this.gl = gl
        begin
            let
                local index::Int32 = AllBinary.size(this.list) - Int32(1)
                while index >= Int32(0)
                try
                local openGLESImage = ((this.list.objectArray[index + 1]))
                if openGLESImage !== staticGet_NULL_OPENGL_IMAGE(OpenGLESImage)
                    AllBinary.set(openGLESImage, gl)
                end
                finally
                    index -= Int32(1)
                end
                end
            end
        end
        nothing
end


function createImage(this::OpenGLImageCache, caller, width, height)
        local textureSize::Int32 = width
        if height > width
            textureSize = height
        end
        while (textureSize % Int32(4)) != Int32(0)
            textureSize += Int32(1)
        end
        width = textureSize
        height = textureSize
        local image2 = AllBinary.get(this.imageCache, caller, width, height)
        local image = AllBinary.encapsulate(this.preResourceImageUtil, image2)
        begin
            if image !== staticGet_NULL_IMAGE(NullImage)
                AllBinary.add(this.list, image)
            end
        end
        return image
end


function createImageFromInputStream(this::OpenGLImageCache, key, inputStream)
        local cachedImage = AllBinary.getWithKey(this.imageCache, key)
        local image = AllBinary.encapsulate(this.preResourceImageUtil, cachedImage)
        begin
            if image !== staticGet_NULL_IMAGE(NullImage)
                AllBinary.add(this.list, image)
            end
        end
        return image
end


function getGlP(this::OpenGLImageCache)
        return this.gl
end


function init(this::OpenGLImageCache, image)
        try
            begin
                if AllBinary.contains(this.list, image)
                    throw(jNewException("RuntimeException", ""))
                end
                AllBinary.add(this.list, image)
            end
            AllBinary.add(this.renderer, image)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e)
        end
        nothing
end

