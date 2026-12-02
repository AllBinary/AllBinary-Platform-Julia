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
# java-import javax.microedition.khronos.opengles.GL
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.animation.IndexedAnimation
# java-import org.allbinary.animation.NullAnimationFactory
# java-import org.allbinary.game.collision.CollidableBaseBehavior
# java-import org.allbinary.game.combat.destroy.DestroyedLayerProcessor
# java-import org.allbinary.game.combat.weapon.WeaponProperties
# java-import org.allbinary.game.configuration.GameConfigurationUtil
# java-import org.allbinary.game.identification.BasicGroupFactory
# java-import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.game.score.NoScoreable
# java-import org.allbinary.game.score.ScoreableInterface
# java-import org.allbinary.game.tick.TickableInterface
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.physics.movement.Movement
# java-import org.allbinary.view.ViewPosition
# java-import org.allbinary.view.ViewPositionBase
# java-interfaces WeaponLayer TickableInterface

# extends MultiPlayerGameLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct WeaponLayer <: JObject
    animationInterface::Any
    initAnimationInterface::Any
    destroyedAnimationInterface::Any
    sourceLayerInterface::Any
    totalDamage::Int32
    initDamage::Int32
    destroyed::Bool
    scoreableInterface::Any
    movement::Any
    weaponProperties::Any
    multiPlayerType::Int32
    collidableWeaponBehavior::Any
    WeaponLayer() = new(nothing, nothing, nothing, nothing, Int32(0), Int32(0), false, nothing, nothing, nothing, Int32(0), nothing)
end


function initFieldsWeaponLayer(this::WeaponLayer)
    this.animationInterface = AllBinary.getInstance(AllBinary.getFactoryInstance(NullAnimationFactory), (0 % Int32))
    
    
    this.sourceLayerInterface = staticGet_NULL_ALLBINARY_LAYER(AllBinaryLayer)
    
    
    this.destroyed = true
    this.scoreableInterface = AllBinary.getInstance(NoScoreable)
    
    this.weaponProperties = staticGet_NULL_WEAPON_PROPERTIES(WeaponProperties)
    
    this.collidableWeaponBehavior = AllBinary.getNullInstance(CollidableWeaponBehavior)
    nothing
end


function initWeaponLayer(this::WeaponLayer, name, remoteInfo::jOverloadType(:RemoteInfo), multiPlayerType, movement::jOverloadType(:Movement), animationInterface::jOverloadType(:Animation), destroyedAnimationInterface::jOverloadType(:Animation), rectangle::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase))
        jInitBase(:MultiPlayerGameLayer, this, remoteInfo, AllBinary.getInstance(BasicGroupFactory).NONE_ARRAY, name, rectangle, viewPosition)
        initFieldsWeaponLayer(this)
        this.initAnimationInterface = animationInterface
        AllBinary.setAnimationInterface(this, animationInterface)
        this.destroyedAnimationInterface = destroyedAnimationInterface
        this.movement = movement
        this.multiPlayerType = multiPlayerType
        nothing
end

function newWeaponLayer(name, remoteInfo::jOverloadType(:RemoteInfo), multiPlayerType, movement::jOverloadType(:Movement), animationInterface::jOverloadType(:Animation), destroyedAnimationInterface::jOverloadType(:Animation), rectangle::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase))
    initializeJavaClass(WeaponLayer)
    this = WeaponLayer()
    initWeaponLayer(this, name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition)
    this
end


function setCollidableInferface(this::WeaponLayer, collidableInferface::jOverloadType(:CollidableBaseBehavior))
        jSuperInvoke(AllBinary.setCollidableInferface, MultiPlayerGameLayer, this, collidableInferface)
        this.collidableWeaponBehavior = (AllBinary.getCollidableInferface(this))
        nothing
end


function initXYZ(this::WeaponLayer, x, y, z)
        this.x = x
        this.y = y
        this.z = z
        nothing
end


function init(this::WeaponLayer, sourceLayerInterface::jOverloadType(:AllBinaryLayer), angle, otherAngle, weaponProperties::jOverloadType(:WeaponProperties), scoreable::jOverloadType(:ScoreableInterface))
        AllBinary.setWeaponPropertiesP(this, weaponProperties)
        AllBinary.setReadyForExplosion(this, false)
        AllBinary.setAnimationInterface(this, AllBinary.getInitAnimationInterfaceP(this))
        AllBinary.setOwnerLayerInterface(this, sourceLayerInterface)
        AllBinary.init(this.collidableWeaponBehavior, sourceLayerInterface)
        AllBinary.setGroupInterfaces(this)
        if scoreable !== nothing
            this.scoreableInterface = scoreable
        end
        this.totalDamage = (0 % Int32)
        this.initDamage = AllBinary.getDamage(weaponProperties)
        AllBinary.setDestroyed(this, false)
        AllBinary.init(this.movement, AllBinary.getSpeed(weaponProperties), angle, otherAngle)
        nothing
end


function setGroupInterfaces(this::WeaponLayer)
        local basicGroupFactory = AllBinary.getInstance(BasicGroupFactory)
        if AllBinary.getGroupInterface(this.sourceLayerInterface)[(0 % Int32) + 1] == basicGroupFactory.ENEMY
            AllBinary.setGroupInterface(this, basicGroupFactory.ENEMY_ARRAY)
        else
            AllBinary.setGroupInterface(this, AllBinary.getGroupInterface(this.sourceLayerInterface))
        end
        nothing
