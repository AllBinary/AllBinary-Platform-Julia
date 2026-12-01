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

mutable struct RepairTechnology <: JObject
    level::Int32
    maxLevel::Int32
    RepairTechnology() = new()
end


function initFieldsRepairTechnology(this::RepairTechnology)
    this.level = Int32(0)
    this.maxLevel = Int32(0)
    this.level = Int32(0)
    
    nothing
end


function initRepairTechnology(this::RepairTechnology, maxLevel)
        initFieldsRepairTechnology(this)
        this.maxLevel = maxLevel
        nothing
end

function newRepairTechnology(maxLevel)
    this = RepairTechnology()
    initRepairTechnology(this, maxLevel)
    this
end


function isCompleted(this::RepairTechnology)
        return false
end


function getPercentComplete(this::RepairTechnology)
        return Int32(0)
end


function getLevel(this::RepairTechnology)
        return this.level
end


function getMaxLevel(this::RepairTechnology)
        return this.maxLevel
end


function getCost(this::RepairTechnology)
        return Int32(0)
end


function downgrade(this::RepairTechnology)
        nothing
        nothing
end


function getDowngradeCost(this::RepairTechnology)
        return Int32(0)
end


function isDowngradeable(this::RepairTechnology)
        return false
end


function getUpgradeCost(this::RepairTechnology)
        return (AllBinary.getLevel(this) * AllBinary.getLevel(this)) * Int32(1000)
end


function isUpgradeable(this::RepairTechnology)
        if AllBinary.getLevel(this) < AllBinary.getMaxLevel(this)
            return true
        else
            return false
        end
end


function upgrade(this::RepairTechnology)
        this.level += Int32(1)
        local unitTechnologySingletonFactory = AllBinary.getInstance(UnitTechnologySingletonFactory)
        AllBinary.setRepair(unitTechnologySingletonFactory, AllBinary.getRepair(unitTechnologySingletonFactory) + (AllBinary.getLevel(this) * Int32(10)))
        nothing
end


function isSelfUpgradeable(this::RepairTechnology)
        return false
end

