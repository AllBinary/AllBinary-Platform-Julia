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
# package org.allbinary.game.combat.weapon

mutable struct SimpleWeaponProperties <: JObject
    damage::Int32
    dissipation::Int16
    range::Int32
    SimpleWeaponProperties() = new(Int32(0), Int16(0), Int32(0))
end


function initFieldsSimpleWeaponProperties(this::SimpleWeaponProperties)
    
    
    
    nothing
end

function initSimpleWeaponProperties(this::SimpleWeaponProperties)
    initFieldsSimpleWeaponProperties(this)
end

function newSimpleWeaponProperties()
    this = SimpleWeaponProperties()
    initSimpleWeaponProperties(this)
    this
end


function set(this::SimpleWeaponProperties, simpleWeaponProperties::jOverloadType(:SimpleWeaponProperties))
        AllBinary.setDamage(this, AllBinary.getDamage(simpleWeaponProperties))
        AllBinary.setDissipation(this, AllBinary.getDissipation(simpleWeaponProperties))
        AllBinary.setRange(this, AllBinary.getRange(simpleWeaponProperties))
        nothing
end


function setDamage(this::SimpleWeaponProperties, damage)
        this.damage = damage
        nothing
end


function getDamage(this::SimpleWeaponProperties)
        return this.damage
end


function setDissipation(this::SimpleWeaponProperties, dissipation)
        this.dissipation = dissipation
        nothing
end


function getDissipation(this::SimpleWeaponProperties)
        return this.dissipation
end


function getRange(this::SimpleWeaponProperties)
        return this.range
end


function setRange(this::SimpleWeaponProperties, range)
        this.range = range
        nothing
end

