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
# java-import org.allbinary.game.configuration.feature.GameFeatureFactory
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.graphics.opengles.OpenGLUtil
# java-import org.allbinary.image.opengles.OpenGLESDeviceImageTranslate
# java-import org.allbinary.image.opengles.OpenGLESImage
# java-import org.allbinary.image.opengles.OpenGLESImageExclusionUtil
# java-import org.allbinary.image.opengles.OpenGLESImageProperties
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.eclipse.swt.graphics.ImageData
# java-import org.microemu.app.ui.swt.SwtDeviceComponent
# java-import org.microemu.device.swt.PostLoadSwtImmutableImageProcessor
# java-import org.microemu.device.swt.PostLoadSwtMutableImageProcessor
# java-import org.microemu.device.swt.SwtImmutableImage
# java-import org.microemu.device.swt.SwtMutableImage

mutable struct ImageCopyUtil <: JObject
    logUtil::Any
    commonStrings::Any
    gameFeatureFactory::Any
    features::Any
    openGLFeatureFactory::Any
    openGLUtil::Any
    openGLESImageExclusionUtil::Any
    NO_COPY::Any
    UNABLE::Any
    INFORMATION::Any
    LEADERBOARD::Any
    ImageCopyUtil() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const ImageCopyUtil_instanceValue = Ref{Any}(nothing)
const ImageCopyUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ImageCopyUtil})
    if !ImageCopyUtil_instanceSet[]
        ImageCopyUtil_instanceSet[] = true
        ImageCopyUtil_instanceValue[] = AllBinary.newImageCopyUtil()
    end
    ImageCopyUtil_instanceValue[]
end
function staticSet_instance(::Type{ImageCopyUtil}, value)
    ImageCopyUtil_instanceSet[] = true
    ImageCopyUtil_instanceValue[] = value
end

