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

# extends CompositeSound: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AttackSound <: JObject
    AttackSound() = new()
end

const AttackSound_soundInterfaceValue = Ref{Any}(nothing)
const AttackSound_soundInterfaceSet = Ref(false)
function staticGet_soundInterface(::Type{AttackSound})
    if !AttackSound_soundInterfaceSet[]
        AttackSound_soundInterfaceSet[] = true
        AttackSound_soundInterfaceValue[] = newAttackSound()
    end
    AttackSound_soundInterfaceValue[]
end
function staticSet_soundInterface(::Type{AttackSound}, value)
    AttackSound_soundInterfaceSet[] = true
    AttackSound_soundInterfaceValue[] = value
end

function initFieldsAttackSound(this::AttackSound)
    nothing
end


function initAttackSound(this::AttackSound)
        initCompositeSound(this, "resource:/wav/attack.wav")
        nothing
end

function newAttackSound()
    this = AttackSound()
    initAttackSound(this)
    this
end


function getInstance(::Type{AttackSound})
        return staticGet_soundInterface(AttackSound)
end

