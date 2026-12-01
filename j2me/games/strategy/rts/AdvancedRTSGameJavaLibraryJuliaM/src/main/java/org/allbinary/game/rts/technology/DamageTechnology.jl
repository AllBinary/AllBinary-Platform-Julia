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

mutable struct DamageTechnology <: JObject
    level::Int32
    maxLevel::Int32
    DamageTechnology() = new()
end


function initFieldsDamageTechnology(this::DamageTechnology)
    this.level = Int32(0)
    this.maxLevel = Int32(0)
    this.level = Int32(0)
    
    nothing
end


function initDamageTechnology(this::DamageTechnology, maxLevel)
        initFieldsDamageTechnology(this)
        this.maxLevel = maxLevel
        nothing
end

function newDamageTechnology(maxLevel)
    this = DamageTechnology()
    initDamageTechnology(this, maxLevel)
    this
end


function isCompleted(this::DamageTechnology)
        return false
end


function getPercentComplete(this::DamageTechnology)
        return Int32(0)
end


function getLevel(this::DamageTechnology)
        return this.level
end


function getMaxLevel(this::DamageTechnology)
        return this.maxLevel
end


function getCost(this::DamageTechnology)
        return Int32(0)
end


function downgrade(this::DamageTechnology)
        nothing
        nothing
end


function getDowngradeCost(this::DamageTechnology)
        return Int32(0)
end


function isDowngradeable(this::DamageTechnology)
        return false
end


function getUpgradeCost(this::DamageTechnology)
        return (AllBinary.getLevel(this) * AllBinary.getLevel(this)) * Int32(1000)
end


function isUpgradeable(this::DamageTechnology)
        if AllBinary.getLevel(this) < AllBinary.getMaxLevel(this)
            return true
        else
            return false
        end
end


function upgrade(this::DamageTechnology)
        this.level += Int32(1)
        local unitTechnologySingletonFactory = AllBinary.getInstance(UnitTechnologySingletonFactory)
        AllBinary.setDamage(unitTechnologySingletonFactory, AllBinary.getDamage(unitTechnologySingletonFactory) + (AllBinary.getLevel(this) * Int32(100)))
        nothing
end


function isSelfUpgradeable(this::DamageTechnology)
        return false
end

