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

mutable struct ImageUtil <: JObject
    logUtil::Any
    commonStrings::Any
    commonSeps::Any
    IIOIMAGE_POOL_NAME::Any
    CREATE_BUFFERED_IMAGE::Any
    ImageUtil() = new()
end

const ImageUtil_instanceValue = Ref{Any}(nothing)
const ImageUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ImageUtil})
    if !ImageUtil_instanceSet[]
        ImageUtil_instanceSet[] = true
        ImageUtil_instanceValue[] = newImageUtil()
    end
    ImageUtil_instanceValue[]
end
function staticSet_instance(::Type{ImageUtil}, value)
    ImageUtil_instanceSet[] = true
    ImageUtil_instanceValue[] = value
end

function initFieldsImageUtil(this::ImageUtil)
    this.logUtil = nothing
    this.commonStrings = nothing
    this.commonSeps = nothing
    this.IIOIMAGE_POOL_NAME = nothing
    this.CREATE_BUFFERED_IMAGE = nothing
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.commonSeps = AllBinary.getInstance(CommonSeps)
    this.IIOIMAGE_POOL_NAME = "IIOIMAGE_POOL_NAME"
    this.CREATE_BUFFERED_IMAGE = "createBufferedImage"
    nothing
end


function getInstance(::Type{ImageUtil})
        return staticGet_instance(ImageUtil)
end


function initImageUtil(this::ImageUtil)
        initFieldsImageUtil(this)
        try
            AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        end
        nothing
end

function newImageUtil()
    this = ImageUtil()
    initImageUtil(this)
    this
end


function create(this::ImageUtil, width, height)
        local display = AllBinary.getDisplay(staticGet_shell(BareMain))
        return newImage(display, width, height)
end


function createBufferedImage(this::ImageUtil, bufferedImageArray, percent, scale)
        local size::Int32 = jArrayLength(bufferedImageArray)
        local scaledBufferedImageArray = jNewArray(Any, size, nothing)
        local bufferedImage = nothing
        local imageData = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            bufferedImage = bufferedImageArray[index + 1]
            imageData = AllBinary.getImageData(bufferedImage)
            local newWidth::Int32 = (((imageData.width * percent ÷ Int32(100))) % Int32)
            local newHeight::Int32 = (((imageData.height * percent ÷ Int32(100))) % Int32)
            scaledBufferedImageArray[index + 1] = AllBinary.createBufferedImage5(this, bufferedImage, newWidth, newHeight, scale)
            finally
                index += Int32(1)
            end
            end
        end
        return scaledBufferedImageArray
end


function createBufferedImage2(this::ImageUtil, bufferedImageArray, percent, scale)
        local size::Int32 = jArrayLength(bufferedImageArray)
        local scaledBufferedImageArray = jNewArray(Any, size, nothing)
        local bufferedImage = nothing
        local imageData = nothing
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            bufferedImage = bufferedImageArray[index + 1]
            imageData = AllBinary.getImageData(bufferedImage)
            local newWidth::Int32 = (((imageData.width * percent)) % Int32)
            local newHeight::Int32 = (((imageData.height * percent)) % Int32)
            scaledBufferedImageArray[index + 1] = AllBinary.createBufferedImage5(this, bufferedImage, newWidth, newHeight, scale)
            finally
                index += Int32(1)
            end
            end
        end
        return scaledBufferedImageArray
end


function createBufferedImage3(this::ImageUtil, bufferedImageArray, width, height, scale)
        local size::Int32 = jArrayLength(bufferedImageArray)
        local scaledBufferedImageArray = jNewArray(Any, size, nothing)
        let
            local index::Int32 = Int32(0)
            while index < size
            try
            scaledBufferedImageArray[index + 1] = AllBinary.createBufferedImage5(this, bufferedImageArray[index + 1], width, height, scale)
            finally
                index += Int32(1)
            end
            end
        end
        return scaledBufferedImageArray
end


function createBufferedImage4(this::ImageUtil, bufferedImage, newWidth, newHeight)
        return AllBinary.createBufferedImage5(this, bufferedImage, newWidth, newHeight, true)
end


function createBufferedImage5(this::ImageUtil, bufferedImage, newWidth, newHeight, scale)
        return AllBinary.createBufferedImage6(this, bufferedImage, newWidth, newHeight, scale, false)
