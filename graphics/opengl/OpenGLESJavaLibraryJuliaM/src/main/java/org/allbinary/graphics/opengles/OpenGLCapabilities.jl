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
# package org.allbinary.graphics.opengles

mutable struct OpenGLCapabilities <: JObject
    logUtil::Any
    CUSTOM_GL_SURFACE_VIEW::Bool
    stringUtil::Any
    initialized::Bool
    glVersionString::Any
    glShaderVersionString::Any
    shaderVersion::Int32
    glRenderer::Any
    glVendor::Any
    glExtensions::Any
    possiblyAccelerated::Bool
    acceleratedString::Any
    maxTextureSize::Int32
    VERSION_1_0::Any
    VERSION_1_1::Any
    VERSION_2_0::Any
    VERSION_3_0::Any
    VERSION_3_1::Any
    VERSION_3_2::Any
    VERSION_HIGHER_THAN_EXISTS::Any
    VERSION_UNK::Any
    GL_EXT_GPU_SHADER_100::Any
    GL_EXT_GPU_SHADER4::Any
    glVersion::Any
    glInstanceVersion::Any
    glExtensionDrawTexture::Bool
    glThreedDrawTexture::Bool
    glExtensionGPUShader4::Bool
    glExtensionGPUShader100::Bool
    vertexBufferObjectSupport::Bool
    OpenGLCapabilities() = new()
end

const OpenGLCapabilities_instanceValue = Ref{Any}(nothing)
const OpenGLCapabilities_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLCapabilities})
    if !OpenGLCapabilities_instanceSet[]
        OpenGLCapabilities_instanceSet[] = true
        OpenGLCapabilities_instanceValue[] = newOpenGLCapabilities()
    end
    OpenGLCapabilities_instanceValue[]
end
function staticSet_instance(::Type{OpenGLCapabilities}, value)
    OpenGLCapabilities_instanceSet[] = true
    OpenGLCapabilities_instanceValue[] = value
end

function initFieldsOpenGLCapabilities(this::OpenGLCapabilities)
    this.logUtil = nothing
    this.CUSTOM_GL_SURFACE_VIEW = false
    this.stringUtil = nothing
    this.initialized = false
    this.glVersionString = nothing
    this.glShaderVersionString = nothing
    this.shaderVersion = Int32(0)
    this.glRenderer = nothing
    this.glVendor = nothing
    this.glExtensions = nothing
    this.possiblyAccelerated = false
    this.acceleratedString = nothing
    this.maxTextureSize = Int32(0)
    this.VERSION_1_0 = nothing
    this.VERSION_1_1 = nothing
    this.VERSION_2_0 = nothing
    this.VERSION_3_0 = nothing
    this.VERSION_3_1 = nothing
    this.VERSION_3_2 = nothing
    this.VERSION_HIGHER_THAN_EXISTS = nothing
    this.VERSION_UNK = nothing
    this.GL_EXT_GPU_SHADER_100 = nothing
    this.GL_EXT_GPU_SHADER4 = nothing
    this.glVersion = nothing
    this.glInstanceVersion = nothing
    this.glExtensionDrawTexture = false
    this.glThreedDrawTexture = false
    this.glExtensionGPUShader4 = false
    this.glExtensionGPUShader100 = false
    this.vertexBufferObjectSupport = false
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.CUSTOM_GL_SURFACE_VIEW = true
    this.stringUtil = AllBinary.getInstance(StringUtil)
    this.initialized = false
    this.glVersionString = this.stringUtil.EMPTY_STRING
    this.glShaderVersionString = this.stringUtil.EMPTY_STRING
    this.shaderVersion = Int32(0)
    this.glRenderer = this.stringUtil.EMPTY_STRING
    this.glVendor = this.stringUtil.EMPTY_STRING
    this.glExtensions = this.stringUtil.EMPTY_STRING
    this.possiblyAccelerated = false
    this.acceleratedString = this.stringUtil.EMPTY_STRING
    this.maxTextureSize = Int32(64)
    this.VERSION_1_0 = "1.0"
    this.VERSION_1_1 = "1.1"
    this.VERSION_2_0 = "2.0"
    this.VERSION_3_0 = "3.0"
    this.VERSION_3_1 = "3.1"
    this.VERSION_3_2 = "3.2"
    this.VERSION_HIGHER_THAN_EXISTS = "999.999"
    this.VERSION_UNK = "Unk"
    this.GL_EXT_GPU_SHADER_100 = "GL_ARB_shading_language_100"
    this.GL_EXT_GPU_SHADER4 = "GL_EXT_gpu_shader4"
    this.glVersion = this.glVersionString
    this.glInstanceVersion = this.VERSION_UNK
    this.glExtensionDrawTexture = false
    this.glThreedDrawTexture = false
    this.glExtensionGPUShader4 = false
    this.glExtensionGPUShader100 = false
    this.vertexBufferObjectSupport = false
    nothing
