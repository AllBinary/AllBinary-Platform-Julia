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
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.game.combat.weapon.WeaponProperties
# java-import org.allbinary.game.layer.weapon.WeaponLayer
# java-import org.allbinary.game.layer.weapon.WeaponLayerCircularPool
# java-import org.allbinary.game.score.NoScoreable
# java-import org.allbinary.game.score.ScoreableInterface
# java-import org.allbinary.graphics.RelativeRelationship
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager

# extends BasicWeaponPart: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicProjectileWeaponPart <: JObject
    weaponLayerCircularStaticPool::Any
    BasicProjectileWeaponPart() = new(nothing)
end


function initFieldsBasicProjectileWeaponPart(this::BasicProjectileWeaponPart)
    
    nothing
end


function createBasicProjectileWeaponPart(::Type{BasicProjectileWeaponPart}, animationInterface::jOverloadType(:Animation), weaponLayerCircularStaticPool::jOverloadType(:WeaponLayerCircularPool))
        return AllBinary.newBasicProjectileWeaponPart(animationInterface, staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer), weaponLayerCircularStaticPool, staticGet_NULL_WEAPON_PROPERTIES(WeaponProperties), AllBinary.getInstance(NoScoreable), staticGet_NULL_RELATIVE_RELATIONSHIP(RelativeRelationship))
end


function initBasicProjectileWeaponPart(this::BasicProjectileWeaponPart, animationInterface::jOverloadType(:Animation), sourceLayerInterface::jOverloadType(:AllBinaryLayer), weaponLayerCircularStaticPool::jOverloadType(:WeaponLayerCircularPool), weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface), relativeRelationship::jOverloadType(:RelativeRelationship))
        jInitBase(:BasicWeaponPart, this, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        initFieldsBasicProjectileWeaponPart(this)
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool
        nothing
end

function newBasicProjectileWeaponPart(animationInterface::jOverloadType(:Animation), sourceLayerInterface::jOverloadType(:AllBinaryLayer), weaponLayerCircularStaticPool::jOverloadType(:WeaponLayerCircularPool), weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface), relativeRelationship::jOverloadType(:RelativeRelationship))
    initializeJavaClass(BasicProjectileWeaponPart)
    this = BasicProjectileWeaponPart()
    initBasicProjectileWeaponPart(this, animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, weaponProperties, scoreableInterface, relativeRelationship)
    this
end


function processScore(this::BasicProjectileWeaponPart, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), angle, otherAngle, weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface))
        local weaponLayer = AllBinary.getInstanceWeaponLayer(this.weaponLayerCircularStaticPool, AllBinary.getOwnerLayerInterface(this), AllBinary.getX(this.relativeRelationship), AllBinary.getY(this.relativeRelationship), AllBinary.getZ(this.relativeRelationship), jNarrow(Int32, angle), jNarrow(Int32, otherAngle), weaponProperties, scoreableInterface)
        AllBinary.append(allbinaryLayerManager, weaponLayer)
        nothing
end