end


function processTick(this::WeaponLayer, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        if AllBinary.isExhausted(this) && !AllBinary.isDestroyed(this)
            if AllBinary.isReadyForExplosion(this)
                local indexedAnimationInterface = (AllBinary.getAnimationInterface(this))
                local currentFrame::Int32 = AllBinary.getFrame(indexedAnimationInterface)
                if currentFrame < AllBinary.getAnimationSize(indexedAnimationInterface) - (1 % Int32)
                    AllBinary.nextFrame(indexedAnimationInterface)
                else
                    AllBinary.setDestroyed(this, true)
                end
            else
                local collidableWeaponBehavior = (AllBinary.getCollidableInferface(this))
                if AllBinary.isCollided(collidableWeaponBehavior)
                    AllBinary.setAnimationInterface(this, this.destroyedAnimationInterface)
                    AllBinary.stop(AllBinary.getMovement(this))
                    AllBinary.setReadyForExplosion(this, true)
                else
                    AllBinary.setDestroyed(this, true)
                end
            end
        end
        AllBinary.process(this.movement, this)
        this.totalDamage += AllBinary.getDissipation(this.weaponProperties)
        nothing
end


function isDestroyed(this::WeaponLayer)
        return this.destroyed
end


function damage(this::WeaponLayer, damage, damageType)
        this.totalDamage += damage * damage
        nothing
end


function givePoints(this::WeaponLayer, total)
        AllBinary.addPoints(this.scoreableInterface, AllBinary.getCompetitionValue(AllBinary.getInstance(GameConfigurationUtil)) * total)
        nothing
end


function isExhausted(this::WeaponLayer)
        if this.totalDamage > AllBinary.getInitDamage(this) || this.totalDamage < (0 % Int32)
            return true
        else
            return false
        end
end


function getDamage(this::WeaponLayer, damageType)
        if !AllBinary.isExhausted(this)
            local total::Int32 = AllBinary.getInitDamage(this) - this.totalDamage
            AllBinary.givePoints(this, total)
            return total
        end
        return (0 % Int32)
end


function setDestroyed(this::WeaponLayer, destroyed)
        this.destroyed = destroyed
        if AllBinary.isDestroyed(this)
            this.scoreableInterface = AllBinary.getInstance(NoScoreable)
            AllBinary.add(AllBinary.getInstance(DestroyedLayerProcessor), this)
        end
        nothing
end


function getInitDamage(this::WeaponLayer)
        return this.initDamage
end


function setAnimationInterface(this::WeaponLayer, animationInterface::jOverloadType(:Animation))
        this.animationInterface = animationInterface
        nothing
end


function getAnimationInterface(this::WeaponLayer)
        return this.animationInterface
end


function getInitAnimationInterfaceP(this::WeaponLayer)
        return this.initAnimationInterface
end


function setInitAnimationInterfaceP(this::WeaponLayer, initAnimationInterface::jOverloadType(:Animation))
        this.initAnimationInterface = initAnimationInterface
        nothing
end


function getDestroyedAnimationInterface(this::WeaponLayer)
        return this.destroyedAnimationInterface
end


function getOwnerLayerInterface(this::WeaponLayer)
        return this.sourceLayerInterface
end


function setOwnerLayerInterface(this::WeaponLayer, sourceLayerInterface::jOverloadType(:AllBinaryLayer))
        this.sourceLayerInterface = sourceLayerInterface
        nothing
end


function paint(this::WeaponLayer, graphics::jOverloadType(:Graphics))
        local viewPosition = AllBinary.getViewPosition(this)
        AllBinary.paintXY(this.animationInterface, graphics, AllBinary.getX(viewPosition) - AllBinary.getHalfWidth(this), AllBinary.getY(viewPosition) - AllBinary.getHalfHeight(this))
        nothing
end


function paintThreed(this::WeaponLayer, graphics::jOverloadType(:Graphics))
        local viewPosition = AllBinary.getViewPosition(this)
        AllBinary.paintThreedXYZ(this.animationInterface, graphics, AllBinary.getX(viewPosition) - AllBinary.getHalfWidth(this), AllBinary.getY(viewPosition) - AllBinary.getHalfHeight(this), AllBinary.getZ(viewPosition) - AllBinary.getHalfDepth(this))
        nothing
end


function getMovement(this::WeaponLayer)
        return this.movement
end


function setMovement(this::WeaponLayer, movement::jOverloadType(:Movement))
        this.movement = movement
        nothing
end


function getType(this::WeaponLayer)
        return AllBinary.getStaticType(WeaponLayer)
end


function getStaticType(::Type{WeaponLayer})
        return (0 % Int32)
end


function getMultiPlayerType(this::WeaponLayer)
        return this.multiPlayerType
end


function setWeaponPropertiesP(this::WeaponLayer, weaponProperties::jOverloadType(:WeaponProperties))
        this.weaponProperties = weaponProperties
        nothing
end


function getWeaponPropertiesP(this::WeaponLayer)
        return this.weaponProperties
end


function implmentsTickableInterface(this::WeaponLayer)
        return true
end


function set(this::WeaponLayer, gl::jOverloadType(:GL))
        AllBinary.set(this.initAnimationInterface, gl)
        nothing
end

