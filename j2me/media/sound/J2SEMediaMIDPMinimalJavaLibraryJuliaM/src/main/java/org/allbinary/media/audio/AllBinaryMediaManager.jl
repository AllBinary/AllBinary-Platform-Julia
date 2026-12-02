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
# java-import java.io.BufferedInputStream
# java-import java.io.ByteArrayInputStream
# java-import java.io.IOException
# java-import java.io.InputStream
# java-import javax.microedition.media.Manager
# java-import javax.microedition.media.MediaException
# java-import javax.microedition.media.Player
# java-import org.allbinary.TsUtil
# java-import org.allbinary.audio.AudioContentTypeDataFactory
# java-import org.allbinary.data.resource.ResourceUtil
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GameFeatureFactory
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings

#J2SEMediaMIDPMinimalJavaLibrary
mutable struct AllBinaryMediaManager <: JObject
    AllBinaryMediaManager() = new()
end

const AllBinaryMediaManager_THISValue = Ref{Any}(nothing)
const AllBinaryMediaManager_THISSet = Ref(false)
function staticGet_THIS(::Type{AllBinaryMediaManager})
    if !AllBinaryMediaManager_THISSet[]
        AllBinaryMediaManager_THISSet[] = true
        AllBinaryMediaManager_THISValue[] = "AllBinaryMediaManagerPC"
    end
    AllBinaryMediaManager_THISValue[]
end
function staticSet_THIS(::Type{AllBinaryMediaManager}, value)
    AllBinaryMediaManager_THISSet[] = true
    AllBinaryMediaManager_THISValue[] = value
end
const AllBinaryMediaManager_CREATE_PLAYERValue = Ref{Any}(nothing)
const AllBinaryMediaManager_CREATE_PLAYERSet = Ref(false)
function staticGet_CREATE_PLAYER(::Type{AllBinaryMediaManager})
    if !AllBinaryMediaManager_CREATE_PLAYERSet[]
        AllBinaryMediaManager_CREATE_PLAYERSet[] = true
        AllBinaryMediaManager_CREATE_PLAYERValue[] = "createPlayer"
    end
    AllBinaryMediaManager_CREATE_PLAYERValue[]
end
function staticSet_CREATE_PLAYER(::Type{AllBinaryMediaManager}, value)
    AllBinaryMediaManager_CREATE_PLAYERSet[] = true
    AllBinaryMediaManager_CREATE_PLAYERValue[] = value
end

function initFieldsAllBinaryMediaManager(this::AllBinaryMediaManager)
    nothing
end


function initAllBinaryMediaManager(this::AllBinaryMediaManager)
        initFieldsAllBinaryMediaManager(this)
        nothing
        nothing
end

function newAllBinaryMediaManager()
    initializeJavaClass(AllBinaryMediaManager)
    this = AllBinaryMediaManager()
    initAllBinaryMediaManager(this)
    this
end


function isMuted(::Type{AllBinaryMediaManager})
        return false
end


function setMuted(::Type{AllBinaryMediaManager}, aMuted)
        nothing
        nothing
end


function update(::Type{AllBinaryMediaManager})
        return true
end


function init(::Type{AllBinaryMediaManager}, soundsFactoryInterface::jOverloadType(:SoundsFactoryInterface))
        local logUtil = AllBinary.getInstance(LogUtil)
        local commonString = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(logUtil, commonString.START, staticGet_THIS(AllBinaryMediaManager), commonString.INIT)
        AllBinary.addNormalPortion(AllBinary.getInstance(ProgressCanvasFactory), (50 % Int32), "Media Manager")
        AllBinary.init(AllBinary.newSounds(soundsFactoryInterface))
        nothing
end


function shutdown(::Type{AllBinaryMediaManager}, soundsFactoryInterface::jOverloadType(:SoundsFactoryInterface))
        AllBinary.stopAll(AllBinary.newSounds(soundsFactoryInterface))
        AllBinary.closeAll(AllBinary.newSounds(soundsFactoryInterface))
        AllBinary.gc(AllBinary.getInstance(TsUtil))
        nothing
end


function createPlayer(::Type{AllBinaryMediaManager}, resource)
        if jStartsWith(resource, staticGet_TONE_DEVICE_LOCATOR(Manager))
            return AllBinary.createPlayerFromInputStream(AllBinaryMediaManager, AllBinary.newByteArrayInputStream(AllBinary.getInstance(NullUtil).NULL_BYTE_ARRAY), AllBinary.getName(AllBinary.getInstance(AudioContentTypeDataFactory).MIME_AUDIO_TONE))
        elseif AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(GameFeatureFactory).SOUND)
            try
                local inputStream = AllBinary.getResourceAsStream(AllBinary.getInstance(ResourceUtil), resource)
                local bufferedInputStream = AllBinary.newBufferedInputStream(inputStream)
                return AllBinary.newPCClipWavPlayer(bufferedInputStream)
            catch e
                local logUtil = AllBinary.getInstance(LogUtil)
                local commonString = AllBinary.getInstance(CommonStrings)
                AllBinary.put(logUtil, commonString.EXCEPTION, staticGet_THIS(AllBinaryMediaManager), staticGet_CREATE_PLAYER(AllBinaryMediaManager), e)
                return staticGet_NO_PLAYER(NoPlayer)
            end
        else
            return staticGet_NO_PLAYER(NoPlayer)
        end
end


function createPlayerFromInputStream(::Type{AllBinaryMediaManager}, stream::jOverloadType(:InputStream), type_)
        throw(AllBinary.newMediaException("No Impl"))
end


function playTone(::Type{AllBinaryMediaManager}, frequency, time, volume)
    let jLock = jMonitor(AllBinaryMediaManager).lock
        Base.lock(jLock)
        try
        throw(AllBinary.newMediaException("No Impl"))
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function isInitialized(::Type{AllBinaryMediaManager})
        return true
end

