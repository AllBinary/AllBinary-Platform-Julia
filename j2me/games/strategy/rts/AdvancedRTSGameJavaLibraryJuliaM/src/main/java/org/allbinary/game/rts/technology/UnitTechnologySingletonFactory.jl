#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology

mutable struct UnitTechnologySingletonFactory <: JObject
    damage::Int32
    health::Int32
    reload::Int32
    repair::Int32
    speed::Int32
    UnitTechnologySingletonFactory() = new()
end

const UnitTechnologySingletonFactory_instanceValue = Ref{Any}(nothing)
const UnitTechnologySingletonFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{UnitTechnologySingletonFactory})
    if !UnitTechnologySingletonFactory_instanceSet[]
        UnitTechnologySingletonFactory_instanceSet[] = true
        UnitTechnologySingletonFactory_instanceValue[] = newUnitTechnologySingletonFactory()
    end
    UnitTechnologySingletonFactory_instanceValue[]
end
function staticSet_instance(::Type{UnitTechnologySingletonFactory}, value)
    UnitTechnologySingletonFactory_instanceSet[] = true
    UnitTechnologySingletonFactory_instanceValue[] = value
end

function initFieldsUnitTechnologySingletonFactory(this::UnitTechnologySingletonFactory)
    this.damage = Int32(0)
    this.health = Int32(0)
    this.reload = Int32(0)
    this.repair = Int32(0)
    this.speed = Int32(0)
    this.damage = Int32(0)
    this.health = Int32(0)
    this.reload = Int32(0)
    this.repair = Int32(0)
    this.speed = Int32(0)
    nothing
end


function getInstance(::Type{UnitTechnologySingletonFactory})
        return staticGet_instance(UnitTechnologySingletonFactory)
end


function initUnitTechnologySingletonFactory(this::UnitTechnologySingletonFactory)
        initFieldsUnitTechnologySingletonFactory(this)
        nothing
        nothing
end

function newUnitTechnologySingletonFactory()
    this = UnitTechnologySingletonFactory()
    initUnitTechnologySingletonFactory(this)
    this
end


function init(this::UnitTechnologySingletonFactory)
        AllBinary.setDamage(this, Int32(0))
        AllBinary.setHealth(this, Int32(0))
        AllBinary.setReload(this, Int32(0))
        AllBinary.setRepair(this, Int32(0))
        AllBinary.setSpeed(this, Int32(0))
        nothing
end


function getDamage(this::UnitTechnologySingletonFactory)
        return this.damage
end


function setDamage(this::UnitTechnologySingletonFactory, damage)
        this.damage = damage
        nothing
end


function getHealth(this::UnitTechnologySingletonFactory)
        return this.health
end


function setHealth(this::UnitTechnologySingletonFactory, health)
        this.health = health
        nothing
end


function getReload(this::UnitTechnologySingletonFactory)
        return this.reload
end


function setReload(this::UnitTechnologySingletonFactory, reload)
        this.reload = reload
        nothing
end


function getRepair(this::UnitTechnologySingletonFactory)
        return this.repair
end


function setRepair(this::UnitTechnologySingletonFactory, repair)
        this.repair = repair
        nothing
end


function getSpeed(this::UnitTechnologySingletonFactory)
        return this.speed
end


function setSpeed(this::UnitTechnologySingletonFactory, speed)
        this.speed = speed
        nothing
end

