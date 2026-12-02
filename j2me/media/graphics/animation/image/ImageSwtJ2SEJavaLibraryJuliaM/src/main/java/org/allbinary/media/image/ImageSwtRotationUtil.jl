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
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.game.configuration.feature.GameFeatureFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.eclipse.swt.SWT
# java-import org.eclipse.swt.graphics.GC
# java-import org.eclipse.swt.graphics.ImageData
# java-import org.eclipse.swt.graphics.Image

mutable struct ImageSwtRotationUtil <: JObject
    logUtil::Any
    commonStrings::Any
    imageUtil::Any
    gameFeatureFactory::Any
    features::Any
    NO_COPY::Any
    ImageSwtRotationUtil() = new(nothing, nothing, nothing, nothing, nothing, nothing)
end

const ImageSwtRotationUtil_instanceValue = Ref{Any}(nothing)
const ImageSwtRotationUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ImageSwtRotationUtil})
    if !ImageSwtRotationUtil_instanceSet[]
        ImageSwtRotationUtil_instanceSet[] = true
        ImageSwtRotationUtil_instanceValue[] = AllBinary.newImageSwtRotationUtil()
    end
    ImageSwtRotationUtil_instanceValue[]
end
function staticSet_instance(::Type{ImageSwtRotationUtil}, value)
    ImageSwtRotationUtil_instanceSet[] = true
    ImageSwtRotationUtil_instanceValue[] = value
end

function initFieldsImageSwtRotationUtil(this::ImageSwtRotationUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.imageUtil = AllBinary.getInstance(ImageUtil)
    this.gameFeatureFactory = AllBinary.getInstance(GameFeatureFactory)
    this.features = AllBinary.getInstance(Features)
    this.NO_COPY = "SWT should not copy images after initial loading as the alpha is not honored"
    nothing
end


function getInstance(::Type{ImageSwtRotationUtil})
        return staticGet_instance(ImageSwtRotationUtil)
end


function initImageSwtRotationUtil(this::ImageSwtRotationUtil)
        initFieldsImageSwtRotationUtil(this)
        nothing
        nothing
end

function newImageSwtRotationUtil()
    initializeJavaClass(ImageSwtRotationUtil)
    this = ImageSwtRotationUtil()
    initImageSwtRotationUtil(this)
    this
end


function getRotatedImage(this::ImageSwtRotationUtil, bufferedImage::jOverloadType(:Image), totalAngle)
        if !AllBinary.isFeature(this.features, this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
            AllBinary.putF(this.logUtil, this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return bufferedImage
        end
        return bufferedImage
end


function getRotatedImage2(this::ImageSwtRotationUtil, bufferedImage::jOverloadType(:Image), newBufferedImage::jOverloadType(:Image), gc::jOverloadType(:GC), angle)
        if !AllBinary.isFeature(this.features, this.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)
            AllBinary.putF(this.logUtil, this.NO_COPY, this, this.commonStrings.CONSTRUCTOR)
            return bufferedImage
        end
        return bufferedImage
end


function rotateImage(this::ImageSwtRotationUtil, originalSwtImage::jOverloadType(:Image), newSwtImage::jOverloadType(:Image), gc::jOverloadType(:GC), totalAngle)
        return AllBinary.getRotatedImage2(this, originalSwtImage, newSwtImage, gc, totalAngle)
end


function getRotatedImageSWT(this::ImageSwtRotationUtil, bufferedImage::jOverloadType(:Image), newSwtImage::jOverloadType(:Image), gc::jOverloadType(:GC), totalAngle)
        return AllBinary.getRotatedImage2(this, bufferedImage, newSwtImage, gc, totalAngle)
end


function getRotatedImages(this::ImageSwtRotationUtil, bufferedImage::jOverloadType(:Image), numberOfFrames, totalAngle)
        local bufferedImageArray = jNewArray(Any, numberOfFrames, nothing)
        local angle::Int32 = Int32(0)
        local size::Int32 = jArrayLength(bufferedImageArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            angle = (jDivide(totalAngle, size)) * index
            bufferedImageArray[index + 1] = AllBinary.getRotatedImage(this, bufferedImage, angle)
            finally
                index += Int32(1)
            end
            end
        end
        return bufferedImageArray
end


function createSpriteImage(this::ImageSwtRotationUtil, bufferedImageArray)
        local columns::Int32 = (9 % Int32)
        local rows::Int32 = (0 % Int32)
        local size::Int32 = jArrayLength(bufferedImageArray)
        if size < columns
            columns = size
        end
        rows = (jDivide(size, columns))
        if size % columns != (0 % Int32)
            rows += Int32(1)
        end
        local firstBufferedImage = bufferedImageArray[(0 % Int32) + 1]
        local imageData = AllBinary.getImageData(firstBufferedImage)
        local bufferedImage = AllBinary.create(this.imageUtil, imageData.width * columns, imageData.height * rows)
        local gc = AllBinary.newGC(bufferedImage)
        AllBinary.setAntialias(gc, staticGet_ON(SWT))
        AllBinary.setInterpolation(gc, staticGet_HIGH(SWT))
        local columnIndex::Int32 = (0 % Int32)
        local rowIndex::Int32 = (0 % Int32)
        local nextBufferedImage = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            if jDivide(index, (9 % Int32)) != (0 % Int32) && index % (9 % Int32) == (0 % Int32)
                rowIndex += Int32(1)
                columnIndex = (0 % Int32)
            end
            nextBufferedImage = bufferedImageArray[index + 1]
            imageData = AllBinary.getImageData(nextBufferedImage)
            AllBinary.drawImage(gc, bufferedImage, (0 % Int32), (0 % Int32), AllBinary.getBounds(bufferedImage).width, AllBinary.getBounds(bufferedImage).height, imageData.width * columnIndex, imageData.height * rowIndex, imageData.width, imageData.height)
            columnIndex += Int32(1)
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.dispose(gc)
        return bufferedImage
end

