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
# package org.allbinary.game.ag.layer.pickup.health
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory
# java-import org.allbinary.game.layer.pickup.IconLayerFactory
# java-import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactory
# java-import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
# java-import org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory
# java-import org.allbinary.game.layer.pickup.PickupProcessorInterface
# java-import org.allbinary.layer.AllBinaryLayer
# java-interfaces HealPickedUpLayerInterfaceFactory PickupProcessorInterface

# extends PickedUpLayerInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HealPickedUpLayerInterfaceFactory <: JObject
    pool::Any
    HealPickedUpLayerInterfaceFactory() = new(nothing)
end

const HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue = Ref{Any}(nothing)
const HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet = Ref(false)
function staticGet_pickedUpLayerInterfaceFactoryInterface(::Type{HealPickedUpLayerInterfaceFactory})
    if !HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet[]
        HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet[] = true
        HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue[] = staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY(CountedPickedUpLayerInterfaceFactory)
    end
    HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue[]
end
function staticSet_pickedUpLayerInterfaceFactoryInterface(::Type{HealPickedUpLayerInterfaceFactory}, value)
    HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet[] = true
    HealPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue[] = value
end

function initFieldsHealPickedUpLayerInterfaceFactory(this::HealPickedUpLayerInterfaceFactory)
    this.pool = AllBinary.newHealLayerCircularStaticPool(AllBinary.newHealLayerFactory(), (1 % Int32))
    nothing
end


function init(::Type{HealPickedUpLayerInterfaceFactory})
        staticSet_pickedUpLayerInterfaceFactoryInterface(HealPickedUpLayerInterfaceFactory, AllBinary.newHealPickedUpLayerInterfaceFactory())
        nothing
end


function initHealPickedUpLayerInterfaceFactory(this::HealPickedUpLayerInterfaceFactory)
        jInitBase(:PickedUpLayerInterfaceFactory, this, AllBinary.getInstance(PickedUpLayerTypeFactory).HEAL, AllBinary.getInstance(IconLayerFactory, AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.getInstance(HealthResources).RESOURCE), (0 % Int32)), (10 % Int32), (10 % Int32)), AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.getInstance(HealthResources).RESOURCE), (0 % Int32)))
        initFieldsHealPickedUpLayerInterfaceFactory(this)
        nothing
end

function newHealPickedUpLayerInterfaceFactory()
    initializeJavaClass(HealPickedUpLayerInterfaceFactory)
    this = HealPickedUpLayerInterfaceFactory()
    initHealPickedUpLayerInterfaceFactory(this)
    this
end


function getTotal(this::HealPickedUpLayerInterfaceFactory)
        return (1 % Int32)
end


function getInstance(::Type{HealPickedUpLayerInterfaceFactory})
        return staticGet_pickedUpLayerInterfaceFactoryInterface(HealPickedUpLayerInterfaceFactory)
end


function process(this::HealPickedUpLayerInterfaceFactory, sourceLayerInterface::jOverloadType(:AllBinaryLayer))
        AllBinary.visit(this.pool, sourceLayerInterface)
        nothing
end

