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
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.platform.graphics.PlatformBitmapBaseFactory
# java-import org.allbinary.platform.opengles.PlatformTextureBaseFactory

# extends OpenGLImageFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLESGL11ExtImageFactory <: JObject
    OpenGLESGL11ExtImageFactory() = new()
end


function initFieldsOpenGLESGL11ExtImageFactory(this::OpenGLESGL11ExtImageFactory)
    nothing
end

function initOpenGLESGL11ExtImageFactory(this::OpenGLESGL11ExtImageFactory)
    jInitBase(:OpenGLImageFactory, this)
    initFieldsOpenGLESGL11ExtImageFactory(this)
end

function newOpenGLESGL11ExtImageFactory()
    this = OpenGLESGL11ExtImageFactory()
    initOpenGLESGL11ExtImageFactory(this)
    this
end


function getInstance(this::OpenGLESGL11ExtImageFactory, image::jOverloadType(:Image), bitmapFactory::jOverloadType(:PlatformBitmapBaseFactory), textureFactory::jOverloadType(:PlatformTextureBaseFactory))
        return AllBinary.newOpenGLESGL11ExtImage(image, bitmapFactory, textureFactory)
end

