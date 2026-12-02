# Generated Code Do Not Modify
# package org.allbinary.game.layer.weapon
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.game.combat.weapon.WeaponProperties
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.physics.movement.Movement
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.time.TimeDelayHelper
# java-import org.allbinary.view.ViewPositionBase

# extends SimpleWeaponLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TempExplosionWeaponLayer <: JObject
    weaponProperties::Any
    timeDelayHelper::Any
    TempExplosionWeaponLayer() = new(nothing, nothing)
end


function initFieldsTempExplosionWeaponLayer(this::TempExplosionWeaponLayer)
    this.weaponProperties = AllBinary.newWeaponProperties(-(1 % Int64), -(1 % Int64), (0 % Int32), (1000 % Int32), jNarrow(Int16, (0 % Int32)))
    this.timeDelayHelper = AllBinary.newTimeDelayHelper((0 % Int32))
    nothing
end


function initTempExplosionWeaponLayer(this::TempExplosionWeaponLayer, name, movement::jOverloadType(:Movement), animationInterface::jOverloadType(:Animation), rectangle::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase), timeDelay)
        jInitBase(:SimpleWeaponLayer, this, name, staticGet_REMOTE_INFO(RemoteInfo), -(1 % Int32), movement, animationInterface, AllBinary.createDestroyed(SimpleWeaponLayer), rectangle, viewPosition)
        initFieldsTempExplosionWeaponLayer(this)
        this.timeDelayHelper.delay = timeDelay
        nothing
end

function newTempExplosionWeaponLayer(name, movement::jOverloadType(:Movement), animationInterface::jOverloadType(:Animation), rectangle::jOverloadType(:Rectangle), viewPosition::jOverloadType(:ViewPositionBase), timeDelay)
    initializeJavaClass(TempExplosionWeaponLayer)
    this = TempExplosionWeaponLayer()
    initTempExplosionWeaponLayer(this, name, movement, animationInterface, rectangle, viewPosition, timeDelay)
    this
end


function processTick(this::TempExplosionWeaponLayer, allBinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
        if AllBinary.isTime(this.timeDelayHelper, AllBinary.getInstance(GameTickTimeDelayHelperFactory).startTime)
            AllBinary.collide(AllBinary.getCollidableInferface(this), this, this)
            this.totalDamage = jAdd(AllBinary.getInitDamage(this), (1 % Int32))
        end
        jSuperInvoke(AllBinary.processTick, SimpleWeaponLayer, this, allBinaryLayerManager)
        nothing
end

