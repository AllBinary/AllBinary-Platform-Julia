# Generated Code Do Not Modify
# package org.allbinary.device
# java-import javax.microedition.khronos.opengles.GL
# java-import javax.microedition.khronos.opengles.GL10
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.font.FontDebugBase
# java-import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
# java-import org.allbinary.string.CommonStrings
# java-interfaces OpenGLESGraphics OpenGLSurfaceChangedInterface GraphicsInterface

# extends Graphics: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OpenGLESGraphics <: JObject
    commonStrings::Any
    gl::Any
    OpenGLESGraphics() = new(nothing, nothing)
end


function initFieldsOpenGLESGraphics(this::OpenGLESGraphics)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.gl = staticGet_NULL_GL10(NullGL10)
    nothing
end


function initOpenGLESGraphics(this::OpenGLESGraphics)
        jInitBase(:Graphics, this)
        initFieldsOpenGLESGraphics(this)
        nothing
        nothing
end

function newOpenGLESGraphics()
    initializeJavaClass(OpenGLESGraphics)
    this = OpenGLESGraphics()
    initOpenGLESGraphics(this)
    this
end


function updateGL(this::OpenGLESGraphics, gl::jOverloadType(:GL))
        nothing
        nothing
end


function set(this::OpenGLESGraphics, gl::jOverloadType(:GL))
        nothing
        nothing
end


function init(this::OpenGLESGraphics)
        nothing
        nothing
end


function update(this::OpenGLESGraphics)
        nothing
        nothing
end


function setOrthoginalMode(this::OpenGLESGraphics)
        nothing
        nothing
end


function setCameraMode(this::OpenGLESGraphics)
        nothing
        nothing
end


function getGl10(this::OpenGLESGraphics)
        return this.gl
end


function setFontDebug(this::OpenGLESGraphics, font::jOverloadType(:Font), fontDebug::jOverloadType(:FontDebugBase))
        throw(jNewException("RuntimeException", ""))
        nothing
end

