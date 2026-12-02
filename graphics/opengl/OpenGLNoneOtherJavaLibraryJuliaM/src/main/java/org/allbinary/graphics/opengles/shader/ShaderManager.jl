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
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList

mutable struct ShaderManager <: JObject
    LOAD_SHADER::Any
    commonStrings::Any
    GL_VERTEX_SHADER::Int32
    GL_FRAGMENT_SHADER::Int32
    ShaderManager() = new(nothing, nothing, Int32(0), Int32(0))
end

const ShaderManager_instanceValue = Ref{Any}(nothing)
const ShaderManager_instanceSet = Ref(false)
function staticGet_instance(::Type{ShaderManager})
    if !ShaderManager_instanceSet[]
        ShaderManager_instanceSet[] = true
        ShaderManager_instanceValue[] = AllBinary.newShaderManager(-(1 % Int32), -(1 % Int32))
    end
    ShaderManager_instanceValue[]
end
function staticSet_instance(::Type{ShaderManager}, value)
    ShaderManager_instanceSet[] = true
    ShaderManager_instanceValue[] = value
end

function initFieldsShaderManager(this::ShaderManager)
    this.LOAD_SHADER = "loadShader"
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    
    nothing
end


function getInstance(::Type{ShaderManager})
        return staticGet_instance(ShaderManager)
end


function initShaderManager(this::ShaderManager, GL_VERTEX_SHADER, GL_FRAGMENT_SHADER)
        initFieldsShaderManager(this)
        this.GL_VERTEX_SHADER = GL_VERTEX_SHADER
        this.GL_FRAGMENT_SHADER = GL_FRAGMENT_SHADER
        nothing
end

function newShaderManager(GL_VERTEX_SHADER, GL_FRAGMENT_SHADER)
    initializeJavaClass(ShaderManager)
    this = ShaderManager()
    initShaderManager(this, GL_VERTEX_SHADER, GL_FRAGMENT_SHADER)
    this
end


function load(this::ShaderManager, gl::jOverloadType(:GL10), resource, shaderAsStringArray, shaderType)
        return -(1 % Int32)
end


function loadShader(this::ShaderManager, gl::jOverloadType(:GL10), resource, stringList::jOverloadType(:BasicArrayList), shaderType)
        return -(1 % Int32)
end

