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
# package org.allbinary.game.part.weapon
# java-import org.allbinary.game.combat.weapon.WeaponProperties
# java-import org.allbinary.game.score.ScoreableInterface
# java-import org.allbinary.graphics.RelativeRelationship
# java-import org.allbinary.layer.AllBinaryLayer

mutable struct BasicWeaponPartCircularPool <: JObject
    basicWeaponPart::Any
    BasicWeaponPartCircularPool() = new(nothing)
end

const BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOLValue = Ref{Any}(nothing)
const BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOLSet = Ref(false)
function staticGet_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL(::Type{BasicWeaponPartCircularPool})
    if !BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOLSet[]
        BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOLSet[] = true
        BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOLValue[] = AllBinary.newBasicWeaponPartCircularPool()
    end
    BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOLValue[]
end
function staticSet_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL(::Type{BasicWeaponPartCircularPool}, value)
    BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOLSet[] = true
    BasicWeaponPartCircularPool_NULL_BASIC_WEAPON_PART_CIRCULAR_POOLValue[] = value
end

function initFieldsBasicWeaponPartCircularPool(this::BasicWeaponPartCircularPool)
    this.basicWeaponPart = staticGet_NULL_BASIC_WEAPON_PART(BasicWeaponPart)
    nothing
end

function initBasicWeaponPartCircularPool(this::BasicWeaponPartCircularPool)
    initFieldsBasicWeaponPartCircularPool(this)
end

function newBasicWeaponPartCircularPool()
    this = BasicWeaponPartCircularPool()
    initBasicWeaponPartCircularPool(this)
    this
end


function init(this::BasicWeaponPartCircularPool, basicWeaponPartFactoryInterface::jOverloadType(:BasicWeaponPartFactoryInterface))
        this.basicWeaponPart = AllBinary.getInstance(basicWeaponPartFactoryInterface)
        nothing
end


function getInstance(this::BasicWeaponPartCircularPool, sourceLayerInterface::jOverloadType(:AllBinaryLayer), weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface), relativeRelationship::jOverloadType(:RelativeRelationship))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.init(this.basicWeaponPart, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        return this.basicWeaponPart
        finally
            Base.unlock(jLock)
        end
    end
end

