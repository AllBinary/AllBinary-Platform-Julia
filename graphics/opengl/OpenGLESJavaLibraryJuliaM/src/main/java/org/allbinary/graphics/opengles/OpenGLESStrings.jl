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
# java-import javax.microedition.khronos.opengles.GL10
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics

mutable struct OpenGLESStrings <: JObject
    OpenGLESStrings() = new()
end


function initFieldsOpenGLESStrings(this::OpenGLESStrings)
    nothing
end

function initOpenGLESStrings(this::OpenGLESStrings)
    initFieldsOpenGLESStrings(this)
end

function newOpenGLESStrings()
    this = OpenGLESStrings()
    initOpenGLESStrings(this)
    this
end


function set(this::OpenGLESStrings, gl::jOverloadType(:GL10))
        throw(jNewException("RuntimeException", ""))
        nothing
end


function initFont(this::OpenGLESStrings, gl::jOverloadType(:GL10), width, height)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function update(this::OpenGLESStrings, gl::jOverloadType(:GL10), width, height)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function drawChar(this::OpenGLESStrings, gl::jOverloadType(:GL10), graphics::jOverloadType(:Graphics), character, x, y, anchor)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function drawChars(this::OpenGLESStrings, gl::jOverloadType(:GL10), graphics::jOverloadType(:Graphics), data, offset, length, x, y, anchor)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function drawString(this::OpenGLESStrings, gl::jOverloadType(:GL10), graphics::jOverloadType(:Graphics), string, x, y, anchor)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function drawSubstring(this::OpenGLESStrings, gl::jOverloadType(:GL10), graphics::jOverloadType(:Graphics), string, offset, len, x, y, anchor)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function charWidth(this::OpenGLESStrings, ch)
        throw(jNewException("RuntimeException", ""))
end


function charsWidth(this::OpenGLESStrings, ch, offset, length)
        throw(jNewException("RuntimeException", ""))
end


function stringWidth(this::OpenGLESStrings, string)
        throw(jNewException("RuntimeException", ""))
end


function stringWidth(this::OpenGLESStrings, string, offset, len)
        throw(jNewException("RuntimeException", ""))
end

