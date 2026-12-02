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
# package org.allbinary.animation.image
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.NullImage
# java-import org.allbinary.DisposalUtil
# java-import org.allbinary.animation.AnimationBehavior
# java-import org.allbinary.animation.RotationAnimation
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.logic.math.PrimitiveIntUtil
# java-import org.allbinary.math.AngleInfo
# java-import org.allbinary.media.image.ImageModifierUtil
# java-import org.allbinary.util.CircularIndexUtil

# extends RotationAnimation: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ImageArrayBaseRotationAnimation <: JObject
    imageModifierUtil::Any
    originalImageArray::Any
    imageArray::Any
    currentImage::Any
    totalFrames::Int32
    anchor::Int32
    ImageArrayBaseRotationAnimation() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0))
end


function initFieldsImageArrayBaseRotationAnimation(this::ImageArrayBaseRotationAnimation)
    this.imageModifierUtil = AllBinary.getInstanceOrCreate(ImageModifierUtil)
    
    this.imageArray = staticGet_NULL_IMAGE_ARRAY(NullImage)
    
    
    this.anchor = staticGet_TOP_LEFT(Anchor)
    nothing
end


function initImageArrayBaseRotationAnimation(this::ImageArrayBaseRotationAnimation, originalImageArray, angleInfo::jOverloadType(:AngleInfo), animationBehavior::jOverloadType(:AnimationBehavior))
        jInitBase(:RotationAnimation, this, angleInfo, AllBinary.createInstance(CircularIndexUtil, jDivide((360 % Int32), AllBinary.getAngleIncrement(AllBinary.getAngleIncrementInfo(angleInfo)))), animationBehavior)
        initFieldsImageArrayBaseRotationAnimation(this)
        this.originalImageArray = originalImageArray
        AllBinary.setImageArray(this, AllBinary.getImageArray(this.imageModifierUtil, originalImageArray))
        this.currentImage = this.imageArray[AllBinary.getIndex(this.circularIndexUtil) + 1]
        nothing
end

function newImageArrayBaseRotationAnimation(originalImageArray, angleInfo::jOverloadType(:AngleInfo), animationBehavior::jOverloadType(:AnimationBehavior))
    initializeJavaClass(ImageArrayBaseRotationAnimation)
    this = ImageArrayBaseRotationAnimation()
    initImageArrayBaseRotationAnimation(this, originalImageArray, angleInfo, animationBehavior)
    this
end


function getAnimationSize(this::ImageArrayBaseRotationAnimation)
        return AllBinary.getSize(this)
end


function setAlpha(this::ImageArrayBaseRotationAnimation, alpha)
        if this.alphaP != alpha
            jSuperInvoke(AllBinary.setAlpha, RotationAnimation, this, alpha)
            AllBinary.reset(this.imageModifierUtil)
            local index::Int32 = AllBinary.getIndex(this.circularIndexUtil)
            AllBinary.setAlpha(this.imageModifierUtil, this.originalImageArray[index + 1], this.imageArray[index + 1], index, this.alphaP)
        end
        nothing
end


function nextRotation(this::ImageArrayBaseRotationAnimation)
        jSuperInvoke(AllBinary.nextRotation, RotationAnimation, this)
        local index::Int32 = AllBinary.getIndex(this.circularIndexUtil)
        AllBinary.setAlpha(this.imageModifierUtil, this.originalImageArray[index + 1], this.imageArray[index + 1], index, this.alphaP)
        this.currentImage = this.imageArray[index + 1]
        nothing
end


function previousRotation(this::ImageArrayBaseRotationAnimation)
        jSuperInvoke(AllBinary.previousRotation, RotationAnimation, this)
        local index::Int32 = AllBinary.getIndex(this.circularIndexUtil)
        AllBinary.setAlpha(this.imageModifierUtil, this.originalImageArray[index + 1], this.imageArray[index + 1], index, this.alphaP)
        this.currentImage = this.imageArray[index + 1]
        nothing
end


function setFrame(this::ImageArrayBaseRotationAnimation, index2)
        jSuperInvoke(AllBinary.setFrame, RotationAnimation, this, index2)
        local index::Int32 = AllBinary.getIndex(this.circularIndexUtil)
        AllBinary.setAlpha(this.imageModifierUtil, this.originalImageArray[index + 1], this.imageArray[index + 1], index, this.alphaP)
        this.currentImage = this.imageArray[index + 1]
        nothing
end


function setSequence(this::ImageArrayBaseRotationAnimation, sequence)
        nothing
        nothing
end


function getSequence(this::ImageArrayBaseRotationAnimation)
        return AllBinary.getArrayInstance(PrimitiveIntUtil)
end


function setImageArray(this::ImageArrayBaseRotationAnimation, imageArray)
        this.imageArray = imageArray
        this.totalFrames = jArrayLength(imageArray)
        this.circularIndexUtil = AllBinary.createInstance(CircularIndexUtil, this.totalFrames)
        nothing
end


function paintXY(this::ImageArrayBaseRotationAnimation, graphics::jOverloadType(:Graphics), x, y)
        AllBinary.drawImage(graphics, this.currentImage, x, y, this.anchor)
        nothing
end


function close(this::ImageArrayBaseRotationAnimation)
        local disposalUtil = AllBinary.getInstance(DisposalUtil)
        local size2::Int32 = jArrayLength(this.imageArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size2
            try
            AllBinary.disposeImage(disposalUtil, this.imageArray[index + 1])
            finally
                index += Int32(1)
            end
            end
        end
        local size::Int32 = jArrayLength(this.originalImageArray)
        let
            index = (0 % Int32)
            while index < size
            try
            AllBinary.disposeImage(disposalUtil, this.originalImageArray[index + 1])
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.disposeImage(disposalUtil, this.currentImage)
        nothing
end


function finalize(this::ImageArrayBaseRotationAnimation)
        local disposalUtil = AllBinary.getInstance(DisposalUtil)
        local size2::Int32 = jArrayLength(this.imageArray)
        let
            local index::Int32 = (0 % Int32)
            while index < size2
            try
            AllBinary.disposeImage(disposalUtil, this.imageArray[index + 1])
            finally
                index += Int32(1)
            end
            end
        end
        local size::Int32 = jArrayLength(this.originalImageArray)
        let
            index = (0 % Int32)
            while index < size
            try
            AllBinary.disposeImage(disposalUtil, this.originalImageArray[index + 1])
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.disposeImage(disposalUtil, this.currentImage)
        nothing
end

