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
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.game.combat.weapon.WeaponProperties
# java-import org.allbinary.game.part.PartInterface
# java-import org.allbinary.game.score.NoScoreable
# java-import org.allbinary.game.score.ScoreableInterface
# java-import org.allbinary.graphics.RelativeRelationship
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.view.ViewPositionBase
# java-interfaces BasicWeaponPart PartInterface SalvoInterface

mutable struct BasicWeaponPart <: JObject
    animationInterface::Any
    ownerLayerInterface::Any
    weaponProperties::Any
    scoreableInterface::Any
    relativeRelationship::Any
    BasicWeaponPart() = new(nothing, nothing, nothing, nothing, nothing)
end

const BasicWeaponPart_NULL_BASIC_WEAPON_PARTValue = Ref{Any}(nothing)
const BasicWeaponPart_NULL_BASIC_WEAPON_PARTSet = Ref(false)
function staticGet_NULL_BASIC_WEAPON_PART(::Type{BasicWeaponPart})
    if !BasicWeaponPart_NULL_BASIC_WEAPON_PARTSet[]
        BasicWeaponPart_NULL_BASIC_WEAPON_PARTSet[] = true
        BasicWeaponPart_NULL_BASIC_WEAPON_PARTValue[] = AllBinary.createBasicWeaponPart(BasicWeaponPart, AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32)))
    end
    BasicWeaponPart_NULL_BASIC_WEAPON_PARTValue[]
end
function staticSet_NULL_BASIC_WEAPON_PART(::Type{BasicWeaponPart}, value)
    BasicWeaponPart_NULL_BASIC_WEAPON_PARTSet[] = true
    BasicWeaponPart_NULL_BASIC_WEAPON_PARTValue[] = value
end

function initFieldsBasicWeaponPart(this::BasicWeaponPart)
    this.animationInterface = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
    this.ownerLayerInterface = staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
    this.weaponProperties = staticGet_NULL_WEAPON_PROPERTIES(WeaponProperties)
    this.scoreableInterface = AllBinary.getInstance(NoScoreable)
    this.relativeRelationship = staticGet_NULL_RELATIVE_RELATIONSHIP(RelativeRelationship)
    nothing
end


function createBasicWeaponPart(::Type{BasicWeaponPart}, animationInterface::jOverloadType(:Animation))
        return AllBinary.newBasicWeaponPart(animationInterface, staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer), staticGet_NULL_WEAPON_PROPERTIES(WeaponProperties), AllBinary.getInstance(NoScoreable), staticGet_NULL_RELATIVE_RELATIONSHIP(RelativeRelationship))
end


function initBasicWeaponPart(this::BasicWeaponPart, animationInterface::jOverloadType(:Animation), sourceLayerInterface::jOverloadType(:AllBinaryLayer), weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface), relativeRelationship::jOverloadType(:RelativeRelationship))
        initFieldsBasicWeaponPart(this)
        AllBinary.init(this, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
        AllBinary.setAnimationInterface(this, animationInterface)
        nothing
end

function newBasicWeaponPart(animationInterface::jOverloadType(:Animation), sourceLayerInterface::jOverloadType(:AllBinaryLayer), weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface), relativeRelationship::jOverloadType(:RelativeRelationship))
    initializeJavaClass(BasicWeaponPart)
    this = BasicWeaponPart()
    initBasicWeaponPart(this, animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
    this
end


function init(this::BasicWeaponPart, sourceLayerInterface::jOverloadType(:AllBinaryLayer), weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface), relativeRelationship::jOverloadType(:RelativeRelationship))
        AllBinary.setOwnerLayerInterface(this, sourceLayerInterface)
        AllBinary.setWeaponProperties(this, weaponProperties)
        this.scoreableInterface = scoreableInterface
        this.relativeRelationship = relativeRelationship
        nothing
end


function process(this::BasicWeaponPart, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), angle, otherAngle)
        AllBinary.processScore(this, allbinaryLayerManager, angle, otherAngle, AllBinary.getWeaponProperties(this), this.scoreableInterface)
        nothing
end


function processScore(this::BasicWeaponPart, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), angle, otherAngle, weaponProperties::jOverloadType(:WeaponProperties), scoreableInterface::jOverloadType(:ScoreableInterface))
        throw(jNewException("Exception", AllBinary.getInstance(CommonStrings).NOT_IMPLEMENTED))
        nothing
end


function getOwnerLayerInterface(this::BasicWeaponPart)
        return this.ownerLayerInterface
end


function setOwnerLayerInterface(this::BasicWeaponPart, ownerLayerInterface::jOverloadType(:AllBinaryLayer))
        this.ownerLayerInterface = ownerLayerInterface
        nothing
end


function getAnimationInterface(this::BasicWeaponPart)
        return this.animationInterface
end


function setAnimationInterface(this::BasicWeaponPart, animationInterface::jOverloadType(:Animation))
        this.animationInterface = animationInterface
        nothing
end


function paint(this::BasicWeaponPart, graphics::jOverloadType(:Graphics))
        local viewPosition = AllBinary.getViewPosition(AllBinary.getOwnerLayerInterface(this))
        local viewX::Int32 = AllBinary.getX(viewPosition)
        local viewY::Int32 = AllBinary.getY(viewPosition)
        AllBinary.paintXY(this.animationInterface, graphics, viewX, viewY)
        nothing
end


function paintThreed(this::BasicWeaponPart, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function getWeaponProperties(this::BasicWeaponPart)
        return this.weaponProperties
end


function setWeaponProperties(this::BasicWeaponPart, weaponProperties::jOverloadType(:WeaponProperties))
        this.weaponProperties = weaponProperties
        nothing
end

