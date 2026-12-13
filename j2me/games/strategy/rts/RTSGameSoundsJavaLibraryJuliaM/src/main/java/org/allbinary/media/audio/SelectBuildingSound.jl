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
mutable struct SelectBuildingSound <: JObject
    SelectBuildingSound() = new()
end

const SelectBuildingSound_soundInterfaceValue = Ref{Any}(nothing)
const SelectBuildingSound_soundInterfaceSet = Ref(false)
function staticGet_soundInterface(::Type{SelectBuildingSound})
    if !SelectBuildingSound_soundInterfaceSet[]
        SelectBuildingSound_soundInterfaceSet[] = true
        SelectBuildingSound_soundInterfaceValue[] = AllBinary.newSelectBuildingSound()
    end
    SelectBuildingSound_soundInterfaceValue[]
end
function staticSet_soundInterface(::Type{SelectBuildingSound}, value)
    SelectBuildingSound_soundInterfaceSet[] = true
    SelectBuildingSound_soundInterfaceValue[] = value
end

function initFieldsSelectBuildingSound(this::SelectBuildingSound)
    nothing
end


function initSelectBuildingSound(this::SelectBuildingSound)
        jInitBase(:CompositeSound, this, "resource:/wav/select_building.wav")
        nothing
end

function newSelectBuildingSound()
    initializeJavaClass(SelectBuildingSound)
    this = SelectBuildingSound()
    initSelectBuildingSound(this)
    this
end


function getInstance(::Type{SelectBuildingSound})
        return staticGet_soundInterface(SelectBuildingSound)
end

