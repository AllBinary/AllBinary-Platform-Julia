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
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.image.opengles.OpenGLESImage
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.eclipse.swt.graphics.GC
# java-import org.microemu.device.swt.SwtImmutableImage
# java-import org.microemu.device.swt.SwtMutableImage

mutable struct ImageRotationUtil <: JObject
    imageSwtRotationUtil::Any
    features::Any
    ImageRotationUtil() = new(nothing, nothing)
end

const ImageRotationUtil_instanceValue = Ref{Any}(nothing)
const ImageRotationUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ImageRotationUtil})
    if !ImageRotationUtil_instanceSet[]
        ImageRotationUtil_instanceSet[] = true
        ImageRotationUtil_instanceValue[] = AllBinary.newImageRotationUtil()
    end
    ImageRotationUtil_instanceValue[]
end
function staticSet_instance(::Type{ImageRotationUtil}, value)
    ImageRotationUtil_instanceSet[] = true
    ImageRotationUtil_instanceValue[] = value
end

function initFieldsImageRotationUtil(this::ImageRotationUtil)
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
    initializeJavaClass(ImageRotationUtil)
    this = ImageRotationUtil()
    initImageRotationUtil(this)
    this
end


function rotateImage(this::ImageRotationUtil, originalImage::jOverloadType(:Image), image::jOverloadType(:Image), totalAngle)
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


function createRotatedImage(this::ImageRotationUtil, originalImage::jOverloadType(:Image), rotationInDegrees)
        return originalImage
end

