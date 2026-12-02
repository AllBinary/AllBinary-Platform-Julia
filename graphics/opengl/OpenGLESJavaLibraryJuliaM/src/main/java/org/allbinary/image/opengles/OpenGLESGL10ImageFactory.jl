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
mutable struct OpenGLESGL10ImageFactory <: JObject
    OpenGLESGL10ImageFactory() = new()
end


function initFieldsOpenGLESGL10ImageFactory(this::OpenGLESGL10ImageFactory)
    nothing
end

function initOpenGLESGL10ImageFactory(this::OpenGLESGL10ImageFactory)
    jInitBase(:OpenGLImageFactory, this)
    initFieldsOpenGLESGL10ImageFactory(this)
end

function newOpenGLESGL10ImageFactory()
    this = OpenGLESGL10ImageFactory()
    initOpenGLESGL10ImageFactory(this)
    this
end


function getInstance(this::OpenGLESGL10ImageFactory, image::jOverloadType(:Image), bitmapFactory::jOverloadType(:PlatformBitmapBaseFactory), textureFactory::jOverloadType(:PlatformTextureBaseFactory))
        return AllBinary.newOpenGLESGL10Image(image, bitmapFactory, textureFactory)
end

