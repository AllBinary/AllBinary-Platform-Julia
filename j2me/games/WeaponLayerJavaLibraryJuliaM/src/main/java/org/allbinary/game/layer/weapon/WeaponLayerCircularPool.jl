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
# package org.allbinary.game.layer.weapon
# java-import org.allbinary.game.combat.weapon.WeaponProperties
# java-import org.allbinary.game.score.ScoreableInterface
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerCircularPool

# extends AllBinaryLayerCircularPool: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WeaponLayerCircularPool <: JObject
    WeaponLayerCircularPool() = new()
end


function initFieldsWeaponLayerCircularPool(this::WeaponLayerCircularPool)
    nothing
end


function initWeaponLayerCircularPool(this::WeaponLayerCircularPool)
        jInitBase(:AllBinaryLayerCircularPool, this)
        initFieldsWeaponLayerCircularPool(this)
        nothing
        nothing
end

function newWeaponLayerCircularPool()
    initializeJavaClass(WeaponLayerCircularPool)
    this = WeaponLayerCircularPool()
    initWeaponLayerCircularPool(this)
    this
end


function getInstanceWeaponLayer(this::WeaponLayerCircularPool, sourceLayerInterface::jOverloadType(:AllBinaryLayer), x, y, z, angle, otherAngle, weaponProperties::jOverloadType(:WeaponProperties), scoreable::jOverloadType(:ScoreableInterface))
        local weaponLayer = (jSuperInvoke(AllBinary.getNextInstance, AllBinaryLayerCircularPool, this))
        AllBinary.initXYZ(weaponLayer, x, y, z)
        AllBinary.init(weaponLayer, sourceLayerInterface, angle, otherAngle, weaponProperties, scoreable)
        return weaponLayer
end

