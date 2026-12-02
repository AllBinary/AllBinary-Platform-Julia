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
# package org.allbinary.animation
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.media.ScaleProperties
# java-interfaces VectorAnimationInterfaceFactory AnimationInterfaceFactoryInterface

mutable struct VectorAnimationInterfaceFactory <: JObject
    currentPoints::Any
    basicColor::Any
    animationBehaviorFactory::Any
    VectorAnimationInterfaceFactory() = new(nothing, nothing, nothing)
end


function initFieldsVectorAnimationInterfaceFactory(this::VectorAnimationInterfaceFactory)
    
    this.basicColor = AllBinary.getInstance(BasicColorFactory).WHITE
    
    nothing
end


function initVectorAnimationInterfaceFactory(this::VectorAnimationInterfaceFactory, currentPoints, basicColor::jOverloadType(:BasicColor), animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
        initFieldsVectorAnimationInterfaceFactory(this)
        this.currentPoints = currentPoints
        AllBinary.setBasicColorP(this, basicColor)
        this.animationBehaviorFactory = animationBehaviorFactory
        nothing
end

function newVectorAnimationInterfaceFactory(currentPoints, basicColor::jOverloadType(:BasicColor), animationBehaviorFactory::jOverloadType(:AnimationBehaviorFactory))
    initializeJavaClass(VectorAnimationInterfaceFactory)
    this = VectorAnimationInterfaceFactory()
    initVectorAnimationInterfaceFactory(this, currentPoints, basicColor, animationBehaviorFactory)
    this
end


function getInstance(this::VectorAnimationInterfaceFactory, instanceId)
        return AllBinary.newVectorAnimation(this.currentPoints, AllBinary.getBasicColorP(this), AllBinary.getOrCreateInstance(this.animationBehaviorFactory))
end


function setBasicColorP(this::VectorAnimationInterfaceFactory, basicColor::jOverloadType(:BasicColor))
        this.basicColor = basicColor
        nothing
end


function getBasicColorP(this::VectorAnimationInterfaceFactory)
        return this.basicColor
end


function setInitialScale(this::VectorAnimationInterfaceFactory, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end

