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
mutable struct WorkSound <: JObject
    WorkSound() = new()
end

const WorkSound_soundInterfaceValue = Ref{Any}(nothing)
const WorkSound_soundInterfaceSet = Ref(false)
function staticGet_soundInterface(::Type{WorkSound})
    if !WorkSound_soundInterfaceSet[]
        WorkSound_soundInterfaceSet[] = true
        WorkSound_soundInterfaceValue[] = newWorkSound()
    end
    WorkSound_soundInterfaceValue[]
end
function staticSet_soundInterface(::Type{WorkSound}, value)
    WorkSound_soundInterfaceSet[] = true
    WorkSound_soundInterfaceValue[] = value
end

function initFieldsWorkSound(this::WorkSound)
    nothing
end


function initWorkSound(this::WorkSound)
        initCompositeSound(this, "resource:/wav/work.wav")
        nothing
end

function newWorkSound()
    this = WorkSound()
    initWorkSound(this)
    this
end


function getInstance(::Type{WorkSound})
        return staticGet_soundInterface(WorkSound)
end

