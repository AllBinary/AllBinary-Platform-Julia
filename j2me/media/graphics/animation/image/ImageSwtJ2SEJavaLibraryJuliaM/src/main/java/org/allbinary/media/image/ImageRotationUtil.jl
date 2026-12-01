#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
    
=#
# Generated Code Do Not Modify
# package org.allbinary.media.image

mutable struct ImageRotationUtil <: JObject
    imageSwtRotationUtil::Any
    features::Any
    ImageRotationUtil() = new()
end

const ImageRotationUtil_instanceValue = Ref{Any}(nothing)
const ImageRotationUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ImageRotationUtil})
    if !ImageRotationUtil_instanceSet[]
        ImageRotationUtil_instanceSet[] = true
        ImageRotationUtil_instanceValue[] = newImageRotationUtil()
    end
    ImageRotationUtil_instanceValue[]
end
function staticSet_instance(::Type{ImageRotationUtil}, value)
    ImageRotationUtil_instanceSet[] = true
    ImageRotationUtil_instanceValue[] = value
end

function initFieldsImageRotationUtil(this::ImageRotationUtil)
    this.imageSwtRotationUtil = nothing
    this.features = nothing
    this.imageSwtRotationUtil = AllBinary.getInstance(ImageSwtRotationUtil)
    this.features = AllBinary.getInstance(Features)
    nothing
end


function getInstance(::Type{ImageRotationUtil})
        return staticGet_instance(ImageRotationUtil)
end


function initImageRotationUtil(this::ImageRotationUtil)
        initFieldsImageRotationUtil(this)
        nothing
        nothing
end

function newImageRotationUtil()
    this = ImageRotationUtil()
    initImageRotationUtil(this)
    this
end


function rotateImage(this::ImageRotationUtil, originalImage, image, totalAngle)
        local originalImage2 = originalImage
        if AllBinary.isFeature(this.features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            if AllBinary.getType(image) >= staticGet_TYPE(OpenGLESImage)
                local openGLESImage = AllBinary.getOpenGLESImage(SwtOpenGLESImageBridge, image)
                openGLESImage.openGLESImageProperties.angle = totalAngle
                return
            else
                AllBinary.put(PreLogUtil, jstr(jstr(jstr("OpenGL but image is: ") * jstr(image)) * jstr(" type: ")) * jstr(AllBinary.getType(image)), this, "rotateImage")
            end
        end
        local originalSwtImage = ((AllBinary.getImage(originalImage2)))
        local gc = nothing
        local copySwtImage = nothing
        if AllBinary.isMutable(image)
            local swtImage = (image)
            copySwtImage = (AllBinary.getImage(swtImage))
            gc = AllBinary.getGc(swtImage)
            AllBinary.rotateImage(this.imageSwtRotationUtil, originalSwtImage, copySwtImage, gc, totalAngle)
        else
            AllBinary.put(PreLogUtil, jstr("No rotation for: ") * jstr(AllBinary.toString(image)), this, "rotateImage")
        end
        nothing
end


function createRotatedImage(this::ImageRotationUtil, originalImage, rotationInDegrees)
        return originalImage
end

