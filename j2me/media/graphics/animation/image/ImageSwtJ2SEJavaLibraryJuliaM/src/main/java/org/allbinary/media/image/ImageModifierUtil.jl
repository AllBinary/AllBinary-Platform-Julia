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
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.image.opengles.ModifierOpenGLESImageProcessor
# java-import org.allbinary.image.opengles.OpenGLESImage
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.eclipse.swt.graphics.ImageData
# java-import org.microemu.device.swt.SwtImmutableImage
# java-import org.microemu.device.swt.SwtMutableImage

mutable struct ImageModifierUtil <: JObject
    logUtil::Any
    imageCopyUtil::Any
    features::Any
    ImageModifierUtil() = new(nothing, nothing, nothing)
end

const ImageModifierUtil_instanceValue = Ref{Any}(nothing)
const ImageModifierUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ImageModifierUtil})
    if !ImageModifierUtil_instanceSet[]
        ImageModifierUtil_instanceSet[] = true
        ImageModifierUtil_instanceValue[] = AllBinary.newImageModifierUtil()
    end
    ImageModifierUtil_instanceValue[]
end
function staticSet_instance(::Type{ImageModifierUtil}, value)
    ImageModifierUtil_instanceSet[] = true
    ImageModifierUtil_instanceValue[] = value
end

