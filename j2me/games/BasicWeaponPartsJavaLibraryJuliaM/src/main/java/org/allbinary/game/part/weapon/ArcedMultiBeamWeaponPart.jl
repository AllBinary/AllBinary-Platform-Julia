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
# java-import org.allbinary.game.score.ScoreableInterface
# java-import org.allbinary.graphics.RelativeRelationship
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.math.AngleFactory

# extends BasicWeaponPart: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ArcedMultiBeamWeaponPart <: JObject
    weaponLayerCircularStaticPool::Any
    total::Int32
    TOTAL_ANGLE::Int32
    ArcedMultiBeamWeaponPart() = new(nothing, Int32(0), Int32(0))
end


function initFieldsArcedMultiBeamWeaponPart(this::ArcedMultiBeamWeaponPart)
    
    
    this.TOTAL_ANGLE = jNarrow(Int32, AllBinary.getInstance(AngleFactory).TOTAL_ANGLE)
    nothing
end


function initArcedMultiBeamWeaponPart(this::ArcedMultiBeamWeaponPart, animationInterface::jOverloadType(:Animation), sourceLayerInterface::jOverloadType(:AllBinaryLayer), weaponLayerCircularStaticPool::jOverloadType(:WeaponLayerCircularPool), total, weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface), relativeRelationship::jOverloadType(:RelativeRelationship))
        jInitBase(:BasicWeaponPart, this, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        initFieldsArcedMultiBeamWeaponPart(this)
        this.total = total
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool
        nothing
end

function newArcedMultiBeamWeaponPart(animationInterface::jOverloadType(:Animation), sourceLayerInterface::jOverloadType(:AllBinaryLayer), weaponLayerCircularStaticPool::jOverloadType(:WeaponLayerCircularPool), total, weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface), relativeRelationship::jOverloadType(:RelativeRelationship))
    initializeJavaClass(ArcedMultiBeamWeaponPart)
    this = ArcedMultiBeamWeaponPart()
    initArcedMultiBeamWeaponPart(this, animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, total, weaponProperties, scoreableInterface, relativeRelationship)
    this
end


function processScore(this::ArcedMultiBeamWeaponPart, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), angle, otherAngle, weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface))
        local increment::Int16 = jNarrow(Int16, (jDivide((this.total - (1 % Int32)), this.TOTAL_ANGLE)))
        local minAngle::Int16 = jNarrow(Int16, (jNarrow(Int32, angle) - ((jNarrow(Int32, increment) * this.total) >> (1 % Int32))))
        local next::Int32 = (0 % Int32)
        local weaponLayer = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < this.total
            try
            weaponLayer = AllBinary.getInstanceWeaponLayer(this.weaponLayerCircularStaticPool, AllBinary.getOwnerLayerInterface(this), AllBinary.getX(this.relativeRelationship), AllBinary.getY(this.relativeRelationship), (0 % Int32), (minAngle + increment), jNarrow(Int32, otherAngle), weaponProperties, scoreableInterface)
            AllBinary.append(allbinaryLayerManager, weaponLayer)
            next += jNarrow(Int32, increment)
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

