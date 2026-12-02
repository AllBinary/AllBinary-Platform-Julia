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
# package org.allbinary.game.ag.layer.pickup.life
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory
# java-import org.allbinary.game.layer.pickup.IconLayerFactory
# java-import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactory
# java-import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
# java-import org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory
# java-import org.allbinary.game.layer.pickup.PickupProcessorInterface
# java-import org.allbinary.layer.AllBinaryLayer
# java-interfaces LifePickedUpLayerInterfaceFactory PickupProcessorInterface

# extends PickedUpLayerInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LifePickedUpLayerInterfaceFactory <: JObject
    pool::Any
    LifePickedUpLayerInterfaceFactory() = new(nothing)
end

const LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue = Ref{Any}(nothing)
const LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet = Ref(false)
function staticGet_pickedUpLayerInterfaceFactoryInterface(::Type{LifePickedUpLayerInterfaceFactory})
    if !LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet[]
        LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet[] = true
        LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue[] = staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY(CountedPickedUpLayerInterfaceFactory)
    end
    LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue[]
end
function staticSet_pickedUpLayerInterfaceFactoryInterface(::Type{LifePickedUpLayerInterfaceFactory}, value)
    LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet[] = true
    LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue[] = value
end

function initFieldsLifePickedUpLayerInterfaceFactory(this::LifePickedUpLayerInterfaceFactory)
    this.pool = AllBinary.newLifeLayerCircularStaticPool(AllBinary.newLifeLayerFactory(), (1 % Int32))
    nothing
end


function init(::Type{LifePickedUpLayerInterfaceFactory})
        staticSet_pickedUpLayerInterfaceFactoryInterface(LifePickedUpLayerInterfaceFactory, AllBinary.newLifePickedUpLayerInterfaceFactory())
        nothing
end


function initLifePickedUpLayerInterfaceFactory(this::LifePickedUpLayerInterfaceFactory)
        jInitBase(:PickedUpLayerInterfaceFactory, this, AllBinary.getInstance(PickedUpLayerTypeFactory).LIFE, AllBinary.getInstance(IconLayerFactory, AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.getInstance(LifeResources).RESOURCE), (0 % Int32)), (10 % Int32), (10 % Int32)), AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.getInstance(LifeResources).RESOURCE), (0 % Int32)))
        initFieldsLifePickedUpLayerInterfaceFactory(this)
        nothing
end

function newLifePickedUpLayerInterfaceFactory()
    initializeJavaClass(LifePickedUpLayerInterfaceFactory)
    this = LifePickedUpLayerInterfaceFactory()
    initLifePickedUpLayerInterfaceFactory(this)
    this
end


function getTotal(this::LifePickedUpLayerInterfaceFactory)
        return (1 % Int32)
end


function getInstance(::Type{LifePickedUpLayerInterfaceFactory})
        return staticGet_pickedUpLayerInterfaceFactoryInterface(LifePickedUpLayerInterfaceFactory)
end


function process(this::LifePickedUpLayerInterfaceFactory, sourceLayerInterface::jOverloadType(:AllBinaryLayer))
        AllBinary.visit(this.pool, sourceLayerInterface)
        nothing
end

