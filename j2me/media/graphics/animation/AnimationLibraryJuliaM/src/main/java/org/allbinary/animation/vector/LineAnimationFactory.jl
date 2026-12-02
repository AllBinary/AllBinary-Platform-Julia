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
# package org.allbinary.animation.vector
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.AnimationInterfaceFactoryInterface
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.media.ScaleProperties
# java-interfaces LineAnimationFactory AnimationInterfaceFactoryInterface

mutable struct LineAnimationFactory <: JObject
    basicColor::Any
    LineAnimationFactory() = new(nothing)
end


function initFieldsLineAnimationFactory(this::LineAnimationFactory)
    
    nothing
end


function initLineAnimationFactory(this::LineAnimationFactory, basicColor::jOverloadType(:BasicColor))
        initFieldsLineAnimationFactory(this)
        this.basicColor = basicColor
        nothing
end

function newLineAnimationFactory(basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(LineAnimationFactory)
    this = LineAnimationFactory()
    initLineAnimationFactory(this, basicColor)
    this
end


function getInstance(this::LineAnimationFactory, instanceId)
        return AllBinary.newLineAnimation(this.basicColor)
end


function setInitialScale(this::LineAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end

