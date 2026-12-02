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
# java-import javax.microedition.lcdui.Image

mutable struct ImageJ2MEScaleUtil <: JObject
    ImageJ2MEScaleUtil() = new()
end

const ImageJ2MEScaleUtil_instanceValue = Ref{Any}(nothing)
const ImageJ2MEScaleUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ImageJ2MEScaleUtil})
    if !ImageJ2MEScaleUtil_instanceSet[]
        ImageJ2MEScaleUtil_instanceSet[] = true
        ImageJ2MEScaleUtil_instanceValue[] = AllBinary.newImageJ2MEScaleUtil()
    end
    ImageJ2MEScaleUtil_instanceValue[]
end
function staticSet_instance(::Type{ImageJ2MEScaleUtil}, value)
    ImageJ2MEScaleUtil_instanceSet[] = true
    ImageJ2MEScaleUtil_instanceValue[] = value
end

function initFieldsImageJ2MEScaleUtil(this::ImageJ2MEScaleUtil)
    nothing
end


function getInstance(::Type{ImageJ2MEScaleUtil})
        return staticGet_instance(ImageJ2MEScaleUtil)
end


function initImageJ2MEScaleUtil(this::ImageJ2MEScaleUtil)
        initFieldsImageJ2MEScaleUtil(this)
        nothing
        nothing
end

function newImageJ2MEScaleUtil()
    initializeJavaClass(ImageJ2MEScaleUtil)
    this = ImageJ2MEScaleUtil()
    initImageJ2MEScaleUtil(this)
    this
end


function scaleArray(this::ImageJ2MEScaleUtil, images, width, height)
        local scaledImages = jNewArray(Any, jArrayLength(images), nothing)
        let
            local index::Int32 = jArrayLength(images)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            scaledImages[index + 1] = AllBinary.scale(this, images[index + 1], width, height)
            finally
            end
            end
        end
        return scaledImages
end


function scale(this::ImageJ2MEScaleUtil, image::jOverloadType(:Image), width, height)
        local scaledImage = AllBinary.createImageWH(AllBinary.getInstance(ImageCopyUtil), image, width, height, true)
        return scaledImage
end