end


function getInstance(::Type{OpenGLCapabilities})
        return staticGet_instance(OpenGLCapabilities)
end


function initOpenGLCapabilities(this::OpenGLCapabilities)
        initFieldsOpenGLCapabilities(this)
        nothing
        nothing
end

function newOpenGLCapabilities()
    this = OpenGLCapabilities()
    initOpenGLCapabilities(this)
    this
end


function isInitialized(this::OpenGLCapabilities)
        return this.initialized
end


function requireInitialization(this::OpenGLCapabilities)
        nothing
        nothing
end


function initCapabilities(this::OpenGLCapabilities, gl)
        local METHOD_NAME = "initGLCapabilities"
        try
            local features = AllBinary.getInstance(Features)
            local openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
            local openGLImageSpecificFactory = AllBinary.getInstance(OpenGLImageSpecificFactory)
            local stringBuffer = newStringMaker()
            this.glVersionString = AllBinary.glGetString(gl, staticGet_GL_VERSION(GL10))
            local GL_SHADING_LANGUAGE_VERSION::Int32 = Int32(0x8b8c)
            this.glShaderVersionString = AllBinary.glGetString(gl, GL_SHADING_LANGUAGE_VERSION)
            if this.glShaderVersionString == nothing
                this.glShaderVersionString = this.stringUtil.EMPTY_STRING
            end
            try
                if this.glShaderVersionString != nothing && jIndexOf(this.glShaderVersionString, UInt16('.')) >= Int32(0)
                    local startIndex::Int32 = jLastIndexOf(this.glShaderVersionString, UInt16(' '))
                    if startIndex >= Int32(0)
                        this.glShaderVersionString = jSubstring(this.glShaderVersionString, startIndex + Int32(1))
                    end
                    this.shaderVersion = Base.parse(Int32, jReplace(this.glShaderVersionString, AllBinary.getInstance(CommonSeps).PERIOD, AllBinary.getInstance(StringUtil).EMPTY_STRING))
                end
            catch e
                local commonStrings = AllBinary.getInstance(CommonStrings)
                AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, METHOD_NAME, e)
            end
            this.glRenderer = AllBinary.glGetString(gl, staticGet_GL_RENDERER(GL10))
            this.glVendor = AllBinary.glGetString(gl, staticGet_GL_VENDOR(GL10))
            this.glExtensions = AllBinary.glGetString(gl, staticGet_GL_EXTENSIONS(GL10))
            if jIndexOf(this.glExtensions, this.GL_EXT_GPU_SHADER_100) >= Int32(0)
                this.glExtensionGPUShader100 = true
            else
                this.glExtensionGPUShader100 = false
            end
            if jIndexOf(this.glExtensions, this.GL_EXT_GPU_SHADER4) >= Int32(0)
                this.glExtensionGPUShader4 = true
            else
                this.glExtensionGPUShader4 = false
            end
            if this.glRenderer == nothing
                this.glRenderer = this.stringUtil.EMPTY_STRING
            end
            if jIndexOf(Base.lowercase(this.glRenderer), "pixelflinger") >= Int32(0)
                this.acceleratedString = jstr("Probably Not for ") * jstr(this.glRenderer)
                this.possiblyAccelerated = false
            else
                this.acceleratedString = jstr("Probably for ") * jstr(this.glRenderer)
                this.possiblyAccelerated = true
            end
            this.glExtensionDrawTexture = false
            if this.glVersionString == nothing
                this.glVersionString = this.stringUtil.EMPTY_STRING
                this.glVersion = this.VERSION_UNK
            elseif jIndexOf(this.glVersionString, " 1.0") >= Int32(0)
                this.glVersion = this.VERSION_1_0
            elseif jIndexOf(this.glVersionString, " 1.1") >= Int32(0)
                this.glVersion = this.VERSION_1_1
            else
                this.glVersion = this.VERSION_UNK
            end
            if Base.isa(gl, GL11)
                this.glInstanceVersion = this.VERSION_1_1
            elseif Base.isa(gl, GL10)
                this.glInstanceVersion = this.VERSION_1_0
            end
            if this.glVendor == nothing
                this.glVendor = this.stringUtil.EMPTY_STRING
            end
            if this.glExtensions == nothing
                this.glExtensions = this.stringUtil.EMPTY_STRING
            end
            if this.possiblyAccelerated
                AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.appendboolean(AllBinary.append(AllBinary.appendboolean(AllBinary.append(newStringMaker(), "VBO:?"), (this.glInstanceVersion == this.VERSION_1_1)), "||"), AllBinary.isExtension(this, openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))), this, METHOD_NAME)
                if (this.glInstanceVersion == this.VERSION_1_1 || AllBinary.isExtension(this, openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))
                    if AllBinary.isAndroid(AndroidUtil)
                        AllBinary.put(PreLogUtil, "VBO implementation was detected, but disabled by default for Android", this, METHOD_NAME)
                    else
                        AllBinary.put(PreLogUtil, "VBO implementation was detected, but disabled for now", this, METHOD_NAME)
                    end
                end
            end
            local stringUtil = AllBinary.getInstance(StringUtil)
            if AllBinary.isDefault(features, openGLFeatureFactory.OPENGL_AUTO_SELECT)
                if this.vertexBufferObjectSupport
                    AllBinary.setImageFactory(openGLImageSpecificFactory, newOpenGLESGL11VBOImageFactory())
                else
                    AllBinary.append(stringBuffer, "OpenGL is on but ")
                    AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, openGLFeatureFactory.OPENGL_DRAW_TEXTURE))
                    AllBinary.append(stringBuffer, " was not available")
                    AllBinary.put(PreLogUtil, AllBinary.toString(stringBuffer), this, METHOD_NAME)
                    AllBinary.setImageFactory(openGLImageSpecificFactory, newOpenGLESGL10ImageFactory())
                end
            else
                AllBinary.append(stringBuffer, AllBinary.toString(stringUtil, openGLFeatureFactory.OPENGL_AUTO_SELECT))
                AllBinary.append(stringBuffer, " is not on")
                AllBinary.put(PreLogUtil, AllBinary.toString(stringBuffer), this, METHOD_NAME)
                AllBinary.setImageFactory(openGLImageSpecificFactory, newOpenGLESGL10ImageFactory())
            end
            local maxTextureSizeArray = jNewArray(Int32, Int32(1), Int32(0))
            AllBinary.glGetIntegerv(gl, staticGet_GL_MAX_TEXTURE_SIZE(GL10), maxTextureSizeArray, Int32(0))
            this.maxTextureSize = maxTextureSizeArray[Int32(0) + 1]
            this.initialized = true
        catch e
            commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, METHOD_NAME, e)
        end
        nothing
