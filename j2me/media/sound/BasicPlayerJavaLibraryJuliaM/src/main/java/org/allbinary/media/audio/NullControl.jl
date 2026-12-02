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
# java-import javax.microedition.media.Control
# java-interfaces NullControl Control

mutable struct NullControl <: JObject
    NullControl() = new()
end


function initFieldsNullControl(this::NullControl)
    nothing
end

function initNullControl(this::NullControl)
    initFieldsNullControl(this)
end

function newNullControl()
    this = NullControl()
    initNullControl(this)
    this
end

