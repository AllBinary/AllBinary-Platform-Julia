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
# java-import org.allbinary.game.configuration.GameConfigurationCentral
# java-import org.allbinary.math.AngleFactory
# java-import org.allbinary.math.AngleInfo
# java-import org.allbinary.media.ScaleProperties
# java-interfaces RotationAnimationFactory AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface

mutable struct RotationAnimationFactory <: JObject
    totalAngle::Int16
    angleIncrement::Int16
    RotationAnimationFactory() = new(Int16(0), Int16(0))
end


function initFieldsRotationAnimationFactory(this::RotationAnimationFactory)
    
    
    nothing
end


function createFactory(::Type{RotationAnimationFactory})
        local totalAngle::Int16 = AllBinary.getInstance(AngleFactory).TOTAL_ANGLE
        return AllBinary.newRotationAnimationFactory(totalAngle, jNarrow(Int16, (jDivide(totalAngle, AllBinary.getGameControlFidelity(AllBinary.getInstance(GameConfigurationCentral))))))
end


function initRotationAnimationFactory(this::RotationAnimationFactory, totalAngle, angleIncrement)
        initFieldsRotationAnimationFactory(this)
        this.totalAngle = totalAngle
        this.angleIncrement = angleIncrement
        nothing
end

function newRotationAnimationFactory(totalAngle, angleIncrement)
    initializeJavaClass(RotationAnimationFactory)
    this = RotationAnimationFactory()
    initRotationAnimationFactory(this, totalAngle, angleIncrement)
    this
end


function getInstance(this::RotationAnimationFactory, instanceId)
        return AllBinary.createTotalAngle(NullRotationAnimation, AllBinary.getInstance(AngleInfo, this.angleIncrement), this.totalAngle, AllBinary.getInstance(AnimationBehavior))
end


function getInstanceAnimation(this::RotationAnimationFactory, animationInterface::jOverloadType(:Animation))
        return AllBinary.createTotalAngle(NullRotationAnimation, AllBinary.getInstance(AngleInfo, this.angleIncrement), this.totalAngle, AllBinary.getInstance(AnimationBehavior))
end


function setInitialScale(this::RotationAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end

