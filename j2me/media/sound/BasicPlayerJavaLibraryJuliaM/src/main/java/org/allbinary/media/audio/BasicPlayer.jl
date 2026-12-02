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
# java-import javax.microedition.media.Control
# java-import javax.microedition.media.MediaException
# java-import javax.microedition.media.Player
# java-import javax.microedition.media.PlayerListener
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-interfaces BasicPlayer Player Controllable2

#BasicPlayerJavaLibrary
mutable struct BasicPlayer <: JObject
    commonStrings::Any
    listenersList::Any
    stateP::Int32
    loopCountP::Int32
    BasicPlayer() = new(nothing, nothing, Int32(0), Int32(0))
end

const BasicPlayer_CONTROL_TYPEValue = Ref{Any}(nothing)
const BasicPlayer_CONTROL_TYPESet = Ref(false)
function staticGet_CONTROL_TYPE(::Type{BasicPlayer})
    if !BasicPlayer_CONTROL_TYPESet[]
        BasicPlayer_CONTROL_TYPESet[] = true
        BasicPlayer_CONTROL_TYPEValue[] = "ToneControl"
    end
    BasicPlayer_CONTROL_TYPEValue[]
end
function staticSet_CONTROL_TYPE(::Type{BasicPlayer}, value)
    BasicPlayer_CONTROL_TYPESet[] = true
    BasicPlayer_CONTROL_TYPEValue[] = value
end

function initFieldsBasicPlayer(this::BasicPlayer)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.listenersList = AllBinary.newBasicArrayListD()
    
    
    nothing
end


function initBasicPlayer(this::BasicPlayer)
        initFieldsBasicPlayer(this)
        AllBinary.setLoopCount(this, (0 % Int32))
        AllBinary.setState(this, staticGet_UNREALIZED(Player))
        nothing
end

function newBasicPlayer()
    initializeJavaClass(BasicPlayer)
    this = BasicPlayer()
    initBasicPlayer(this)
    this
end


function getContentType(this::BasicPlayer)
        return AllBinary.getInstance(StringUtil).EMPTY_STRING
end


function getControl(this::BasicPlayer, controlType)
        return AllBinary.newNullControl()
end


function getControls(this::BasicPlayer)
        return jNewArray(Any, (0 % Int32), nothing)
end


function close(this::BasicPlayer)
        nothing
        nothing
end


function addPlayerListener(this::BasicPlayer, playerListener::jOverloadType(:PlayerListener))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        if !AllBinary.contains(this.listenersList, playerListener)
            AllBinary.add(this.listenersList, playerListener)
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function removePlayerListener(this::BasicPlayer, playerListener::jOverloadType(:PlayerListener))
        AllBinary.remove(this.listenersList, playerListener)
        nothing
end


function getState(this::BasicPlayer)
        return this.stateP
end


function setState(this::BasicPlayer, state)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        this.stateP = state
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function getDuration(this::BasicPlayer)
        return Int64(0)
end


function getMediaTime(this::BasicPlayer)
        return Int64(0)
end


function deallocate(this::BasicPlayer)
        nothing
        nothing
end


function prefetch(this::BasicPlayer)
        nothing
        nothing
end


function realize(this::BasicPlayer)
        nothing
        nothing
end


function setLoopCount(this::BasicPlayer, count)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        this.loopCountP = count
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function getLoopCount(this::BasicPlayer)
        return this.loopCountP
end


function setMediaTime(this::BasicPlayer, now)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        return Int64(0)
        finally
            Base.unlock(jLock)
        end
    end
end


function start(this::BasicPlayer)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.setState(this, staticGet_STARTED(Player))
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function stop(this::BasicPlayer)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.setState(this, staticGet_PREFETCHED(Player))
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function setVolume(this::BasicPlayer, leftVolume, rightVolume)
        nothing
        nothing
end

