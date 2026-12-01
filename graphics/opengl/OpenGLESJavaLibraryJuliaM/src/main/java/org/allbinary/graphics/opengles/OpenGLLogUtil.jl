# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

mutable struct OpenGLLogUtil <: JObject
    MAX_TEXTURE::Any
    LOG_ERROR::Any
    IMAGE::Any
    OpenGLLogUtil() = new()
end

const OpenGLLogUtil_instanceValue = Ref{Any}(nothing)
const OpenGLLogUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLLogUtil})
    if !OpenGLLogUtil_instanceSet[]
        OpenGLLogUtil_instanceSet[] = true
        OpenGLLogUtil_instanceValue[] = newOpenGLLogUtil()
    end
    OpenGLLogUtil_instanceValue[]
end
function staticSet_instance(::Type{OpenGLLogUtil}, value)
    OpenGLLogUtil_instanceSet[] = true
    OpenGLLogUtil_instanceValue[] = value
end

function initFieldsOpenGLLogUtil(this::OpenGLLogUtil)
    this.MAX_TEXTURE = nothing
    this.LOG_ERROR = nothing
    this.IMAGE = nothing
    this.MAX_TEXTURE = " Max Texture Size: "
    this.LOG_ERROR = "logError"
    this.IMAGE = " Image: "
    nothing
end

function initOpenGLLogUtil(this::OpenGLLogUtil)
    initFieldsOpenGLLogUtil(this)
end

function newOpenGLLogUtil()
    this = OpenGLLogUtil()
    initOpenGLLogUtil(this)
    this
end


function getInstance(::Type{OpenGLLogUtil})
        return staticGet_instance(OpenGLLogUtil)
end


function logError(this::OpenGLLogUtil, gl)
        local error::Int32 = AllBinary.glGetError(gl)
        if error != staticGet_GL_NO_ERROR(GL10)
            local stringBuffer = newStringMaker()
            AllBinary.append(stringBuffer, AllBinary.getInstance(OpenGLStrings).GL_ERROR_LABEL)
            AllBinary.appendint(stringBuffer, error)
            if error == Int32(1281)
                AllBinary.append(stringBuffer, this.MAX_TEXTURE)
                local maxTextureSize = jNewArray(Int32, Int32(1), Int32(0))
                AllBinary.glGetIntegerv(gl, staticGet_GL_MAX_TEXTURE_SIZE(GL10), maxTextureSize, Int32(0))
                AllBinary.appendint(stringBuffer, maxTextureSize[Int32(0) + 1])
            end
            if error == Int32(1280)
                AllBinary.put(PreLogUtil, AllBinary.toString(stringBuffer), this, AllBinary.getInstance(OpenGLStrings).SET)
            else
                AllBinary.log(ForcedLogUtil, AllBinary.toString(stringBuffer), this)
            end
        end
        nothing
end


function logError(this::OpenGLLogUtil, gl, image)
        local error::Int32 = AllBinary.glGetError(gl)
        if error != staticGet_GL_NO_ERROR(GL10)
            local stringBuffer = newStringMaker()
            AllBinary.append(stringBuffer, AllBinary.getInstance(OpenGLStrings).GL_ERROR_LABEL)
            AllBinary.appendint(stringBuffer, error)
            if error == Int32(1281)
                AllBinary.append(stringBuffer, this.MAX_TEXTURE)
                local maxTextureSize = jNewArray(Int32, Int32(1), Int32(0))
                AllBinary.glGetIntegerv(gl, staticGet_GL_MAX_TEXTURE_SIZE(GL10), maxTextureSize, Int32(0))
                AllBinary.appendint(stringBuffer, maxTextureSize[Int32(0) + 1])
            end
            AllBinary.append(stringBuffer, this.IMAGE)
            AllBinary.append(stringBuffer, AllBinary.toString(image))
            AllBinary.put(PreLogUtil, AllBinary.toString(stringBuffer), this, this.LOG_ERROR)
        end
        nothing
end

