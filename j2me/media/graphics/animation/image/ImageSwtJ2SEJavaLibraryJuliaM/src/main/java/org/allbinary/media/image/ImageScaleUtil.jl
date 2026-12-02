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
# java-import org.allbinary.image.ImageCache
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings

mutable struct ImageScaleUtil <: JObject
    logUtil::Any
    commonStrings::Any
    imageCopyUtil::Any
    gameFeatureFactory::Any
    features::Any
    NO_COPY::Any
    ImageScaleUtil() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end

const ImageScaleUtil_instanceValue = Ref{Any}(nothing)
const ImageScaleUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ImageScaleUtil})
    if !ImageScaleUtil_instanceSet[]
        ImageScaleUtil_instanceSet[] = true
        ImageScaleUtil_instanceValue[] = AllBinary.newImageScaleUtil()
    end
    ImageScaleUtil_instanceValue[]
end
function staticSet_instance(::Type{ImageScaleUtil}, value)
    ImageScaleUtil_instanceSet[] = true
    ImageScaleUtil_instanceValue[] = value
end

function initFieldsImageScaleUtil(this::ImageScaleUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.imageCopyUtil = AllBinary.getInstance(ImageCopyUtil)
    this.gameFeatureFactory = AllBinary.getInstance(GameFeatureFactory)
    this.features = AllBinary.getInstance(Features)
    this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
    nothing
end


function getInstance(::Type{ImageScaleUtil})
        return staticGet_instance(ImageScaleUtil)
end


function initImageScaleUtil(this::ImageScaleUtil)
        initFieldsImageScaleUtil(this)
        nothing
        nothing
end

function newImageScaleUtil()
    initializeJavaClass(ImageScaleUtil)
    this = ImageScaleUtil()
    initImageScaleUtil(this)
    this
end


function createImage2(this::ImageScaleUtil, imageCache::jOverloadType(:ImageCache), originalImage::jOverloadType(:Image), scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached)
        return AllBinary.createImage3(this, imageCache, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, true)
end


function createImage3(this::ImageScaleUtil, imageCache::jOverloadType(:ImageCache), originalImage::jOverloadType(:Image), scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, mutable_)
        if !AllBinary.isFeature(this.features, this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
            AllBinary.putF(this.logUtil, this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return originalImage
        end
        local width::Int32 = AllBinary.getWidth(originalImage)
        local height::Int32 = AllBinary.getHeight(originalImage)
        local scaleX::Float32 = jDivide(scaleNominatorX, scaleDenominatorX)
        local scaleY::Float32 = jDivide(scaleNominatorY, scaleDenominatorY)
        local scaledImage = AllBinary.createImageWH(this.imageCopyUtil, originalImage, (jToInt32((scaleX * Float32(width))) % Int32), (jToInt32((scaleY * Float32(height))) % Int32), mutable_)
        return scaledImage
end


function scale2(this::ImageScaleUtil, originalImage::jOverloadType(:Image), originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY)
        AllBinary.scale(this, originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, true)
        nothing
end


function scale(this::ImageScaleUtil, originalImage::jOverloadType(:Image), originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, mutable_)
        local width::Int32 = AllBinary.getWidth(originalImage)
        local height::Int32 = AllBinary.getHeight(originalImage)
        local scaledImage = AllBinary.createImageWH(this.imageCopyUtil, originalImage, (jToInt32((scaleX * Float32(width))) % Int32), (jToInt32((scaleY * Float32(height))) % Int32), mutable_)
        originalImageArray[(0 % Int32) + 1] = scaledImage
        nothing
end