end


function isExtension(this::OpenGLCapabilities, gameFeature)
        local index::Int32 = jIndexOf(this.glExtensions, AllBinary.getName(gameFeature))
        if index >= Int32(0)
            return true
        else
            return false
        end
end


function isGlExtensionDrawTexture(this::OpenGLCapabilities)
        AllBinary.requireInitialization(this)
        return this.glExtensionDrawTexture
end


function isGlExtensionGPUShader100(this::OpenGLCapabilities)
        return this.glExtensionGPUShader100
end


function isGlExtensionGPUShader4(this::OpenGLCapabilities)
        AllBinary.requireInitialization(this)
        return this.glExtensionGPUShader4
end


function getGlVersion(this::OpenGLCapabilities)
        AllBinary.requireInitialization(this)
        return this.glVersion
end


function getGlVersionString(this::OpenGLCapabilities)
        AllBinary.requireInitialization(this)
        return this.glVersionString
end


function getGlShaderVersion(this::OpenGLCapabilities)
        AllBinary.requireInitialization(this)
        return this.glShaderVersionString
end


function isGlThreedDrawTexture(this::OpenGLCapabilities)
        AllBinary.requireInitialization(this)
        return this.glThreedDrawTexture
end


function getGlRenderer(this::OpenGLCapabilities)
        AllBinary.requireInitialization(this)
        return this.glRenderer
