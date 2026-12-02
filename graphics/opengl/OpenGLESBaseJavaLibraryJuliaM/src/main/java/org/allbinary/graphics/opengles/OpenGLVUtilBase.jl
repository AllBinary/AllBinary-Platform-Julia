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
# package org.allbinary.graphics.opengles
# java-import javax.microedition.khronos.opengles.GL10

mutable struct OpenGLVUtilBase <: JObject
    OpenGLVUtilBase() = new()
end


function initFieldsOpenGLVUtilBase(this::OpenGLVUtilBase)
    nothing
end

function initOpenGLVUtilBase(this::OpenGLVUtilBase)
    initFieldsOpenGLVUtilBase(this)
end

function newOpenGLVUtilBase()
    this = OpenGLVUtilBase()
    initOpenGLVUtilBase(this)
    this
end


function glTexEnvix(this::OpenGLVUtilBase, gl::jOverloadType(:GL10), target, pname, param)
        nothing
        nothing
end


function glTexParameterix(this::OpenGLVUtilBase, gl::jOverloadType(:GL10), target, pname, param)
        nothing
        nothing
end


function glGenerateMipmap(this::OpenGLVUtilBase, gl::jOverloadType(:GL10), textureId, target, generateMipMap)
        nothing
        nothing
end

