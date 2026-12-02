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
# java-import javax.sound.sampled.Control

# extends Control: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NullJ2SEControl <: JObject
    NullJ2SEControl() = new()
end


function initFieldsNullJ2SEControl(this::NullJ2SEControl)
    nothing
end


function initNullJ2SEControl(this::NullJ2SEControl, type_::jOverloadType(:Type))
        jInitBase(:Control, this, type_)
        nothing
end

function newNullJ2SEControl(type_::jOverloadType(:Type))
    initializeJavaClass(NullJ2SEControl)
    this = NullJ2SEControl()
    initNullJ2SEControl(this, type_)
    this
end

