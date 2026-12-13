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
mutable struct BuildingSound <: JObject
    BuildingSound() = new()
end

const BuildingSound_soundInterfaceValue = Ref{Any}(nothing)
const BuildingSound_soundInterfaceSet = Ref(false)
function staticGet_soundInterface(::Type{BuildingSound})
    if !BuildingSound_soundInterfaceSet[]
        BuildingSound_soundInterfaceSet[] = true
        BuildingSound_soundInterfaceValue[] = AllBinary.newBuildingSound()
    end
    BuildingSound_soundInterfaceValue[]
end
function staticSet_soundInterface(::Type{BuildingSound}, value)
    BuildingSound_soundInterfaceSet[] = true
    BuildingSound_soundInterfaceValue[] = value
end

function initFieldsBuildingSound(this::BuildingSound)
    nothing
end


function initBuildingSound(this::BuildingSound)
        jInitBase(:CompositeSound, this, "resource:/wav/building.wav")
        nothing
end

function newBuildingSound()
    initializeJavaClass(BuildingSound)
    this = BuildingSound()
    initBuildingSound(this)
    this
end


function getInstance(::Type{BuildingSound})
        return staticGet_soundInterface(BuildingSound)
end

