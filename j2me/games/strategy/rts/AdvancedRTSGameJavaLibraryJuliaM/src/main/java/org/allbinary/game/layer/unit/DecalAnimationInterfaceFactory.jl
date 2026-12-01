#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

mutable struct DecalAnimationInterfaceFactory <: JObject
    DecalAnimationInterfaceFactory() = new()
end

const DecalAnimationInterfaceFactory_instanceValue = Ref{Any}(nothing)
const DecalAnimationInterfaceFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{DecalAnimationInterfaceFactory})
    if !DecalAnimationInterfaceFactory_instanceSet[]
        DecalAnimationInterfaceFactory_instanceSet[] = true
        DecalAnimationInterfaceFactory_instanceValue[] = newDecalAnimationInterfaceFactory()
    end
    DecalAnimationInterfaceFactory_instanceValue[]
end
function staticSet_instance(::Type{DecalAnimationInterfaceFactory}, value)
    DecalAnimationInterfaceFactory_instanceSet[] = true
    DecalAnimationInterfaceFactory_instanceValue[] = value
end

function initFieldsDecalAnimationInterfaceFactory(this::DecalAnimationInterfaceFactory)
    nothing
end

function initDecalAnimationInterfaceFactory(this::DecalAnimationInterfaceFactory)
    initFieldsDecalAnimationInterfaceFactory(this)
end

function newDecalAnimationInterfaceFactory()
    this = DecalAnimationInterfaceFactory()
    initDecalAnimationInterfaceFactory(this)
    this
end


function getInstance(::Type{DecalAnimationInterfaceFactory})
        return staticGet_instance(DecalAnimationInterfaceFactory)
end


function getAnimationFactory(this::DecalAnimationInterfaceFactory, basicGameResources, basicColor)
        local animationInterfaceFactoryInterface = nothing
        if basicColor === AllBinary.getInstance(BasicColorFactory).RED
            animationInterfaceFactoryInterface = AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), basicGameResources.RESOURCE)
        else
            animationInterfaceFactoryInterface = AllBinary.getFactoryInstance(NullRotationAnimationFactory)
        end
        return animationInterfaceFactoryInterface
end

