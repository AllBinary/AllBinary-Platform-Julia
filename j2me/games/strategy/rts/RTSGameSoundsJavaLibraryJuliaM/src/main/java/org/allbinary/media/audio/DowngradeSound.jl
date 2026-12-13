#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
=#
# Generated Code Do Not Modify
# package org.allbinary.media.audio
# java-import org.allbinary.media.audio.CompositeSound
# java-import org.allbinary.media.audio.Sound

# extends CompositeSound: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DowngradeSound <: JObject
    DowngradeSound() = new()
end

const DowngradeSound_soundInterfaceValue = Ref{Any}(nothing)
const DowngradeSound_soundInterfaceSet = Ref(false)
function staticGet_soundInterface(::Type{DowngradeSound})
    if !DowngradeSound_soundInterfaceSet[]
        DowngradeSound_soundInterfaceSet[] = true
        DowngradeSound_soundInterfaceValue[] = AllBinary.newDowngradeSound()
    end
    DowngradeSound_soundInterfaceValue[]
end
function staticSet_soundInterface(::Type{DowngradeSound}, value)
    DowngradeSound_soundInterfaceSet[] = true
    DowngradeSound_soundInterfaceValue[] = value
end

function initFieldsDowngradeSound(this::DowngradeSound)
    nothing
end


function initDowngradeSound(this::DowngradeSound)
        jInitBase(:CompositeSound, this, "resource:/wav/downgrade.wav")
        nothing
end

function newDowngradeSound()
    initializeJavaClass(DowngradeSound)
    this = DowngradeSound()
    initDowngradeSound(this)
    this
end


function getInstance(::Type{DowngradeSound})
        return staticGet_soundInterface(DowngradeSound)
end

