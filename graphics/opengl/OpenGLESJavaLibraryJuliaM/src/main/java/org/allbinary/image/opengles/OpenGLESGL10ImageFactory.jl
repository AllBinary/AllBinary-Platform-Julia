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
mutable struct OpenGLESGL10ImageFactory <: JObject
    OpenGLESGL10ImageFactory() = new()
end


function initFieldsOpenGLESGL10ImageFactory(this::OpenGLESGL10ImageFactory)
    nothing
end

function initOpenGLESGL10ImageFactory(this::OpenGLESGL10ImageFactory)
    initOpenGLImageFactory(this)
    initFieldsOpenGLESGL10ImageFactory(this)
end

function newOpenGLESGL10ImageFactory()
    this = OpenGLESGL10ImageFactory()
    initOpenGLESGL10ImageFactory(this)
    this
end


function getInstance(this::OpenGLESGL10ImageFactory, image, bitmapFactory, textureFactory)
        return newOpenGLESGL10Image(image, bitmapFactory, textureFactory)
end

