#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
# java-import javax.microedition.khronos.opengles.GL10

# extends OpenGLObject3dProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct UniformCameraPositionOpenGLProcessor <: JObject
    UniformCameraPositionOpenGLProcessor() = new()
end


function initFieldsUniformCameraPositionOpenGLProcessor(this::UniformCameraPositionOpenGLProcessor)
    nothing
end


function initUniformCameraPositionOpenGLProcessor(this::UniformCameraPositionOpenGLProcessor, shaderComposite::jOverloadType(:ShaderComposite), handleIndex)
        jInitBase(:OpenGLObject3dProcessor, this)
        initFieldsUniformCameraPositionOpenGLProcessor(this)
        nothing
        nothing
end

function newUniformCameraPositionOpenGLProcessor(shaderComposite::jOverloadType(:ShaderComposite), handleIndex)
    initializeJavaClass(UniformCameraPositionOpenGLProcessor)
    this = UniformCameraPositionOpenGLProcessor()
    initUniformCameraPositionOpenGLProcessor(this, shaderComposite, handleIndex)
    this
end


function process(this::UniformCameraPositionOpenGLProcessor, gl::jOverloadType(:GL10), anyType)
        nothing
        nothing
end

