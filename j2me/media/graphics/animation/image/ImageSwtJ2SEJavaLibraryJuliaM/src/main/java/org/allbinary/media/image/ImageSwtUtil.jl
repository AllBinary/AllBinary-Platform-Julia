#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.media.image
# java-import org.eclipse.swt.graphics.Color
# java-import org.eclipse.swt.graphics.RGB
# java-import org.microemu.app.BareMain

mutable struct ImageSwtUtil <: JObject
    ImageSwtUtil() = new()
end

const ImageSwtUtil_instanceValue = Ref{Any}(nothing)
const ImageSwtUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ImageSwtUtil})
    if !ImageSwtUtil_instanceSet[]
        ImageSwtUtil_instanceSet[] = true
        ImageSwtUtil_instanceValue[] = AllBinary.newImageSwtUtil()
    end
    ImageSwtUtil_instanceValue[]
end
function staticSet_instance(::Type{ImageSwtUtil}, value)
    ImageSwtUtil_instanceSet[] = true
    ImageSwtUtil_instanceValue[] = value
end

function initFieldsImageSwtUtil(this::ImageSwtUtil)
    nothing
end

function initImageSwtUtil(this::ImageSwtUtil)
    initFieldsImageSwtUtil(this)
end

function newImageSwtUtil()
    this = ImageSwtUtil()
    initImageSwtUtil(this)
    this
end


function getInstance(::Type{ImageSwtUtil})
        return staticGet_instance(ImageSwtUtil)
end

