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
mutable struct UpgradeSound <: JObject
    UpgradeSound() = new()
end

const UpgradeSound_soundInterfaceValue = Ref{Any}(nothing)
const UpgradeSound_soundInterfaceSet = Ref(false)
function staticGet_soundInterface(::Type{UpgradeSound})
    if !UpgradeSound_soundInterfaceSet[]
        UpgradeSound_soundInterfaceSet[] = true
        UpgradeSound_soundInterfaceValue[] = AllBinary.newUpgradeSound()
    end
    UpgradeSound_soundInterfaceValue[]
end
function staticSet_soundInterface(::Type{UpgradeSound}, value)
    UpgradeSound_soundInterfaceSet[] = true
    UpgradeSound_soundInterfaceValue[] = value
end

function initFieldsUpgradeSound(this::UpgradeSound)
    nothing
end


function initUpgradeSound(this::UpgradeSound)
        jInitBase(:CompositeSound, this, "resource:/wav/upgrade.wav")
        nothing
end

function newUpgradeSound()
    initializeJavaClass(UpgradeSound)
    this = UpgradeSound()
    initUpgradeSound(this)
    this
end


function getInstance(::Type{UpgradeSound})
        return staticGet_soundInterface(UpgradeSound)
end

