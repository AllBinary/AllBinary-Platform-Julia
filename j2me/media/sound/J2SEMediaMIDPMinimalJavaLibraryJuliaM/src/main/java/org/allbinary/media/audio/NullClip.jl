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
# package org.allbinary.media.audio
# java-import java.io.IOException
# java-import javax.sound.sampled.AudioFormat
# java-import javax.sound.sampled.AudioInputStream
# java-import javax.sound.sampled.BooleanControl
# java-import javax.sound.sampled.Clip
# java-import javax.sound.sampled.Control
# java-import javax.sound.sampled.Control.Type
# java-import javax.sound.sampled.DataLine.Info
# java-import javax.sound.sampled.LineListener
# java-import javax.sound.sampled.LineUnavailableException
# java-interfaces NullClip Clip

mutable struct NullClip <: JObject
    NullClip() = new()
end

const NullClip_NULL_CONTROLValue = Ref{Any}(nothing)
const NullClip_NULL_CONTROLSet = Ref(false)
function staticGet_NULL_CONTROL(::Type{NullClip})
    if !NullClip_NULL_CONTROLSet[]
        NullClip_NULL_CONTROLSet[] = true
        NullClip_NULL_CONTROLValue[] = AllBinary.newNullJ2SEControl(staticGet_Type(BooleanControl).MUTE)
    end
    NullClip_NULL_CONTROLValue[]
end
function staticSet_NULL_CONTROL(::Type{NullClip}, value)
    NullClip_NULL_CONTROLSet[] = true
    NullClip_NULL_CONTROLValue[] = value
end

function initFieldsNullClip(this::NullClip)
    nothing
end

function initNullClip(this::NullClip)
    initFieldsNullClip(this)
end

function newNullClip()
    this = NullClip()
    initNullClip(this)
    this
end


function open(this::NullClip, format::jOverloadType(:AudioFormat), data, offset, bufferSize)
        nothing
        nothing
end


function open(this::NullClip, stream::jOverloadType(:AudioInputStream))
        nothing
        nothing
end


function getFrameLength(this::NullClip)
        return (0 % Int32)
end


function getMicrosecondLength(this::NullClip)
        return Int64(0)
end


function setFramePosition(this::NullClip, frames)
        nothing
        nothing
end


function setMicrosecondPosition(this::NullClip, microseconds)
        nothing
        nothing
end


function setLoopPoints(this::NullClip, start, end_)
        nothing
        nothing
end


function loop(this::NullClip, count)
        nothing
        nothing
end


function drain(this::NullClip)
        nothing
        nothing
end


function flush(this::NullClip)
        nothing
        nothing
end


function start(this::NullClip)
        nothing
        nothing
end


function stop(this::NullClip)
        nothing
        nothing
end


function isRunning(this::NullClip)
        return false
end


function isActive(this::NullClip)
        return false
end


function getFormat(this::NullClip)
        return staticGet_NULL_AUDIO_FORMAT(NullAudioFormat)
end


function getBufferSize(this::NullClip)
        return (0 % Int32)
end


function available(this::NullClip)
        return (0 % Int32)
end


function getFramePosition(this::NullClip)
        return (0 % Int32)
end


function getLongFramePosition(this::NullClip)
        return (0 % Int64)
end


function getMicrosecondPosition(this::NullClip)
        return (0 % Int64)
end


function getLevel(this::NullClip)
        return 0.0f0
end


function getLineInfo(this::NullClip)
        return AllBinary.newInfo(getClass(this), staticGet_NULL_AUDIO_FORMAT(NullAudioFormat))
end


function open(this::NullClip)
        nothing
        nothing
end


function close(this::NullClip)
        nothing
        nothing
end


function isOpen(this::NullClip)
        return false
end


function getControls(this::NullClip)
        return jNewArray(Any, (0 % Int32), nothing)
end


function isControlSupported(this::NullClip, control::jOverloadType(:Type))
        return false
end


function getControl(this::NullClip, control::jOverloadType(:Type))
        return staticGet_NULL_CONTROL(NullClip)
end


function addLineListener(this::NullClip, listener::jOverloadType(:LineListener))
        nothing
        nothing
end


function removeLineListener(this::NullClip, listener::jOverloadType(:LineListener))
        nothing
        nothing
end