function initFieldsImageCopyUtil(this::ImageCopyUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.gameFeatureFactory = AllBinary.getInstance(GameFeatureFactory)
    this.features = AllBinary.getInstance(Features)
    this.openGLFeatureFactory = AllBinary.getInstance(OpenGLFeatureFactory)
    this.openGLUtil = AllBinary.getInstance(OpenGLUtil)
    this.openGLESImageExclusionUtil = AllBinary.getInstance(OpenGLESImageExclusionUtil)
    this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
    this.UNABLE = "Unable to scale image without dimensions"
    this.INFORMATION = "about_"
    this.LEADERBOARD = "leaderboard"
    nothing
end


function getInstance(::Type{ImageCopyUtil})
        return staticGet_instance(ImageCopyUtil)
end


function initImageCopyUtil(this::ImageCopyUtil)
        initFieldsImageCopyUtil(this)
        nothing
        nothing
end

function newImageCopyUtil()
    initializeJavaClass(ImageCopyUtil)
    this = ImageCopyUtil()
    initImageCopyUtil(this)
    this
end


function createImageForRotation(this::ImageCopyUtil, originalImage::jOverloadType(:Image))
        if AllBinary.isFeature(this.features, this.openGLFeatureFactory.OPENGL)
            local image = originalImage
            image = AllBinary.addImage(SwtOpenGLESImageBridge, this.openGLUtil, image)
            return image
        else
            return AllBinary.createImage(this, originalImage)
        end
end


function createImage(this::ImageCopyUtil, originalImage::jOverloadType(:Image))
        if !AllBinary.isFeature(this.features, this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
            AllBinary.putF(this.logUtil, this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return originalImage
        end
        local originalImage2 = originalImage
        if AllBinary.isFeature(this.features, this.openGLFeatureFactory.OPENGL)
            if AllBinary.getType(originalImage) >= staticGet_TYPE(OpenGLESImage)
                local openGLESImage = AllBinary.getOpenGLESImage(SwtOpenGLESImageBridge, originalImage)
                originalImage2 = AllBinary.getBitmapImage(SwtOpenGLESImageBridge, openGLESImage)
            end
        end
        local image = nothing
        if AllBinary.isMutable(originalImage2)
            local originalMutableImage = (originalImage2)
            image = AllBinary.newSwtMutableImage(AllBinary.createImage(SwtDeviceComponent, AllBinary.getImageData(originalMutableImage.image)))
        else
            local originalImmutableImage = (originalImage2)
            image = AllBinary.newSwtMutableImage(AllBinary.createImage(SwtDeviceComponent, AllBinary.getImageData(originalImmutableImage.image)))
        end
        image = AllBinary.addImage(SwtOpenGLESImageBridge, this.openGLUtil, image)
        return image
end


function createImageWH(this::ImageCopyUtil, originalImage::jOverloadType(:Image), width, height, mutable_)
        local originalImage2 = originalImage
        if !AllBinary.isFeature(this.features, this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
            AllBinary.putF(this.logUtil, this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return originalImage
        end
        if AllBinary.isFeature(this.features, this.openGLFeatureFactory.OPENGL)
            if AllBinary.isCustomScaling(SwtOpenGLESImageBridge, this.openGLESImageExclusionUtil, originalImage)
                return AllBinary.createImage2(this, originalImage, width, height, mutable_)
            end
            if AllBinary.getType(originalImage) >= staticGet_TYPE(OpenGLESImage)
                local openGLESImage = AllBinary.getOpenGLESImage(SwtOpenGLESImageBridge, originalImage)
                originalImage2 = AllBinary.getBitmapImage(SwtOpenGLESImageBridge, openGLESImage)
            end
        end
        local image = nothing
        if AllBinary.isMutable(originalImage2) && mutable_
            local originalMutableImage = (originalImage2)
            if AllBinary.getImage(originalMutableImage) !== nothing
                imageData2 = AllBinary.getImageData(originalMutableImage.image)
                imageData = AllBinary.scaledTo(imageData2, width, height)
                image = AllBinary.newSwtMutableImage(AllBinary.createImage(SwtDeviceComponent, imageData))
            else
                image = AllBinary.newSwtMutableImage(AllBinary.getName(originalMutableImage), AllBinary.newPostLoadSwtMutableImageProcessor(originalMutableImage))
            end
        else
            local originalImmutableImage = (originalImage2)
            if AllBinary.getImage(originalImmutableImage) !== nothing
                local imageData2 = AllBinary.getImageData(originalImmutableImage.image)
                if width > (0 % Int32) && height > (0 % Int32)
                    local imageData = AllBinary.scaledTo(imageData2, width, height)
                    image = AllBinary.newSwtImmutableImage(AllBinary.getName(originalImage), AllBinary.createImage(SwtDeviceComponent, imageData))
                else
                    AllBinary.putF(this.logUtil, this.UNABLE, this, this.commonStrings.CONSTRUCTOR)
                    image = AllBinary.newSwtImmutableImage(AllBinary.getName(originalImmutableImage), AllBinary.newPostLoadSwtImmutableImageProcessor(originalImmutableImage))
                end
            else
                image = AllBinary.newSwtImmutableImage(AllBinary.getName(originalImmutableImage), AllBinary.newPostLoadSwtImmutableImageProcessor(originalImmutableImage))
            end
        end
        image = AllBinary.addImage(SwtOpenGLESImageBridge, this.openGLUtil, image)
        return image
end


function createImage2(this::ImageCopyUtil, originalImage::jOverloadType(:Image), width, height, mutable_)
        local originalImage2 = originalImage
        if !AllBinary.isFeature(this.features, this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
            AllBinary.putF(this.logUtil, this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return originalImage
        end
        local image = nothing
        if AllBinary.isFeature(this.features, this.openGLFeatureFactory.OPENGL)
            local displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
            if AllBinary.getType(originalImage) >= staticGet_TYPE(OpenGLESImage)
                openGLESImage = AllBinary.getOpenGLESImage(SwtOpenGLESImageBridge, originalImage)
                openGLESImageProperties = openGLESImage.openGLESImageProperties
                local openGLWidth::Int32 = AllBinary.getWidth(openGLESImage.openGLBitmap)
                local openGLHeight::Int32 = AllBinary.getHeight(openGLESImage.openGLBitmap)
                openGLESImageProperties.scaleX2 = (jDivide((Float32(width)), Float32(openGLWidth)))
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2
                openGLESImageProperties.scaleY2 = (jDivide((Float32(height)), Float32(openGLHeight)))
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75f0
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75f0
                if AllBinary.getHeight(originalImage) % (2 % Int32) != (0 % Int32)
                    openGLESImageProperties.scaleX2 += jDivide(1.0f0, Float32(openGLWidth))
                    openGLESImageProperties.scaleY2 += jDivide(1.0f0, Float32(openGLHeight))
                end
                image = AllBinary.asImage(SwtOpenGLESImageBridge, openGLESImage)
            else
                image = originalImage
                local openGLESImage = AllBinary.getOpenGLESImage(SwtOpenGLESImageBridge, AllBinary.addImage(SwtOpenGLESImageBridge, this.openGLUtil, image))
                local openGLESImageProperties = openGLESImage.openGLESImageProperties
                openGLESImageProperties.scaleX2 = Float32((jDivide((Float32(width)), AllBinary.getWidth(openGLESImage))))
                openGLESImageProperties.scaleX = openGLESImageProperties.scaleX2
                openGLESImageProperties.scaleY2 = Float32((jDivide((Float32(height)), AllBinary.getHeight(openGLESImage))))
                openGLESImageProperties.scaleY = openGLESImageProperties.scaleY2
                if AllBinary.startsWith(AllBinary.getName(image), this.INFORMATION)
                    openGLESImage.openGLESImageTranslate = AllBinary.newOpenGLESDeviceImageTranslate()
                    openGLESDeviceImageTranslate = (openGLESImage.openGLESImageTranslate)
                    openGLESDeviceImageTranslate.translateX = jDivide(jDivide(AllBinary.getLastWidth(displayInfoSingleton), 1.4f0), openGLESImageProperties.scaleX)
                    openGLESDeviceImageTranslate.translateY = jDivide(jDivide(AllBinary.getLastHeight(displayInfoSingleton), (4 % Int32)), openGLESImageProperties.scaleY)
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.25f0
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.25f0
                else
                    openGLESImageProperties.scaleX = openGLESImageProperties.scaleX * 0.75f0
                    openGLESImageProperties.scaleY = openGLESImageProperties.scaleY * 0.75f0
                    if AllBinary.startsWith(AllBinary.getName(image), this.LEADERBOARD)
                        openGLESImage.openGLESImageTranslate = AllBinary.newOpenGLESDeviceImageTranslate()
                        local openGLESDeviceImageTranslate = (openGLESImage.openGLESImageTranslate)
                        openGLESDeviceImageTranslate.translateX = jDivide(jDivide(-AllBinary.getLastWidth(displayInfoSingleton), (40 % Int32)), openGLESImageProperties.scaleX)
                    end
                    if AllBinary.startsWith(AllBinary.getName(image), this.LEADERBOARD)
                        nothing
                    else
                        openGLESImageProperties.scaleX = 1.0f0
                        openGLESImageProperties.scaleY = 1.0f0
                    end
                end
                image = AllBinary.asImage(SwtOpenGLESImageBridge, openGLESImage)
            end
        else
            if AllBinary.isMutable(originalImage2) && mutable_
                local originalMutableImage = (originalImage2)
                if AllBinary.getImage(originalMutableImage) !== nothing
                    imageData2 = AllBinary.getImageData(originalMutableImage.image)
                    imageData = AllBinary.scaledTo(imageData2, width, height)
                    image = AllBinary.newSwtMutableImage(AllBinary.createImage(SwtDeviceComponent, imageData))
                else
                    image = AllBinary.newSwtMutableImage(AllBinary.getName(originalMutableImage), AllBinary.newPostLoadSwtMutableImageProcessor(originalMutableImage))
                end
            else
                local originalImmutableImage = (originalImage2)
                if AllBinary.getImage(originalImmutableImage) !== nothing
                    local imageData2 = AllBinary.getImageData(originalImmutableImage.image)
                    local imageData = AllBinary.scaledTo(imageData2, width, height)
                    image = AllBinary.newSwtImmutableImage(AllBinary.getName(originalImage), AllBinary.createImage(SwtDeviceComponent, imageData))
                else
                    image = AllBinary.newSwtImmutableImage(AllBinary.getName(originalImmutableImage), AllBinary.newPostLoadSwtImmutableImageProcessor(originalImmutableImage))
                end
            end
            image = AllBinary.addImage(SwtOpenGLESImageBridge, this.openGLUtil, image)
        end
        return image
end


function createImageScale(this::ImageCopyUtil, originalImage::jOverloadType(:Image), canvasScale, resize)
        if !AllBinary.isFeature(this.features, this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
            AllBinary.putF(this.logUtil, this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return originalImage
        end
        local newWidth::Int32 = jNarrow(Int32, (AllBinary.getWidth(originalImage) * canvasScale))
        local newHeight::Int32 = jNarrow(Int32, (AllBinary.getHeight(originalImage) * canvasScale))
        if resize
            if newWidth < newHeight
                newWidth = newHeight
            end
            if newHeight < newWidth
                newHeight = newWidth
            end
        end
        local image = AllBinary.createImageWH(this, originalImage, newWidth, newHeight, true)
        if AllBinary.isMutable(image)
            originalImageData = AllBinary.getImageData(((AllBinary.getImage(originalImage))))
            local mutableImage2 = (image)
            halfWidthDelta = jDivide((newWidth - AllBinary.getWidth(originalImage)), (2 % Int32))
            halfHeightDelta = jDivide((newHeight - AllBinary.getHeight(originalImage)), (2 % Int32))
            originalPixelArray = jNewArray(Int32, AllBinary.getWidth(originalImage) * AllBinary.getHeight(originalImage), Int32(0))
            newPixelArray = jNewArray(Int32, AllBinary.getWidth(image) * AllBinary.getHeight(image), Int32(0))
            width = AllBinary.getWidth(originalImage)
            height = AllBinary.getHeight(originalImage)
            let
                i = (0 % Int32)
                while i < height
                try
                AllBinary.getPixels(originalImageData, (0 % Int32), i, width, originalPixelArray, (i * width))
                finally
                    i += Int32(1)
                end
                end
            end
            let
                index = halfWidthDelta
                while index < width
                try
                let
                    index2 = halfHeightDelta
                    while index2 < height
                    try
                    newPixelArray[index + (index2 * width) + 1] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width) + 1]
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
            AllBinary.setPixels(AllBinary.getImageData(((AllBinary.getImage(mutableImage2)))), (0 % Int32), (0 % Int32), AllBinary.getWidth(image), newPixelArray, (0 % Int32))
            return image
        else
            local originalImmutableImage = (image)
            local originalImageData = AllBinary.getImageData(((AllBinary.getImage(originalImage))))
            local halfWidthDelta::Int32 = jDivide((newWidth - AllBinary.getWidth(originalImage)), (2 % Int32))
            local halfHeightDelta::Int32 = jDivide((newHeight - AllBinary.getHeight(originalImage)), (2 % Int32))
            local originalPixelArray = jNewArray(Int32, AllBinary.getWidth(originalImage) * AllBinary.getHeight(originalImage), Int32(0))
            local newPixelArray = jNewArray(Int32, AllBinary.getWidth(image) * AllBinary.getHeight(image), Int32(0))
            local width::Int32 = AllBinary.getWidth(originalImage)
            local height::Int32 = AllBinary.getHeight(originalImage)
            let
                local i::Int32 = (0 % Int32)
                while i < height
                try
                AllBinary.getPixels(originalImageData, (0 % Int32), i, width, originalPixelArray, (i * width))
                finally
                    i += Int32(1)
                end
                end
            end
            let
                local index::Int32 = halfWidthDelta
                while index < width
                try
                let
                    local index2::Int32 = halfHeightDelta
                    while index2 < height
                    try
                    newPixelArray[index + (index2 * width) + 1] = originalPixelArray[(index - halfWidthDelta) + ((index2 - halfHeightDelta) * width) + 1]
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
            AllBinary.setPixels(AllBinary.getImageData(((AllBinary.getImage(originalImmutableImage)))), (0 % Int32), (0 % Int32), AllBinary.getWidth(image), newPixelArray, (0 % Int32))
            return image
        end
end

