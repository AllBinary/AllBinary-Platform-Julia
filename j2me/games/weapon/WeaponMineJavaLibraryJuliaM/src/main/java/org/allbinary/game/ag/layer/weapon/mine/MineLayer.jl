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
# java-import org.allbinary.ag.weapon.media.audio.DropWeaponSound
# java-import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
# java-import org.allbinary.game.layer.weapon.SimpleWeaponLayer
# java-import org.allbinary.game.multiplayer.layer.RemoteInfo
# java-import org.allbinary.graphics.PointFactory
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.media.audio.SecondaryPlayerQueueFactory
# java-import org.allbinary.physics.movement.NoMovementFactory
# java-import org.allbinary.view.ViewPositionBase
# java-import org.allbinary.view.event.ViewPositionEventHandler

# extends SimpleWeaponLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MineLayer <: JObject
    viewPositionEventHandler::Any
    MineLayer() = new(nothing)
end

const MineLayer_NAMEValue = Ref{Any}(nothing)
const MineLayer_NAMESet = Ref(false)
function staticGet_NAME(::Type{MineLayer})
    if !MineLayer_NAMESet[]
        MineLayer_NAMESet[] = true
        MineLayer_NAMEValue[] = "MineLayer"
    end
    MineLayer_NAMEValue[]
end
function staticSet_NAME(::Type{MineLayer}, value)
    MineLayer_NAMESet[] = true
    MineLayer_NAMEValue[] = value
end

function initFieldsMineLayer(this::MineLayer)
    this.viewPositionEventHandler = AllBinary.getInstance(ViewPositionEventHandler)
    nothing
end


function initMineLayer(this::MineLayer, viewPosition::jOverloadType(:ViewPositionBase))
        jInitBase(:SimpleWeaponLayer, this, staticGet_NAME(MineLayer), staticGet_REMOTE_INFO(RemoteInfo), -(1 % Int32), AllBinary.getMovmentInstance(AllBinary.getInstance(NoMovementFactory)), AllBinary.getInstance(AllBinary.get(AllBinary.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory), AllBinary.getInstance(MineWeaponResources).RESOURCE), (0 % Int32)), AllBinary.createDestroyed(SimpleWeaponLayer), AllBinary.newRectangle(AllBinary.getInstance(PointFactory).ZERO_ZERO, (10 % Int32), (10 % Int32)), viewPosition)
        initFieldsMineLayer(this)
        nothing
end

function newMineLayer(viewPosition::jOverloadType(:ViewPositionBase))
    initializeJavaClass(MineLayer)
    this = MineLayer()
    initMineLayer(this, viewPosition)
    this
end


function initXYZ(this::MineLayer, x, y, z)
        AllBinary.setPosition(this, x + (5 % Int32), y + (5 % Int32), z)
        AllBinary.addListener(this.viewPositionEventHandler, (this))
        AllBinary.add(AllBinary.getInstance(SecondaryPlayerQueueFactory), AllBinary.getInstance(DropWeaponSound))
        nothing
end


function damage(this::MineLayer, damage, damageType)
        this.totalDamage = jAdd(AllBinary.getInitDamage(this), (1 % Int32))
        nothing
end


function getDamage(this::MineLayer, damageType)
        jSuperInvoke(AllBinary.getDamage, SimpleWeaponLayer, this, damageType)
        return AllBinary.getInitDamage(this)
end


function setDestroyed(this::MineLayer, destroyed)
        jSuperInvoke(AllBinary.setDestroyed, SimpleWeaponLayer, this, destroyed)
        if AllBinary.isDestroyed(this)
            AllBinary.removeListener(this.viewPositionEventHandler, this)
        end
        nothing
end

