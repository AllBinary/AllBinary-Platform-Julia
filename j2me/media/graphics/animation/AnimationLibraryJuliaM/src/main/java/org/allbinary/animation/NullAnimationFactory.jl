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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.media.ScaleProperties
# java-interfaces NullAnimationFactory AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface

mutable struct NullAnimationFactory <: JObject
    NULL_ANIMATION::Any
    EMPTY_ARRAY::Any
    NullAnimationFactory() = new(nothing, nothing)
end

const NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYValue = Ref{Any}(nothing)
const NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYSet = Ref(false)
function staticGet_NULL_NOT_FOR_USE_ANIMATION_FACTORY(::Type{NullAnimationFactory})
    if !NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYSet[]
        NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYSet[] = true
        NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYValue[] = AllBinary.newNullAnimationFactory()
    end
    NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYValue[]
end
function staticSet_NULL_NOT_FOR_USE_ANIMATION_FACTORY(::Type{NullAnimationFactory}, value)
    NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYSet[] = true
    NullAnimationFactory_NULL_NOT_FOR_USE_ANIMATION_FACTORYValue[] = value
end
const NullAnimationFactory_NULL_ANIMATION_FACTORYValue = Ref{Any}(nothing)
const NullAnimationFactory_NULL_ANIMATION_FACTORYSet = Ref(false)
function staticGet_NULL_ANIMATION_FACTORY(::Type{NullAnimationFactory})
    if !NullAnimationFactory_NULL_ANIMATION_FACTORYSet[]
        NullAnimationFactory_NULL_ANIMATION_FACTORYSet[] = true
        NullAnimationFactory_NULL_ANIMATION_FACTORYValue[] = AllBinary.newNullAnimationFactory()
    end
    NullAnimationFactory_NULL_ANIMATION_FACTORYValue[]
end
function staticSet_NULL_ANIMATION_FACTORY(::Type{NullAnimationFactory}, value)
    NullAnimationFactory_NULL_ANIMATION_FACTORYSet[] = true
    NullAnimationFactory_NULL_ANIMATION_FACTORYValue[] = value
end

function initFieldsNullAnimationFactory(this::NullAnimationFactory)
    this.NULL_ANIMATION = (let jObject = JAnonymous_org_allbinary_animation_NullAnimationFactory_1()
    jObject.jmethod1 = function (jAnonThis, graphics::jOverloadType(:Graphics), x, y)
            nothing
        nothing
    end
    jAnonymousInit(jObject, :Animation)
    jObject
end)
    this.EMPTY_ARRAY = jNewArray(Any, (0 % Int32), nothing)
    nothing
end


function initNullAnimationFactory(this::NullAnimationFactory)
        initFieldsNullAnimationFactory(this)
        nothing
        nothing
end

function newNullAnimationFactory()
    initializeJavaClass(NullAnimationFactory)
    this = NullAnimationFactory()
    initNullAnimationFactory(this)
    this
end


function getFactoryInstance(::Type{NullAnimationFactory})
        return staticGet_NULL_ANIMATION_FACTORY(NullAnimationFactory)
end


function getInstance(this::NullAnimationFactory, instanceId)
        return this.NULL_ANIMATION
end


function getInstanceAnimation(this::NullAnimationFactory, animationInterface::jOverloadType(:Animation))
        return this.NULL_ANIMATION
end


function setInitialScale(this::NullAnimationFactory, scaleProperties::jOverloadType(:ScaleProperties))
        nothing
        nothing
end

# extends Animation: Java anonymous class
mutable struct JAnonymous_org_allbinary_animation_NullAnimationFactory_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_animation_NullAnimationFactory_1() = new()
end
function paintXY(this::JAnonymous_org_allbinary_animation_NullAnimationFactory_1, graphics::jOverloadType(:Graphics), x, y)
    this.jmethod1(this, graphics, x, y)
end