function initFieldsImageModifierUtil(this::ImageModifierUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.imageCopyUtil = AllBinary.getInstance(ImageCopyUtil)
    this.features = AllBinary.getInstance(Features)
    nothing
end

function initImageModifierUtil(this::ImageModifierUtil)
    initFieldsImageModifierUtil(this)
end

function newImageModifierUtil()
    this = ImageModifierUtil()
    initImageModifierUtil(this)
    this
end


function getInstanceOrCreate(::Type{ImageModifierUtil})
        return staticGet_instance(ImageModifierUtil)
end


function setBasicColorP(this::ImageModifierUtil, basicColor::jOverloadType(:BasicColor))
        nothing
        nothing
end


function setColor(this::ImageModifierUtil, unusedOriginalImage::jOverloadType(:Image), image::jOverloadType(:Image), imageIndex, basicColor::jOverloadType(:BasicColor))
        local newBufferedImage = nothing
        if AllBinary.isMutable(image)
            swtImage = (image)
            newBufferedImage = (AllBinary.getImage(swtImage))
        else
            local swtImage = (image)
            newBufferedImage = (AllBinary.getImage(swtImage))
        end
        local r::Int16 = basicColor.red
        local g::Int16 = basicColor.green
        local b::Int16 = basicColor.blue
        local width::Int32 = AllBinary.getWidth(image)
        local height::Int32 = AllBinary.getHeight(image)
        local imageData = AllBinary.getImageData(newBufferedImage)
        if imageData.depth == (24 % Int32)
            local rx::Int32 = Int32(0)
            local gx::Int32 = Int32(0)
            local bx::Int32 = Int32(0)
            local index3::Int32 = Int32(0)
            let
                local index::Int32 = (0 % Int32)
                while index < width
                try
                let
                    local index2::Int32 = (0 % Int32)
                    while index2 < height
                    try
                    index3 = jAdd((index2 * imageData.bytesPerLine), (index * (4 % Int32)))
                    rx = (imageData.data[index3 + 1] & (0xFF % Int32)) << (16 % Int32)
                    gx = (imageData.data[index3 + (1 % Int32) + 1] & (0xFF % Int32)) << (8 % Int32)
                    bx = (imageData.data[index3 + (2 % Int32) + 1] & (0xFF % Int32))
                    if rx != (0 % Int32) || gx != (0 % Int32) || bx != (0 % Int32)
                        imageData.data[index3 + 1] = jNarrow(Int8, r)
                        imageData.data[index3 + (1 % Int32) + 1] = jNarrow(Int8, g)
                        imageData.data[index3 + (2 % Int32) + 1] = jNarrow(Int8, b)
                    end
                    finally
                        index2 += Int32(1)
                    end
                    end
                end
                finally
                    index += Int32(1)
                end
                end
            end
        end
        nothing
end


function changeColor(this::ImageModifierUtil, unusedOriginalImage::jOverloadType(:Image), image::jOverloadType(:Image), imageIndex, basicColor::jOverloadType(:BasicColor))
        if AllBinary.isFeature(this.features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            if AllBinary.getType(image) >= staticGet_TYPE(OpenGLESImage)
                local openGLESImage = AllBinary.getOpenGLESImage(SwtOpenGLESImageBridge, image)
                openGLESImage.imageProcessor = AllBinary.getInstance(ModifierOpenGLESImageProcessor)
                openGLESImage.openGLESImageProperties.redf = AllBinary.getRedComponent(basicColor)
                openGLESImage.openGLESImageProperties.greenf = AllBinary.getGreenComponent(basicColor)
                openGLESImage.openGLESImageProperties.bluef = AllBinary.getBlueComponent(basicColor)
                return
            end
        end
        local newBufferedImage = nothing
        if AllBinary.isMutable(image)
            swtImage = (image)
            newBufferedImage = (AllBinary.getImage(swtImage))
        else
            local swtImage = (image)
            newBufferedImage = (AllBinary.getImage(swtImage))
        end
        local MAX::Float32 = 255.0f0
        local r::Float32 = jDivide((Float32(basicColor.red)), MAX)
        local g::Float32 = jDivide((Float32(basicColor.green)), MAX)
        local b::Float32 = jDivide((Float32(basicColor.blue)), MAX)
        local rx::Int32 = Int32(0)
        local gx::Int32 = Int32(0)
        local bx::Int32 = Int32(0)
        local imageData = AllBinary.getImageData(newBufferedImage)
        if imageData.depth == (24 % Int32)
            local size::Int32 = jArrayLength(imageData.data)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                rx = (imageData.data[index + 1] & (0xFF % Int32)) << (16 % Int32)
                gx = (imageData.data[index + (1 % Int32) + 1] & (0xFF % Int32)) << (8 % Int32)
                bx = (imageData.data[index + (2 % Int32) + 1] & (0xFF % Int32))
                rx = (jToInt32(rx * r) % Int32)
                gx = (jToInt32(gx * g) % Int32)
                bx = (jToInt32(bx * b) % Int32)
                imageData.data[index + 1] = jNarrow(Int8, rx)
                imageData.data[index + (1 % Int32) + 1] = jNarrow(Int8, gx)
                imageData.data[index + (2 % Int32) + 1] = jNarrow(Int8, bx)
                finally
                    index += (4 % Int32)
                end
                end
            end
        end
        nothing
end


function setAlpha(this::ImageModifierUtil, unusedOriginalImage::jOverloadType(:Image), image::jOverloadType(:Image), imageIndex, alphaInt)
        if AllBinary.isFeature(this.features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL)
            if AllBinary.getType(image) >= staticGet_TYPE(OpenGLESImage)
                local openGLESImage = AllBinary.getOpenGLESImage(SwtOpenGLESImageBridge, image)
                openGLESImage.imageProcessor = AllBinary.getInstance(ModifierOpenGLESImageProcessor)
                openGLESImage.openGLESImageProperties.alphaf = jDivide((Float32(alphaInt)), 255.0f0)
                return
            end
        end
        AllBinary.setAlphaSWT(this, image, alphaInt)
        nothing
end


function setAlphaSWT(this::ImageModifierUtil, image::jOverloadType(:Image), alphaInt)
        local alpha::Int8 = jNarrow(Int8, alphaInt)
        local newBufferedImage = nothing
        if AllBinary.isMutable(image)
            swtImage = (image)
            newBufferedImage = (AllBinary.getImage(swtImage))
        else
            local swtImage = (image)
            newBufferedImage = (AllBinary.getImage(swtImage))
        end
        AllBinary.getImageData(newBufferedImage).alpha = alpha
        nothing
end


function getImageArray(this::ImageModifierUtil, originalImageArray)
        try
            local newImageArray = jNewArray(Any, jArrayLength(originalImageArray), nothing)
            local size::Int32 = jArrayLength(newImageArray)
            local originalImage = nothing
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                originalImage = originalImageArray[index + 1]
                local image = AllBinary.createImage(this.imageCopyUtil, originalImage)
                newImageArray[index + 1] = image
                finally
                    index += Int32(1)
                end
                end
            end
            return newImageArray
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.putOE(PreLogUtil, commonStrings.EXCEPTION, this, "getImageArray", e)
            return originalImageArray
        end
end


function handleImage(this::ImageModifierUtil, imageArray, index, image::jOverloadType(:Image))
        nothing
        nothing
end


function reset(this::ImageModifierUtil)
        nothing
        nothing
end

