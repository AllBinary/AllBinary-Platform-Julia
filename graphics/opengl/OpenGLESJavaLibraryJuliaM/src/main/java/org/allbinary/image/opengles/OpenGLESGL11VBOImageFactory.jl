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

# extends OpenGLImageFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLESGL11VBOImageFactory <: JObject
    OpenGLESGL11VBOImageFactory() = new()
end


function initFieldsOpenGLESGL11VBOImageFactory(this::OpenGLESGL11VBOImageFactory)
    nothing
end

function initOpenGLESGL11VBOImageFactory(this::OpenGLESGL11VBOImageFactory)
    initOpenGLImageFactory(this)
    initFieldsOpenGLESGL11VBOImageFactory(this)
end

function newOpenGLESGL11VBOImageFactory()
    this = OpenGLESGL11VBOImageFactory()
    initOpenGLESGL11VBOImageFactory(this)
    this
end


function getInstance(this::OpenGLESGL11VBOImageFactory, image, bitmapFactory, textureFactory)
        return newOpenGLESGL10Image(image, bitmapFactory, textureFactory)
end

