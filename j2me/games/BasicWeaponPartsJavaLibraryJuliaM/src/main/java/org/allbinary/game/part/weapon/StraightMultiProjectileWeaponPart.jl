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
# java-import org.allbinary.math.NoDecimalTrigTable

# extends BasicWeaponPart: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct StraightMultiProjectileWeaponPart <: JObject
    weaponLayerCircularStaticPool::Any
    total::Int32
    noDecimalTrigTable::Any
    StraightMultiProjectileWeaponPart() = new(nothing, Int32(0), nothing)
end


function initFieldsStraightMultiProjectileWeaponPart(this::StraightMultiProjectileWeaponPart)
    
    
    this.noDecimalTrigTable = AllBinary.getInstance(NoDecimalTrigTable)
    nothing
end


function createStraightMultiProjectileWeaponPart(::Type{StraightMultiProjectileWeaponPart}, animationInterface::jOverloadType(:Animation), weaponLayerCircularStaticPool::jOverloadType(:WeaponLayerCircularPool))
        return AllBinary.newStraightMultiProjectileWeaponPart(animationInterface, staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer), weaponLayerCircularStaticPool, (2 % Int32), staticGet_NULL_WEAPON_PROPERTIES(WeaponProperties), AllBinary.getInstance(NoScoreable), staticGet_NULL_RELATIVE_RELATIONSHIP(RelativeRelationship))
end


function initStraightMultiProjectileWeaponPart(this::StraightMultiProjectileWeaponPart, animationInterface::jOverloadType(:Animation), sourceLayerInterface::jOverloadType(:AllBinaryLayer), weaponLayerCircularStaticPool::jOverloadType(:WeaponLayerCircularPool), total, weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface), relativeRelationship::jOverloadType(:RelativeRelationship))
        jInitBase(:BasicWeaponPart, this, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        initFieldsStraightMultiProjectileWeaponPart(this)
        this.total = total
        this.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool
        nothing
end

function newStraightMultiProjectileWeaponPart(animationInterface::jOverloadType(:Animation), sourceLayerInterface::jOverloadType(:AllBinaryLayer), weaponLayerCircularStaticPool::jOverloadType(:WeaponLayerCircularPool), total, weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface), relativeRelationship::jOverloadType(:RelativeRelationship))
    initializeJavaClass(StraightMultiProjectileWeaponPart)
    this = StraightMultiProjectileWeaponPart()
    initStraightMultiProjectileWeaponPart(this, animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, total, weaponProperties, scoreableInterface, relativeRelationship)
    this
end


function processScore(this::StraightMultiProjectileWeaponPart, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), angle, otherAngle, weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface))
        local sourceLayerInterface = AllBinary.getOwnerLayerInterface(this)
        local reducedWidth::Int32 = (jDivide(AllBinary.getWidth(sourceLayerInterface) * (8 % Int32), (10 % Int32)))
        local halfWidth::Int32 = (reducedWidth >> (1 % Int32))
        local x::Int32 = AllBinary.getX(this.relativeRelationship)
        local y::Int32 = AllBinary.getY(this.relativeRelationship)
        local sine::Int64 = Int64(0)
        local beamX::Int32 = Int32(0)
        local cosine::Int64 = Int64(0)
        local beamY::Int32 = Int32(0)
        local weaponLayer = nothing
        local increment::Int32 = jDivide(reducedWidth, (this.total - (1 % Int32)))
        local next::Int32 = -halfWidth
        let
            local index::Int32 = (0 % Int32)
            while index < this.total
            try
            sine = jNarrow(Int64, (next * AllBinary.sin(this.noDecimalTrigTable, jNarrow(Int32, angle))))
            beamX = jNarrow(Int32, (jDivide(sine, this.noDecimalTrigTable.SCALE)))
            cosine = jNarrow(Int64, (next * AllBinary.cos(this.noDecimalTrigTable, jNarrow(Int32, angle))))
            beamY = -jNarrow(Int32, (jDivide(cosine, this.noDecimalTrigTable.SCALE)))
            weaponLayer = AllBinary.getInstanceWeaponLayer(this.weaponLayerCircularStaticPool, sourceLayerInterface, x + beamX, y + beamY, (0 % Int32), jNarrow(Int32, angle), jNarrow(Int32, otherAngle), weaponProperties, scoreableInterface)
            AllBinary.append(allbinaryLayerManager, weaponLayer)
            next += increment
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

