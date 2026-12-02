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
# package org.allbinary.game.ag.layer.weapon.mine
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.combat.weapon.WeaponProperties
# java-import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory
# java-import org.allbinary.game.layer.pickup.IconLayerFactory
# java-import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
# java-import org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory
# java-import org.allbinary.game.layer.weapon.WeaponLayerCircularPool
# java-import org.allbinary.game.score.ScoreableInterface
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.util.ABHashtable

# extends CountedPickedUpLayerInterfaceFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MineCountedPickedUpLayerInterfaceFactory <: JObject
    weaponLayerCircularStaticPool::Any
    weaponProperties::Any
    smallIntegerSingletonFactory::Any
    MineCountedPickedUpLayerInterfaceFactory() = new(nothing, nothing, nothing)
end

const MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue = Ref{Any}(nothing)
const MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet = Ref(false)
function staticGet_pickedUpLayerInterfaceFactoryInterface(::Type{MineCountedPickedUpLayerInterfaceFactory})
    if !MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet[]
        MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet[] = true
        MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue[] = staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY(CountedPickedUpLayerInterfaceFactory)
    end
    MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue[]
end
function staticSet_pickedUpLayerInterfaceFactoryInterface(::Type{MineCountedPickedUpLayerInterfaceFactory}, value)
    MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceSet[] = true
    MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterfaceValue[] = value
end

function initFieldsMineCountedPickedUpLayerInterfaceFactory(this::MineCountedPickedUpLayerInterfaceFactory)
    this.weaponLayerCircularStaticPool = AllBinary.getInstance(MineLayerCircularStaticPool)
    this.weaponProperties = AllBinary.newWeaponProperties(-(1 % Int64), -(1 % Int64), (0 % Int32), (8000 % Int32), jNarrow(Int16, (10 % Int32)))
    this.smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
    nothing
end


function init(::Type{MineCountedPickedUpLayerInterfaceFactory})
        staticSet_pickedUpLayerInterfaceFactoryInterface(MineCountedPickedUpLayerInterfaceFactory, AllBinary.newMineCountedPickedUpLayerInterfaceFactory())
        nothing
end


function initMineCountedPickedUpLayerInterfaceFactory(this::MineCountedPickedUpLayerInterfaceFactory)
        jInitBase(:CountedPickedUpLayerInterfaceFactory, this, AllBinary.getInstance(PickedUpLayerTypeFactory).MINE, AllBinary.getInstance(IconLayerFactory, AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.getInstance(MineWeaponResources).DROP_ICON_RESOURCE), (0 % Int32)), (10 % Int32), (10 % Int32)), AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.getInstance(MineWeaponResources).DROP_RESOURCE), (0 % Int32)))
        initFieldsMineCountedPickedUpLayerInterfaceFactory(this)
        nothing
end

function newMineCountedPickedUpLayerInterfaceFactory()
    initializeJavaClass(MineCountedPickedUpLayerInterfaceFactory)
    this = MineCountedPickedUpLayerInterfaceFactory()
    initMineCountedPickedUpLayerInterfaceFactory(this)
    this
end


function getInstance(::Type{MineCountedPickedUpLayerInterfaceFactory})
        return staticGet_pickedUpLayerInterfaceFactoryInterface(MineCountedPickedUpLayerInterfaceFactory)
end


function getTotal(this::MineCountedPickedUpLayerInterfaceFactory)
        return (3 % Int32)
end


function getNextInstance(this::MineCountedPickedUpLayerInterfaceFactory, hashtable::jOverloadType(:ABHashtable), x, y, z)
        local sourceLayerInterface = (AllBinary.get(hashtable, (AllBinary.getAt(this.smallIntegerSingletonFactory, (0 % Int32)))))
        local angle = (AllBinary.get(hashtable, (AllBinary.getAt(this.smallIntegerSingletonFactory, (1 % Int32)))))
        local scoreableInterface = (sourceLayerInterface)
        return AllBinary.getInstanceWeaponLayer(this.weaponLayerCircularStaticPool, sourceLayerInterface, x, y, z, jNarrow(Int32, AllBinary.intValue(angle)), (0 % Int32), this.weaponProperties, scoreableInterface)
end

