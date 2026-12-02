# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
# java-import javax.microedition.khronos.opengles.GL10
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings

mutable struct OpenGLProcessor <: JObject
    logUtil::Any
    commonStrings::Any
    OpenGLProcessor() = new(nothing, nothing)
end


function initFieldsOpenGLProcessor(this::OpenGLProcessor)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    nothing
end

function initOpenGLProcessor(this::OpenGLProcessor)
    initFieldsOpenGLProcessor(this)
end

function newOpenGLProcessor()
    this = OpenGLProcessor()
    initOpenGLProcessor(this)
    this
end


function process(this::OpenGLProcessor, gl::jOverloadType(:GL10))
        nothing
        nothing
end

