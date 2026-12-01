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

mutable struct HealthTechnology <: JObject
    level::Int32
    maxLevel::Int32
    HealthTechnology() = new()
end


function initFieldsHealthTechnology(this::HealthTechnology)
    this.level = Int32(0)
    this.maxLevel = Int32(0)
    this.level = Int32(0)
    
    nothing
end


function initHealthTechnology(this::HealthTechnology, maxLevel)
        initFieldsHealthTechnology(this)
        this.maxLevel = maxLevel
        nothing
end

function newHealthTechnology(maxLevel)
    this = HealthTechnology()
    initHealthTechnology(this, maxLevel)
    this
end


function isCompleted(this::HealthTechnology)
        return false
end


function getPercentComplete(this::HealthTechnology)
        return Int32(0)
end


function getLevel(this::HealthTechnology)
        return this.level
end


function getMaxLevel(this::HealthTechnology)
        return this.maxLevel
end


function getCost(this::HealthTechnology)
        return Int32(0)
end


function downgrade(this::HealthTechnology)
        nothing
        nothing
end


function getDowngradeCost(this::HealthTechnology)
        return Int32(0)
end


function isDowngradeable(this::HealthTechnology)
        return false
end


function getUpgradeCost(this::HealthTechnology)
        return (AllBinary.getLevel(this) * AllBinary.getLevel(this)) * Int32(1000)
end


function isUpgradeable(this::HealthTechnology)
        if AllBinary.getLevel(this) < AllBinary.getMaxLevel(this)
            return true
        else
            return false
        end
end


function upgrade(this::HealthTechnology)
        this.level += Int32(1)
        local unitTechnologySingletonFactory = AllBinary.getInstance(UnitTechnologySingletonFactory)
        AllBinary.setHealth(unitTechnologySingletonFactory, AllBinary.getHealth(unitTechnologySingletonFactory) + (AllBinary.getLevel(this) * Int32(100)))
        nothing
end


function isSelfUpgradeable(this::HealthTechnology)
        return false
end

