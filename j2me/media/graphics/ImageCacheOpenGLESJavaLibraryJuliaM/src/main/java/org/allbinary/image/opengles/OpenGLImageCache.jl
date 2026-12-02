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
# java-import java.io.InputStream
# java-import javax.microedition.khronos.opengles.GL10
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.NullImage
# java-import org.allbinary.device.NullGL10
# java-import org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.image.ImageCache
# java-import org.allbinary.image.ImageCacheFactory
# java-import org.allbinary.image.PreResourceImageUtil
# java-import org.allbinary.thread.SynchObject

#ImageCacheOpenGLESJavaLibrary
# extends ImageCache: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLImageCache <: JObject
    imageCache::Any
    preResourceImageUtil::Any
    gl::Any
    lock::Any
    list::Any
    renderer::Any
    OpenGLImageCache() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsOpenGLImageCache(this::OpenGLImageCache)
    this.imageCache = AllBinary.getInstance(ImageCacheFactory)
    this.preResourceImageUtil = AllBinary.getInstance(PreResourceImageUtil)
    this.gl = staticGet_NULL_GL10(NullGL10)
    this.lock = AllBinary.newSynchObject()
    this.list = AllBinary.newBasicArrayListD()
    this.renderer = AllBinary.newAllBinaryRendererBase3()
    nothing
end


function initOpenGLImageCache(this::OpenGLImageCache)
        jInitBase(:ImageCache, this)
        initFieldsOpenGLImageCache(this)
        nothing
        nothing
end

function newOpenGLImageCache()
    initializeJavaClass(OpenGLImageCache)
    this = OpenGLImageCache()
    initOpenGLImageCache(this)
    this
end


function addListener(this::OpenGLImageCache, renderer)
        this.renderer = (renderer)
        nothing
end


function update(this::OpenGLImageCache, gl::jOverloadType(:GL10))
        this.gl = gl
        let jMonitorLock = jMonitor(this.lock).lock
        Base.lock(jMonitorLock)
        try
            let
                local index::Int32 = AllBinary.size(this.list) - (1 % Int32)
                while index >= (0 % Int32)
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
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function createImage(this::OpenGLImageCache, caller, width, height)
        local textureSize::Int32 = width
        if height > width
            textureSize = height
        end
        while (textureSize % (4 % Int32)) != (0 % Int32)
            textureSize += Int32(1)
        end
        width = textureSize
        height = textureSize
        local image2 = AllBinary.get(this.imageCache, caller, width, height)
        local image = AllBinary.encapsulate(this.preResourceImageUtil, image2)
        let jMonitorLock = jMonitor(this.lock).lock
        Base.lock(jMonitorLock)
        try
            if image !== staticGet_NULL_IMAGE(NullImage)
                AllBinary.add(this.list, image)
            end
        finally
            Base.unlock(jMonitorLock)
        end
    end
        return image
end


function createImageFromInputStream(this::OpenGLImageCache, key, inputStream::jOverloadType(:InputStream))
        local cachedImage = AllBinary.getWithKey(this.imageCache, key)
        local image = AllBinary.encapsulate(this.preResourceImageUtil, cachedImage)
        let jMonitorLock = jMonitor(this.lock).lock
        Base.lock(jMonitorLock)
        try
            if image !== staticGet_NULL_IMAGE(NullImage)
                AllBinary.add(this.list, image)
            end
        finally
            Base.unlock(jMonitorLock)
        end
    end
        return image
end


function getGlP(this::OpenGLImageCache)
        return this.gl
end


function init(this::OpenGLImageCache, image::jOverloadType(:Image))
        try
            let jMonitorLock = jMonitor(this.lock).lock
        Base.lock(jMonitorLock)
        try
                if AllBinary.contains(this.list, image)
                    throw(jNewException("RuntimeException", ""))
                end
                AllBinary.add(this.list, image)
            finally
            Base.unlock(jMonitorLock)
        end
    end
            AllBinary.add(this.renderer, image)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e)
        end
        nothing
end

