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
# package org.allbinary.image
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.animation.Animation

mutable struct AnimationFrameToImageUtil <: JObject
    AnimationFrameToImageUtil() = new()
end

const AnimationFrameToImageUtil_instanceValue = Ref{Any}(nothing)
const AnimationFrameToImageUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{AnimationFrameToImageUtil})
    if !AnimationFrameToImageUtil_instanceSet[]
        AnimationFrameToImageUtil_instanceSet[] = true
        AnimationFrameToImageUtil_instanceValue[] = AllBinary.newAnimationFrameToImageUtil()
    end
    AnimationFrameToImageUtil_instanceValue[]
end
function staticSet_instance(::Type{AnimationFrameToImageUtil}, value)
    AnimationFrameToImageUtil_instanceSet[] = true
    AnimationFrameToImageUtil_instanceValue[] = value
end

function initFieldsAnimationFrameToImageUtil(this::AnimationFrameToImageUtil)
    nothing
end

function initAnimationFrameToImageUtil(this::AnimationFrameToImageUtil)
    initFieldsAnimationFrameToImageUtil(this)
end

function newAnimationFrameToImageUtil()
    this = AnimationFrameToImageUtil()
    initAnimationFrameToImageUtil(this)
    this
end


function getInstance(::Type{AnimationFrameToImageUtil})
        return staticGet_instance(AnimationFrameToImageUtil)
end


function getInstanceTranslate(this::AnimationFrameToImageUtil, width, height, animationInterface::jOverloadType(:Animation))
        local image = AllBinary.get(AllBinary.getInstance(GameFeatureImageCacheFactory), getName(getClass(staticGet_instance(AnimationFrameToImageUtil))), ((width * (3 % Int32)) >> (1 % Int32)), ((height * (3 % Int32)) >> (1 % Int32)))
        local graphics = AllBinary.getGraphics(image)
        local tranlateX::Int32 = (width >> (2 % Int32))
        local tranlateY::Int32 = (height >> (2 % Int32))
        AllBinary.translate(graphics, tranlateX, tranlateY)
        AllBinary.paintXY(animationInterface, graphics, (0 % Int32), (0 % Int32))
        AllBinary.translate(graphics, -tranlateX, -tranlateY)
        return image
end


function getInstanceWH(this::AnimationFrameToImageUtil, width, height, animationInterface::jOverloadType(:Animation))
        local image = AllBinary.get(AllBinary.getInstance(GameFeatureImageCacheFactory), getName(getClass(staticGet_instance(AnimationFrameToImageUtil))), width, height)
        local graphics = AllBinary.getGraphics(image)
        AllBinary.paintXY(animationInterface, graphics, (0 % Int32), (0 % Int32))
        return image
end

