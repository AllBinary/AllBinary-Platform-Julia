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
# java-import org.allbinary.graphics.opengles.NullOpenGLProcessorFactory
# java-import org.allbinary.graphics.opengles.OpenGLCapabilities
# java-import org.allbinary.graphics.opengles.OpenGLProcessor

# extends ShaderComposite: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NullShaderComposite <: JObject
    NullShaderComposite() = new()
end

const NullShaderComposite_instanceValue = Ref{Any}(nothing)
const NullShaderComposite_instanceSet = Ref(false)
function staticGet_instance(::Type{NullShaderComposite})
    if !NullShaderComposite_instanceSet[]
        NullShaderComposite_instanceSet[] = true
        NullShaderComposite_instanceValue[] = (let jObject = JAnonymous_org_allbinary_graphics_opengles_shader_NullShaderComposite_1()
    jObject.jmethod1 = function (jAnonThis, gl::jOverloadType(:GL10))
            nothing
        nothing
    end
    jAnonymousInit(jObject, :NullShaderComposite, AllBinary.getInstance(OpenGLCapabilities).VERSION_2_0, Any[AllBinary.newShader(), AllBinary.newShader()], AllBinary.getInstance(CompositeShaderUpdater), AllBinary.getInstance(ShaderInitializer), AllBinary.getInstance(ModelViewProjection), AllBinary.getInstance(NullOpenGLProcessorFactory), AllBinary.getInstance(NullOpenGLProcessorFactory), AllBinary.getInstance(NullOpenGLProcessorFactory))
    jObject
end)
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


function initNullShaderComposite(this::NullShaderComposite, requiresOpenGLVersion, shaderArray, compositeShaderUpdater::jOverloadType(:CompositeShaderUpdater), shaderInitializer::jOverloadType(:ShaderInitializer), modelViewProjection::jOverloadType(:ModelViewProjection), colorOpenGLProcessor::jOverloadType(:OpenGLProcessor), vertexOpenGLProcessor::jOverloadType(:OpenGLProcessor), disableProgramShaderOpenGLProcessor::jOverloadType(:OpenGLProcessor))
        jInitBase(:ShaderComposite, this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
        this.useProgramShaderOpenGLProcessor = AllBinary.getInstance(NullOpenGLProcessorFactory)
        nothing
end

function newNullShaderComposite(requiresOpenGLVersion, shaderArray, compositeShaderUpdater::jOverloadType(:CompositeShaderUpdater), shaderInitializer::jOverloadType(:ShaderInitializer), modelViewProjection::jOverloadType(:ModelViewProjection), colorOpenGLProcessor::jOverloadType(:OpenGLProcessor), vertexOpenGLProcessor::jOverloadType(:OpenGLProcessor), disableProgramShaderOpenGLProcessor::jOverloadType(:OpenGLProcessor))
    initializeJavaClass(NullShaderComposite)
    this = NullShaderComposite()
    initNullShaderComposite(this, requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
    this
end

# extends NullShaderComposite: Java anonymous class
mutable struct JAnonymous_org_allbinary_graphics_opengles_shader_NullShaderComposite_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_graphics_opengles_shader_NullShaderComposite_1() = new()
end
function init(this::JAnonymous_org_allbinary_graphics_opengles_shader_NullShaderComposite_1, gl::jOverloadType(:GL10))
    this.jmethod1(this, gl)
end

