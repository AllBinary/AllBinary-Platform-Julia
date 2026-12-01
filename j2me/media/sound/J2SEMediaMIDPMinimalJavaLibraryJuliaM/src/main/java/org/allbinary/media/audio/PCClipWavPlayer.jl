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

# extends BasicPlayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PCClipWavPlayer <: JObject
    logUtil::Any
    audioInputStream::Any
    clip::Any
    PCClipWavPlayer() = new()
end


function initFieldsPCClipWavPlayer(this::PCClipWavPlayer)
    this.logUtil = nothing
    this.audioInputStream = nothing
    this.clip = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    
    nothing
end


function initPCClipWavPlayer(this::PCClipWavPlayer, inputStream)
        initBasicPlayer(this)
        initFieldsPCClipWavPlayer(this)
        local audioInputStream = newAudioInputStream(newByteArrayInputStream(AllBinary.getInstance(NullUtil).NULL_BYTE_ARRAY), staticGet_NULL_AUDIO_FORMAT(NullAudioFormat), Int32(0))
        local clip = newNullClip()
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

function newPCClipWavPlayer(inputStream)
    this = PCClipWavPlayer()
    initPCClipWavPlayer(this, inputStream)
    this
end


function close(this::PCClipWavPlayer)
        AllBinary.runTask(AllBinary.getInstance(MusicThreadPool), newARunnable() #= Java anonymous class body: implement it as a named type
            

function run(this::PCClipWavPlayer)
                try
                    AllBinary.close2(this)
                catch e
                    AllBinary.putOE(PreLogUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
                end
        nothing
end =#)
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
        AllBinary.runTask(AllBinary.getInstance(MusicThreadPool), newARunnable() #= Java anonymous class body: implement it as a named type
            

function run(this::PCClipWavPlayer)
                try
                    AllBinary.start2(this)
                catch e
                    AllBinary.putOE(PreLogUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
                end
        nothing
end =#)
        nothing
end


function start2(this::PCClipWavPlayer)
        AllBinary.setFramePosition(this.clip, Int32(0))
        AllBinary.loop(this.clip, AllBinary.getLoopCount(this))
        AllBinary.start(this.clip)
        AllBinary.start(this)
        nothing
end


function create(this::PCClipWavPlayer, audioInputStream)
        local clip = AllBinary.getClip(AudioSystem)
        AllBinary.addLineListener(clip, this)
        AllBinary.open(clip, audioInputStream)
        return clip
end


function stop(this::PCClipWavPlayer)
        AllBinary.runTask(AllBinary.getInstance(MusicThreadPool), newARunnable() #= Java anonymous class body: implement it as a named type
            

function run(this::PCClipWavPlayer)
                try
                    AllBinary.stop2(this)
                catch e
                    AllBinary.putOE(PreLogUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e)
                end
        nothing
end =#)
        nothing
end


function stop2(this::PCClipWavPlayer)
        AllBinary.stop(this.clip)
        AllBinary.stop(this)
        nothing
end


function getControl(this::PCClipWavPlayer, controlType)
        return newNullControl()
end


function getControls(this::PCClipWavPlayer)
        return jNewArray(Any, Int32(0), nothing)
end


function setVolume(this::PCClipWavPlayer, leftVolume, rightVolume)
        AllBinary.setVolumeF(this, (Float32(leftVolume)) / 100.0f0)
        nothing
end


function getVolume(this::PCClipWavPlayer)
        local masterGainFloatControl = (AllBinary.getControl(this.clip, staticGet_Type(FloatControl).MASTER_GAIN))
        return Float32(Base.pow(10.0f0, AllBinary.getValue(masterGainFloatControl) / 20.0f0))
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
        return AllBinary.getMicrosecondLength(this.clip) ÷ Int32(1000)
end


function update(this::PCClipWavPlayer, event)
        if AllBinary.equals(AllBinary.getType(event), staticGet_Type(LineEvent).STOP)
            local size::Int32 = AllBinary.size(this.listenersList)
            let
                local index::Int32 = Int32(0)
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

