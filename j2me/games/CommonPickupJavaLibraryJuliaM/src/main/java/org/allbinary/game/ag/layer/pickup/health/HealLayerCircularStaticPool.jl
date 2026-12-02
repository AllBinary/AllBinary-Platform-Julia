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
# java-import org.allbinary.game.health.HealthInterface
# java-import org.allbinary.game.health.HealthInterfaceCompositeInterface
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerCircularPool
# java-import org.allbinary.layer.AllBinaryLayerFactoryInterface

# extends AllBinaryLayerCircularPool: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HealLayerCircularStaticPool <: JObject
    HealLayerCircularStaticPool() = new()
end


function initFieldsHealLayerCircularStaticPool(this::HealLayerCircularStaticPool)
    nothing
end


function initHealLayerCircularStaticPool(this::HealLayerCircularStaticPool, allbinaryLayerFactoryInterface::jOverloadType(:AllBinaryLayerFactoryInterface), total)
        jInitBase(:AllBinaryLayerCircularPool, this)
        initFieldsHealLayerCircularStaticPool(this)
        jSuperInvoke(AllBinary.initAllBinaryLayerCircularPool, AllBinaryLayerCircularPool, this, allbinaryLayerFactoryInterface, total)
        nothing
end

function newHealLayerCircularStaticPool(allbinaryLayerFactoryInterface::jOverloadType(:AllBinaryLayerFactoryInterface), total)
    initializeJavaClass(HealLayerCircularStaticPool)
    this = HealLayerCircularStaticPool()
    initHealLayerCircularStaticPool(this, allbinaryLayerFactoryInterface, total)
    this
end


function visit(this::HealLayerCircularStaticPool, sourceLayerInterface::jOverloadType(:AllBinaryLayer))
        local healLayer = (AllBinary.getNextInstance(this))
        local healthInterfaceCompositeInterface = (sourceLayerInterface)
        local healthInterface = AllBinary.getHealthInterface(healthInterfaceCompositeInterface)
        AllBinary.visit(healLayer, healthInterface)
        nothing
end

