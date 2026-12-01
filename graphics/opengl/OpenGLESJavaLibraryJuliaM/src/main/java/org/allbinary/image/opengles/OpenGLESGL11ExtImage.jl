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

#Many devices don't support this even though it is supposed to
# extends OpenGLESImage: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLESGL11ExtImage <: JObject
    logUtil::Any
    a::Int32
    rectangle::Any
    OpenGLESGL11ExtImage() = new()
end


function initFieldsOpenGLESGL11ExtImage(this::OpenGLESGL11ExtImage)
    this.logUtil = nothing
    this.a = Int32(0)
    this.rectangle = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.a = Int32(0)
    
    nothing
end


function initOpenGLESGL11ExtImage(this::OpenGLESGL11ExtImage, image, bitmapFactory, textureFactory)
        initOpenGLESImage(this, image, bitmapFactory, textureFactory)
        initFieldsOpenGLESGL11ExtImage(this)
        AllBinary.onDisplayChangeEvent(this, AllBinary.getInstance(DisplayInfoSingleton).displayChangeEvent)
        this.rectangle = Int32[Int32(0), AllBinary.getHeight(this), AllBinary.getWidth(this), -AllBinary.getHeight(this)]
        nothing
end

function newOpenGLESGL11ExtImage(image, bitmapFactory, textureFactory)
    this = OpenGLESGL11ExtImage()
    initOpenGLESGL11ExtImage(this, image, bitmapFactory, textureFactory)
    this
end


function onDisplayChangeEvent(this::OpenGLESGL11ExtImage, displayChangeEvent)
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, "onResize")
            this.a = AllBinary.getLastHeight(AllBinary.getInstance(DisplayInfoSingleton)) - AllBinary.getHeight(this)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, "onResize", e)
        end
        nothing
end


function set(this::OpenGLESGL11ExtImage, gl)
        AllBinary.onDisplayChangeEvent(this, AllBinary.getInstance(DisplayInfoSingleton).displayChangeEvent)
        local gl11 = (gl)
        if AllBinary.initTexture(this, gl11)
            AllBinary.load(this.textureFactory, gl11, staticGet_GL_TEXTURE_2D(GL10), Int32(0), this, Int32(0), true)
            AllBinary.glTexParameteriv(gl11, staticGet_GL_TEXTURE_2D(GL10), staticGet_GL_TEXTURE_CROP_RECT_OES(GL11Ext), this.rectangle, Int32(0))
            AllBinary.glDisable(gl11, staticGet_GL_TEXTURE_2D(GL10))
            AllBinary.logError(AllBinary.getInstance(OpenGLLogUtil), gl11, this)
        end
        nothing
end


function draw(this::OpenGLESGL11ExtImage, gl, x, y, z)
        AllBinary.glEnable(gl, staticGet_GL_TEXTURE_2D(GL10))
        AllBinary.glBindTexture(gl, staticGet_GL_TEXTURE_2D(GL10), this.openGLESImageProperties.textureID)
        local gl11Ext = (gl)
        AllBinary.glDrawTexfOES(gl11Ext, Float32(x), Float32((this.a - y)), Float32(z), Float32(AllBinary.getWidth(this)), Float32(AllBinary.getHeight(this)))
        AllBinary.glDisable(gl, staticGet_GL_TEXTURE_2D(GL10))
        nothing
end

