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


function init(::Type{AllBinaryMediaManager}, soundsFactoryInterface)
        local logUtil = AllBinary.getInstance(LogUtil)
        local commonString = AllBinary.getInstance(CommonStrings)
        AllBinary.putF(logUtil, commonString.START, staticGet_THIS(AllBinaryMediaManager), commonString.INIT)
        AllBinary.addNormalPortion(AllBinary.getInstance(ProgressCanvasFactory), Int32(50), "Media Manager")
        AllBinary.init(newSounds(soundsFactoryInterface))
        nothing
end


function shutdown(::Type{AllBinaryMediaManager}, soundsFactoryInterface)
        AllBinary.stopAll(newSounds(soundsFactoryInterface))
        AllBinary.closeAll(newSounds(soundsFactoryInterface))
        AllBinary.gc(AllBinary.getInstance(TsUtil))
        nothing
end


function createPlayer(::Type{AllBinaryMediaManager}, resource)
        if jStartsWith(resource, staticGet_TONE_DEVICE_LOCATOR(Manager))
            return AllBinary.createPlayerFromInputStream(AllBinaryMediaManager, newByteArrayInputStream(AllBinary.getInstance(NullUtil).NULL_BYTE_ARRAY), AllBinary.getName(AllBinary.getInstance(AudioContentTypeDataFactory).MIME_AUDIO_TONE))
        elseif AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(GameFeatureFactory).SOUND)
            try
                local inputStream = AllBinary.getResourceAsStream(AllBinary.getInstance(ResourceUtil), resource)
                local bufferedInputStream = newBufferedInputStream(inputStream)
                return newPCClipWavPlayer(bufferedInputStream)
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


function createPlayerFromInputStream(::Type{AllBinaryMediaManager}, stream, type_)
        throw(newMediaException("No Impl"))
end


function playTone(::Type{AllBinaryMediaManager}, frequency, time, volume)
        throw(newMediaException("No Impl"))
        nothing
end


function isInitialized(::Type{AllBinaryMediaManager})
        return true
end

