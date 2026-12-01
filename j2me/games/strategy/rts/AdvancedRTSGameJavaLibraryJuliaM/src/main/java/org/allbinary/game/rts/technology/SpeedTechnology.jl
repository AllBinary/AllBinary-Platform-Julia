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

mutable struct SpeedTechnology <: JObject
    level::Int32
    maxLevel::Int32
    SpeedTechnology() = new()
end


function initFieldsSpeedTechnology(this::SpeedTechnology)
    this.level = Int32(0)
    this.maxLevel = Int32(0)
    this.level = Int32(0)
    
    nothing
end


function initSpeedTechnology(this::SpeedTechnology, maxLevel)
        initFieldsSpeedTechnology(this)
        this.maxLevel = maxLevel
        nothing
end

function newSpeedTechnology(maxLevel)
    this = SpeedTechnology()
    initSpeedTechnology(this, maxLevel)
    this
end


function isCompleted(this::SpeedTechnology)
        return false
end


function getPercentComplete(this::SpeedTechnology)
        return Int32(0)
end


function getLevel(this::SpeedTechnology)
        return this.level
end


function getMaxLevel(this::SpeedTechnology)
        return this.maxLevel
end


function getCost(this::SpeedTechnology)
        return Int32(0)
end


function downgrade(this::SpeedTechnology)
        nothing
        nothing
end


function getDowngradeCost(this::SpeedTechnology)
        return Int32(0)
end


function isDowngradeable(this::SpeedTechnology)
        return false
end


function getUpgradeCost(this::SpeedTechnology)
        return (AllBinary.getLevel(this) * AllBinary.getLevel(this)) * Int32(1000)
end


function isUpgradeable(this::SpeedTechnology)
        if AllBinary.getLevel(this) < AllBinary.getMaxLevel(this)
            return true
        else
            return false
        end
end


function upgrade(this::SpeedTechnology)
        this.level += Int32(1)
        local unitTechnologySingletonFactory = AllBinary.getInstance(UnitTechnologySingletonFactory)
        AllBinary.setSpeed(unitTechnologySingletonFactory, AllBinary.getSpeed(unitTechnologySingletonFactory) + (AllBinary.getLevel(this) * Int32(100)))
        nothing
end


function isSelfUpgradeable(this::SpeedTechnology)
        return false
end