end


function isVertexBufferObjectSupport(this::OpenGLCapabilities)
        AllBinary.requireInitialization(this)
        return this.vertexBufferObjectSupport
end


function isTextureSizeValid(this::OpenGLCapabilities, widthAndHeight)
        AllBinary.requireInitialization(this)
        if this.maxTextureSize >= widthAndHeight
            return true
        end
        return false
end


function toString(this::OpenGLCapabilities)
        local commonSeps = AllBinary.getInstance(CommonSeps)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, "GL_VERSION: ")
        AllBinary.append(stringBuffer, this.glVersionString)
        AllBinary.append(stringBuffer, " GL_SHADING_LANGUAGE_VERSION: ")
        AllBinary.append(stringBuffer, this.glShaderVersionString)
        AllBinary.append(stringBuffer, " GL_RENDERER: ")
        AllBinary.append(stringBuffer, this.glRenderer)
        AllBinary.append(stringBuffer, " GL_VENDOR: ")
        AllBinary.append(stringBuffer, this.glVendor)
        AllBinary.append(stringBuffer, commonSeps.NEW_LINE)
        AllBinary.append(stringBuffer, " Is Accelerated: ")
        AllBinary.append(stringBuffer, this.acceleratedString)
        AllBinary.append(stringBuffer, commonSeps.NEW_LINE)
        AllBinary.append(stringBuffer, " VBO Support: ")
        AllBinary.appendboolean(stringBuffer, AllBinary.isVertexBufferObjectSupport(this))
        AllBinary.append(stringBuffer, commonSeps.NEW_LINE)
        AllBinary.append(stringBuffer, " Max Texture Size: ")
        AllBinary.appendint(stringBuffer, this.maxTextureSize)
        AllBinary.append(stringBuffer, commonSeps.NEW_LINE)
        AllBinary.append(stringBuffer, " GL_EXTENSIONS: ")
        try
            local tokenizer = newTokenizer(commonSeps.SPACE)
            local list = AllBinary.getTokensFromString(tokenizer, this.glExtensions, newBasicArrayListD())
            local size::Int32 = AllBinary.size(list)
            let
                local index::Int32 = Int32(0)
                while index < size
                try
                AllBinary.append(stringBuffer, commonSeps.NEW_LINE)
                AllBinary.append(stringBuffer, AllBinary.toString(this.stringUtil, list.objectArray[index + 1]))
                finally
                    index += Int32(1)
                end
                end
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.putOE(PreLogUtil, commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e)
        end
        return AllBinary.toString(stringBuffer)
end

