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

# extends ShaderComposite: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NullShaderComposite <: JObject
    NullShaderComposite() = new()
end

const NullShaderComposite_instanceValue = Ref{Any}(nothing)
const NullShaderComposite_instanceSet = Ref(false)
function staticGet_instance(::Type{NullShaderComposite})
    if !NullShaderComposite_instanceSet[]
        NullShaderComposite_instanceSet[] = true
        NullShaderComposite_instanceValue[] = newNullShaderComposite(AllBinary.getInstance(OpenGLCapabilities).VERSION_2_0, Any[newShader(), newShader()], AllBinary.getInstance(CompositeShaderUpdater), AllBinary.getInstance(ShaderInitializer), AllBinary.getInstance(ModelViewProjection), AllBinary.getInstance(NullOpenGLProcessorFactory), AllBinary.getInstance(NullOpenGLProcessorFactory), AllBinary.getInstance(NullOpenGLProcessorFactory)) #= Java anonymous class body: implement it as a named type
        

function init(this::NullShaderComposite, gl)
            nothing
        nothing
end =#
    end
    NullShaderComposite_instanceValue[]
end
function staticSet_instance(::Type{NullShaderComposite}, value)
    NullShaderComposite_instanceSet[] = true
    NullShaderComposite_instanceValue[] = value
end

function initFieldsNullShaderComposite(this::NullShaderComposite)
    nothing
end


function getInstance(::Type{NullShaderComposite})
        return staticGet_instance(NullShaderComposite)
end


function initNullShaderComposite(this::NullShaderComposite, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
        initShaderComposite(this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
        this.useProgramShaderOpenGLProcessor = AllBinary.getInstance(NullOpenGLProcessorFactory)
        nothing
end

function newNullShaderComposite(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
    this = NullShaderComposite()
    initNullShaderComposite(this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
    this
end

