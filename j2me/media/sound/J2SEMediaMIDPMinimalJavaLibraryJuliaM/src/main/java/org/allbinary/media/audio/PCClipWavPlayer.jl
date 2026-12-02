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
# package org.allbinary.media.audio
# java-import org.allbinary.thread.ARunnable
# java-import java.io.ByteArrayInputStream
# java-import java.io.InputStream
# java-import javax.microedition.media.Control
# java-import javax.microedition.media.MediaException
# java-import javax.microedition.media.PlayerListener
# java-import javax.sound.sampled.AudioInputStream
# java-import javax.sound.sampled.AudioSystem
# java-import javax.sound.sampled.Clip
# java-import javax.sound.sampled.FloatControl
# java-import javax.sound.sampled.LineEvent
# java-import javax.sound.sampled.LineListener
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.thread.MusicThreadPool
# java-interfaces PCClipWavPlayer LineListener

# extends BasicPlayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PCClipWavPlayer <: JObject
    logUtil::Any
    audioInputStream::Any
    clip::Any
    PCClipWavPlayer() = new(nothing, nothing, nothing)
end


function initFieldsPCClipWavPlayer(this::PCClipWavPlayer)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    nothing
end


function initPCClipWavPlayer(this::PCClipWavPlayer, inputStream::jOverloadType(:InputStream))
        jInitBase(:BasicPlayer, this)
        initFieldsPCClipWavPlayer(this)
        local audioInputStream = AllBinary.newAudioInputStream(AllBinary.newByteArrayInputStream(AllBinary.getInstance(NullUtil).NULL_BYTE_ARRAY), staticGet_NULL_AUDIO_FORMAT(NullAudioFormat), (0 % Int32))
        local clip = AllBinary.newNullClip()
        try
            audioInputStream = AllBinary.getAudioInputStream(AudioSystem, inputStream)
            clip = AllBinary.create(this, audioInputStream)
            if clip === nothing
                AllBinary.put(this.logUtil, "Clip was null", this, this.commonStrings.CONSTRUCTOR, jNewException("Exception", ""))
                throw(jNewException("RuntimeException", ""))
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        end
        this.audioInputStream = audioInputStream
        this.clip = clip
        nothing
end

function newPCClipWavPlayer(inputStream::jOverloadType(:InputStream))
    initializeJavaClass(PCClipWavPlayer)
    this = PCClipWavPlayer()
    initPCClipWavPlayer(this, inputStream)
    this
end


function close(this::PCClipWavPlayer)
        AllBinary.runTask(AllBinary.getInstance(MusicThreadPool), (let jObject = JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_1()
    jObject.jmethod1 = function (jAnonThis)
                try
                    AllBinary.close2(this)
                catch e
                    AllBinary.putOE(PreLogUtil, this.commonStrings.EXCEPTION, jAnonThis, this.commonStrings.PROCESS, e)
                end
        nothing
    end
    jAnonymousInit(jObject, :ARunnable)
    jObject
end))
        nothing
end


function close2(this::PCClipWavPlayer)
        AllBinary.drain(this.clip)
        AllBinary.flush(this.clip)
        AllBinary.close(this.clip)
        nothing
end


function getContentType(this::PCClipWavPlayer)
        return AllBinary.getInstance(StringUtil).EMPTY_STRING
end


function start(this::PCClipWavPlayer)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.runTask(AllBinary.getInstance(MusicThreadPool), (let jObject = JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_2()
    jObject.jmethod1 = function (jAnonThis)
                try
                    AllBinary.start2(this)
                catch e
                    AllBinary.putOE(PreLogUtil, this.commonStrings.EXCEPTION, jAnonThis, this.commonStrings.PROCESS, e)
                end
        nothing
    end
    jAnonymousInit(jObject, :ARunnable)
    jObject
end))
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function start2(this::PCClipWavPlayer)
        AllBinary.setFramePosition(this.clip, (0 % Int32))
        AllBinary.loop(this.clip, AllBinary.getLoopCount(this))
        AllBinary.start(this.clip)
        jSuperInvoke(AllBinary.start, BasicPlayer, this)
        nothing
end


function create(this::PCClipWavPlayer, audioInputStream::jOverloadType(:AudioInputStream))
        local clip = AllBinary.getClip(AudioSystem)
        AllBinary.addLineListener(clip, this)
        AllBinary.open(clip, audioInputStream)
        return clip
end


function stop(this::PCClipWavPlayer)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.runTask(AllBinary.getInstance(MusicThreadPool), (let jObject = JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_3()
    jObject.jmethod1 = function (jAnonThis)
                try
                    AllBinary.stop2(this)
                catch e
                    AllBinary.putOE(PreLogUtil, this.commonStrings.EXCEPTION, jAnonThis, this.commonStrings.PROCESS, e)
                end
        nothing
    end
    jAnonymousInit(jObject, :ARunnable)
    jObject
end))
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function stop2(this::PCClipWavPlayer)
        AllBinary.stop(this.clip)
        jSuperInvoke(AllBinary.stop, BasicPlayer, this)
        nothing
end


function getControl(this::PCClipWavPlayer, controlType)
        return AllBinary.newNullControl()
end


function getControls(this::PCClipWavPlayer)
        return jNewArray(Any, (0 % Int32), nothing)
end


function setVolume(this::PCClipWavPlayer, leftVolume, rightVolume)
        AllBinary.setVolumeF(this, jDivide((Float32(leftVolume)), 100.0f0))
        nothing
end


function getVolume(this::PCClipWavPlayer)
        local masterGainFloatControl = (AllBinary.getControl(this.clip, staticGet_Type(FloatControl).MASTER_GAIN))
        return Float32(Base.pow(10.0f0, jDivide(AllBinary.getValue(masterGainFloatControl), 20.0f0)))
end


function setVolumeF(this::PCClipWavPlayer, volume)
        if volume < 0.0f0 || volume > 1.0f0
            throw(jNewException("IllegalArgumentException", jstr("Volume: ") * jstr(volume)))
        end
        local masterGainFloatControl = (AllBinary.getControl(this.clip, staticGet_Type(FloatControl).MASTER_GAIN))
        AllBinary.setValue(masterGainFloatControl, 20.0f0 * Float32(Base.log10(volume)))
        nothing
end


function getDuration(this::PCClipWavPlayer)
        return jDivide(AllBinary.getMicrosecondLength(this.clip), (1000 % Int32))
end


function update(this::PCClipWavPlayer, event::jOverloadType(:LineEvent))
        if AllBinary.equals(AllBinary.getType(event), staticGet_Type(LineEvent).STOP)
            local size::Int32 = AllBinary.size(this.listenersList)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                local listener = (AllBinary.get(this.listenersList, size))
                AllBinary.playerUpdate(listener, this, staticGet_END_OF_MEDIA(PlayerListener), nothing)
                finally
                    index += Int32(1)
                end
                end
            end
        end
        nothing
end

# extends ARunnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_1() = new()
end
function run(this::JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_1)
    this.jmethod1(this)
end

# extends ARunnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_2 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_2() = new()
end
function run(this::JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_2)
    this.jmethod1(this)
end

# extends ARunnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_3 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_3() = new()
end
function run(this::JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_3)
    this.jmethod1(this)
end

