# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
# java-import javax.microedition.khronos.opengles.GL10
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.image.opengles.OpenGLStrings
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.communication.log.ForcedLogUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil

mutable struct OpenGLLogUtil <: JObject
    MAX_TEXTURE::Any
    LOG_ERROR::Any
    IMAGE::Any
    OpenGLLogUtil() = new(nothing, nothing, nothing)
end

const OpenGLLogUtil_instanceValue = Ref{Any}(nothing)
const OpenGLLogUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLLogUtil})
    if !OpenGLLogUtil_instanceSet[]
        OpenGLLogUtil_instanceSet[] = true
        OpenGLLogUtil_instanceValue[] = AllBinary.newOpenGLLogUtil()
    end
    OpenGLLogUtil_instanceValue[]
end
function staticSet_instance(::Type{OpenGLLogUtil}, value)
    OpenGLLogUtil_instanceSet[] = true
    OpenGLLogUtil_instanceValue[] = value
end

function initFieldsOpenGLLogUtil(this::OpenGLLogUtil)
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


function logError(this::OpenGLLogUtil, gl::jOverloadType(:GL10))
        local error::Int32 = AllBinary.glGetError(gl)
        if error != staticGet_GL_NO_ERROR(GL10)
            local stringBuffer = AllBinary.newStringMaker()
            AllBinary.append(stringBuffer, AllBinary.getInstance(OpenGLStrings).GL_ERROR_LABEL)
            AllBinary.appendint(stringBuffer, error)
            if error == (1281 % Int32)
                AllBinary.append(stringBuffer, this.MAX_TEXTURE)
                local maxTextureSize = jNewArray(Int32, (1 % Int32), Int32(0))
                AllBinary.glGetIntegerv(gl, staticGet_GL_MAX_TEXTURE_SIZE(GL10), maxTextureSize, (0 % Int32))
                AllBinary.appendint(stringBuffer, maxTextureSize[(0 % Int32) + 1])
            end
            if error == (1280 % Int32)
                AllBinary.put(PreLogUtil, AllBinary.toString(stringBuffer), this, AllBinary.getInstance(OpenGLStrings).SET)
            else
                AllBinary.log(ForcedLogUtil, AllBinary.toString(stringBuffer), this)
            end
        end
        nothing
end


function logError(this::OpenGLLogUtil, gl::jOverloadType(:GL10), image::jOverloadType(:Image))
        local error::Int32 = AllBinary.glGetError(gl)
        if error != staticGet_GL_NO_ERROR(GL10)
            local stringBuffer = AllBinary.newStringMaker()
            AllBinary.append(stringBuffer, AllBinary.getInstance(OpenGLStrings).GL_ERROR_LABEL)
            AllBinary.appendint(stringBuffer, error)
            if error == (1281 % Int32)
                AllBinary.append(stringBuffer, this.MAX_TEXTURE)
                local maxTextureSize = jNewArray(Int32, (1 % Int32), Int32(0))
                AllBinary.glGetIntegerv(gl, staticGet_GL_MAX_TEXTURE_SIZE(GL10), maxTextureSize, (0 % Int32))
                AllBinary.appendint(stringBuffer, maxTextureSize[(0 % Int32) + 1])
            end
            AllBinary.append(stringBuffer, this.IMAGE)
            AllBinary.append(stringBuffer, AllBinary.toString(image))
            AllBinary.put(PreLogUtil, AllBinary.toString(stringBuffer), this, this.LOG_ERROR)
        end
        nothing
end

