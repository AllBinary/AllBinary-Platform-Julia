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

mutable struct ReloadTechnology <: JObject
    level::Int32
    maxLevel::Int32
    ReloadTechnology() = new()
end


function initFieldsReloadTechnology(this::ReloadTechnology)
    this.level = Int32(0)
    this.maxLevel = Int32(0)
    this.level = Int32(0)
    
    nothing
end


function initReloadTechnology(this::ReloadTechnology, maxLevel)
        initFieldsReloadTechnology(this)
        this.maxLevel = maxLevel
        nothing
end

function newReloadTechnology(maxLevel)
    this = ReloadTechnology()
    initReloadTechnology(this, maxLevel)
    this
end


function isCompleted(this::ReloadTechnology)
        return false
end


function getPercentComplete(this::ReloadTechnology)
        return Int32(0)
end


function getLevel(this::ReloadTechnology)
        return this.level
end


function getMaxLevel(this::ReloadTechnology)
        return this.maxLevel
end


function getCost(this::ReloadTechnology)
        return Int32(0)
end


function downgrade(this::ReloadTechnology)
        nothing
        nothing
end


function getDowngradeCost(this::ReloadTechnology)
        return Int32(0)
end


function isDowngradeable(this::ReloadTechnology)
        return false
end


function getUpgradeCost(this::ReloadTechnology)
        return (AllBinary.getLevel(this) * AllBinary.getLevel(this)) * Int32(1000)
end


function isUpgradeable(this::ReloadTechnology)
        if AllBinary.getLevel(this) < AllBinary.getMaxLevel(this)
            return true
        else
            return false
        end
end


function upgrade(this::ReloadTechnology)
        this.level += Int32(1)
        local unitTechnologySingletonFactory = AllBinary.getInstance(UnitTechnologySingletonFactory)
        AllBinary.setReload(unitTechnologySingletonFactory, AllBinary.getReload(unitTechnologySingletonFactory) + (AllBinary.getLevel(this) * Int32(10)))
        nothing
end


function isSelfUpgradeable(this::ReloadTechnology)
        return false
end