end


function createBufferedImage6(this::ImageUtil, bufferedImage, newWidth, newHeight, scale, allowTranslate)
        local imageData = AllBinary.getImageData(bufferedImage)
        local width::Float32 = imageData.width
        local height::Float32 = imageData.height
        local d_newWidth::Float32 = Float32(newWidth)
        local d_newHeight::Float32 = Float32(newHeight)
        local widthRatio::Float32 = d_newWidth / width
        local heightRatio::Float32 = d_newHeight / height
        local ratioX::Float32 = 1.0f0
        local ratioY::Float32 = 1.0f0
        if scale
            ratioX = widthRatio
            ratioY = heightRatio
        end
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendfloat(AllBinary.append(AllBinary.appendfloat(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.appendint(AllBinary.append(AllBinary.appendfloat(AllBinary.append(AllBinary.appendfloat(newStringMaker(), width), this.commonSeps.FORWARD_SLASH), height), this.commonSeps.COLON), newWidth), this.commonSeps.FORWARD_SLASH), newHeight), this.commonSeps.COLON), widthRatio), this.commonSeps.FORWARD_SLASH), heightRatio)), this, this.CREATE_BUFFERED_IMAGE)
        local dx::Float32 = 0.0f0
        local dy::Float32 = 0.0f0
        if !scale && allowTranslate
            dx = (Float32(newWidth) - width) ÷ 2.0f0
            dy = (Float32(newHeight) - height) ÷ 2.0f0
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendfloat(AllBinary.append(AllBinary.appendfloat(AllBinary.append(newStringMaker(), "Translate dx: "), dx), " dy: "), dy)), this, this.CREATE_BUFFERED_IMAGE)
        end
        local newBufferedImage = newImage(AllBinary.getDisplay(staticGet_shell(BareMain)), newWidth, newHeight)
        local gc = newGC(newBufferedImage)
        local affineTransform = newTransform(AllBinary.getDevice(gc))
        AllBinary.scale(affineTransform, ratioX, ratioY)
        AllBinary.translate(affineTransform, dx, dy)
        AllBinary.setTransform(gc, affineTransform)
        AllBinary.setAntialias(gc, staticGet_ON(SWT))
        AllBinary.setInterpolation(gc, staticGet_HIGH(SWT))
        AllBinary.drawImage(gc, bufferedImage, Int32(0), Int32(0), AllBinary.getBounds(bufferedImage).width, AllBinary.getBounds(bufferedImage).height, Int32(0), Int32(0), newWidth, newHeight)
        AllBinary.dispose(gc)
        return newBufferedImage
end


function drawTransformedImage(this::ImageUtil, image, parent, dx, dy, width, height)
        local imageCanvas = newCanvas(parent, staticGet_NONE(SWT))
        AllBinary.addPaintListener(imageCanvas, newPaintListener() #= Java anonymous class body: implement it as a named type
            

function paintControl(this::ImageUtil, event)
                local gc = event.gc
                local affineTransform = newTransform(AllBinary.getDevice(gc))
                AllBinary.translate(affineTransform, dx, dy)
                AllBinary.setAntialias(gc, staticGet_ON(SWT))
                AllBinary.setInterpolation(gc, staticGet_HIGH(SWT))
                AllBinary.drawImage(gc, image, Int32(0), Int32(0), AllBinary.getBounds(image).width, AllBinary.getBounds(image).height, Int32(0), Int32(0), width, height)
        nothing
end =#)
        return imageCanvas
end


function toString(this::ImageUtil, bufferedImage)
        local commonLabels = AllBinary.getInstance(CommonLabels)
        local stringBuffer = newStringMaker()
        local imageData = AllBinary.getImageData(bufferedImage)
        AllBinary.append(stringBuffer, " org.eclipse.swt.graphics.Image: ")
        AllBinary.append(stringBuffer, commonLabels.WIDTH_LABEL)
        AllBinary.appendint(stringBuffer, ((imageData.width) % Int32))
        AllBinary.append(stringBuffer, commonLabels.HEIGHT_LABEL)
        AllBinary.appendint(stringBuffer, ((imageData.height) % Int32))
        AllBinary.append(stringBuffer, " Type: ")
        AllBinary.appendint(stringBuffer, ((imageData.type_) % Int32))
        return AllBinary.toString(stringBuffer)
end

