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
# package org.allbinary.game.combat.damage
# java-import org.allbinary.game.layer.CollidableCompositeLayer
# java-import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker

mutable struct DamageUtil <: JObject
    logUtil::Any
    COLLIDE::Any
    DamageUtil() = new(nothing, nothing)
end

const DamageUtil_instanceValue = Ref{Any}(nothing)
const DamageUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{DamageUtil})
    if !DamageUtil_instanceSet[]
        DamageUtil_instanceSet[] = true
        DamageUtil_instanceValue[] = AllBinary.newDamageUtil()
    end
    DamageUtil_instanceValue[]
end
function staticSet_instance(::Type{DamageUtil}, value)
    DamageUtil_instanceSet[] = true
    DamageUtil_instanceValue[] = value
end

function initFieldsDamageUtil(this::DamageUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.COLLIDE = "collide"
    nothing
end


function getInstance(::Type{DamageUtil})
        return staticGet_instance(DamageUtil)
end


function initDamageUtil(this::DamageUtil)
        initFieldsDamageUtil(this)
        nothing
        nothing
end

function newDamageUtil()
    initializeJavaClass(DamageUtil)
    this = DamageUtil()
    initDamageUtil(this)
    this
end


function process(this::DamageUtil, damageableInterface::jOverloadType(:DamageableInterface), damageableInterface2::jOverloadType(:DamageableInterface))
        AllBinary.damage(damageableInterface, AllBinary.getDamage(damageableInterface2, (0 % Int32)), (0 % Int32))
        nothing
end


function debugDamage(this::DamageUtil, collidableInterfaceCompositeInterface1::jOverloadType(:CollidableCompositeLayer), collidableInterfaceCompositeInterface::jOverloadType(:CollidableCompositeLayer))
        local collidableDestroyableDamageableLayer = (collidableInterfaceCompositeInterface)
        local damage::Int32 = AllBinary.getDamage(collidableDestroyableDamageableLayer, (0 % Int32))
        if damage > (20000 % Int32)
            local stringBuffer = AllBinary.newStringMaker()
            AllBinary.append(stringBuffer, "Collision ")
            AllBinary.append(stringBuffer, AllBinary.toString(collidableInterfaceCompositeInterface1))
            AllBinary.append(stringBuffer, " with: ")
            AllBinary.append(stringBuffer, AllBinary.toString(collidableInterfaceCompositeInterface))
            AllBinary.append(stringBuffer, " damage: ")
            AllBinary.appendint(stringBuffer, damage)
            AllBinary.putF(this.logUtil, AllBinary.toString(stringBuffer), collidableInterfaceCompositeInterface1, this.COLLIDE)
        end
        nothing
end

