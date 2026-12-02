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
# java-import javax.sound.sampled.AudioFormat

mutable struct NullAudioFormat <: JObject
    NullAudioFormat() = new()
end

const NullAudioFormat_NULL_AUDIO_FORMATValue = Ref{Any}(nothing)
const NullAudioFormat_NULL_AUDIO_FORMATSet = Ref(false)
function staticGet_NULL_AUDIO_FORMAT(::Type{NullAudioFormat})
    if !NullAudioFormat_NULL_AUDIO_FORMATSet[]
        NullAudioFormat_NULL_AUDIO_FORMATSet[] = true
        NullAudioFormat_NULL_AUDIO_FORMATValue[] = AllBinary.newAudioFormat(staticGet_Encoding(AudioFormat).PCM_UNSIGNED, 0.0f0, (0 % Int32), (0 % Int32), (0 % Int32), 0.0f0, false)
    end
    NullAudioFormat_NULL_AUDIO_FORMATValue[]
end
function staticSet_NULL_AUDIO_FORMAT(::Type{NullAudioFormat}, value)
    NullAudioFormat_NULL_AUDIO_FORMATSet[] = true
    NullAudioFormat_NULL_AUDIO_FORMATValue[] = value
end

function initFieldsNullAudioFormat(this::NullAudioFormat)
    nothing
end

function initNullAudioFormat(this::NullAudioFormat)
    initFieldsNullAudioFormat(this)
end

function newNullAudioFormat()
    this = NullAudioFormat()
    initNullAudioFormat(this)
    this
end

