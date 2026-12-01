#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

mutable struct RTSLayerUtil <: JObject
    logUtil::Any
    groupCommonFactory::Any
    MAX_RELOAD_TIME::Int64
    RTSLayerUtil() = new()
end

const RTSLayerUtil_instanceValue = Ref{Any}(nothing)
const RTSLayerUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{RTSLayerUtil})
    if !RTSLayerUtil_instanceSet[]
        RTSLayerUtil_instanceSet[] = true
        RTSLayerUtil_instanceValue[] = newRTSLayerUtil()
    end
    RTSLayerUtil_instanceValue[]
end
function staticSet_instance(::Type{RTSLayerUtil}, value)
    RTSLayerUtil_instanceSet[] = true
    RTSLayerUtil_instanceValue[] = value
end

function initFieldsRTSLayerUtil(this::RTSLayerUtil)
    this.logUtil = nothing
    this.groupCommonFactory = nothing
    this.MAX_RELOAD_TIME = Int64(0)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.groupCommonFactory = AllBinary.getInstance(GroupCommonFactory)
    this.MAX_RELOAD_TIME = ((staticGet_MAX_VALUE(Integer)) % Int64) ÷ Int64(100000)
    nothing
end

function initRTSLayerUtil(this::RTSLayerUtil)
    initFieldsRTSLayerUtil(this)
end

function newRTSLayerUtil()
    this = RTSLayerUtil()
    initRTSLayerUtil(this)
    this
end


function getInstance(::Type{RTSLayerUtil})
        return staticGet_instance(RTSLayerUtil)
end


function createWeaponProperties(this::RTSLayerUtil, weaponProperties, currentLevel, lastLevel)
        local reloadTime::Int64 = AllBinary.getReloadTime(weaponProperties)
        if lastLevel > currentLevel
            reloadTime = reloadTime + Int64(50)
        elseif lastLevel < currentLevel
            reloadTime = reloadTime - Int64(50)
        end
        local newWeaponProperties = newWeaponProperties(reloadTime, AllBinary.getTargetingTime(weaponProperties), AllBinary.getUnscaled(AllBinary.getSpeed(weaponProperties)), AllBinary.getDamage(weaponProperties) ÷ lastLevel * currentLevel, AllBinary.getDissipation(weaponProperties))
        return newWeaponProperties
end


function downgrade(this::RTSLayerUtil, rtsLayer)
        AllBinary.setLevel(rtsLayer, AllBinary.getLevel(rtsLayer) - Int32(1))
        local partInterfaceArray = AllBinary.getPartInterfaceArray(rtsLayer)
        local size::Int32 = jArrayLength(partInterfaceArray)
        local partInterface = nothing
        let
            local index::Int32 = size
            while (index -= Int32(1)) >= Int32(0)
            try
            partInterface = (partInterfaceArray[index + 1])
            AllBinary.setWeaponProperties(partInterface, AllBinary.createWeaponProperties(this, AllBinary.getWeaponProperties(partInterface), AllBinary.getLevel(rtsLayer), AllBinary.getLevel(rtsLayer) + Int32(1)))
            finally
            end
            end
        end
        AllBinary.select(rtsLayer)
        nothing
end


function upgrade(this::RTSLayerUtil, rtsLayer)
        AllBinary.setLevel(rtsLayer, AllBinary.getLevel(rtsLayer) + Int32(1))
        local partInterfaceArray = AllBinary.getPartInterfaceArray(rtsLayer)
        local size::Int32 = jArrayLength(partInterfaceArray)
        local partInterface = nothing
        let
            local index::Int32 = size
            while (index -= Int32(1)) >= Int32(0)
            try
            partInterface = (partInterfaceArray[index + 1])
            AllBinary.setWeaponProperties(partInterface, AllBinary.createWeaponProperties(this, AllBinary.getWeaponProperties(partInterface), AllBinary.getLevel(rtsLayer), AllBinary.getLevel(rtsLayer) - Int32(1)))
            finally
            end
            end
        end
        AllBinary.select(rtsLayer)
        nothing
end


function getCostExponential(this::RTSLayerUtil, cost)
        return ((cost * cost * cost) ÷ (cost * Int64(1000)))
end


function getWeaponPropertiesCost(this::RTSLayerUtil, weaponProperties)
        local cost::Int64 = (AllBinary.getDamage(weaponProperties) + AllBinary.getRange(weaponProperties) + ((this.MAX_RELOAD_TIME ÷ AllBinary.getReloadTime(weaponProperties)) >> Int32(1)))
        cost = AllBinary.getCostExponential(this, cost)
        return ((cost) % Int32)
end


function getCost(this::RTSLayerUtil, rtsLayer)
        local total::Int32 = Int32(0)
        local partInterfaceArray = AllBinary.getPartInterfaceArray(rtsLayer)
        local size::Int32 = jArrayLength(partInterfaceArray)
        local partInterface = nothing
        local weaponProperties = nothing
        let
            local index::Int32 = size - Int32(1)
            while index >= Int32(0)
            try
            partInterface = (partInterfaceArray[index + 1])
            weaponProperties = AllBinary.getWeaponProperties(partInterface)
            total += AllBinary.getWeaponPropertiesCost(this, weaponProperties)
            finally
                index -= Int32(1)
            end
            end
        end
        return total
end


function getDowngradeCost(this::RTSLayerUtil, rtsLayer)
        local partInterfaceArray = AllBinary.getPartInterfaceArray(rtsLayer)
        local size::Int32 = jArrayLength(partInterfaceArray)
        local downgradeCost::Int32 = Int32(0)
        local partInterface = nothing
        local weaponProperties = nothing
        local downgradeWeaponCost::Int32 = Int32(0)
        local currentWeaponCost::Int32 = Int32(0)
        let
            local index::Int32 = size - Int32(1)
            while index >= Int32(0)
            try
            partInterface = (partInterfaceArray[index + 1])
            weaponProperties = AllBinary.getWeaponProperties(partInterface)
            downgradeWeaponCost = AllBinary.getWeaponPropertiesCost(this, AllBinary.createWeaponProperties(this, weaponProperties, AllBinary.getLevel(rtsLayer) - Int32(1), AllBinary.getLevel(rtsLayer)))
            currentWeaponCost = AllBinary.getWeaponPropertiesCost(this, weaponProperties)
            downgradeCost += (currentWeaponCost - downgradeWeaponCost)
            finally
                index -= Int32(1)
            end
            end
        end
        downgradeCost = downgradeCost * Int32(9) ÷ Int32(10)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(newStringMaker(), "Total Cost: "), downgradeCost)), this, "getDowngradeCost")
        return downgradeCost
end


function getUpgradeCost(this::RTSLayerUtil, rtsLayer)
        local upgradeCost::Int32 = Int32(0)
        local partInterfaceArray = AllBinary.getPartInterfaceArray(rtsLayer)
        local size::Int32 = jArrayLength(partInterfaceArray)
        local partInterface = nothing
        local weaponProperties = nothing
        local upgradedWeaponCost::Int32 = Int32(0)
        local currentWeaponCost::Int32 = Int32(0)
        let
            local index::Int32 = size - Int32(1)
            while index >= Int32(0)
            try
            partInterface = (partInterfaceArray[index + 1])
            weaponProperties = AllBinary.getWeaponProperties(partInterface)
            upgradedWeaponCost = AllBinary.getWeaponPropertiesCost(this, AllBinary.createWeaponProperties(this, weaponProperties, AllBinary.getLevel(rtsLayer) + Int32(1), AllBinary.getLevel(rtsLayer)))
            currentWeaponCost = AllBinary.getWeaponPropertiesCost(this, weaponProperties)
            upgradeCost += (upgradedWeaponCost - currentWeaponCost)
            finally
                index -= Int32(1)
            end
            end
        end
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(newStringMaker(), "Total Cost: "), upgradeCost)), this, "getUpgradeCost")
        return upgradeCost
end


function destroyAndClear(this::RTSLayerUtil, list)
        local rtsLayer = nothing
        let
            local index::Int32 = AllBinary.size(list) - Int32(1)
            while index >= Int32(0)
            try
            rtsLayer = (AllBinary.get(list, index))
            AllBinary.setDestroyed(rtsLayer, true)
            finally
                index -= Int32(1)
            end
            end
        end
        AllBinary.clear(list)
        nothing
end


function createFakeRTSLayerHashtable(this::RTSLayerUtil, baseRaceTrackGeographicMap)
        local hashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
        local layerManager = newFakeLayerManager(staticGet_NONE(GameInfo))
        AllBinary.setGeographicMapInterface(layerManager, Any[baseRaceTrackGeographicMap])
        AllBinary.put(hashtable, staticGet_ID(AllBinaryGameLayerManager), layerManager)
        AllBinary.put(hashtable, AllBinary.getInstance(DirectionFactory).NAME, AllBinary.getInstance(DirectionFactory).LEFT)
        AllBinary.put(hashtable, this.groupCommonFactory.ID, AllBinary.getInstance(BasicGroupFactory).NONE_ARRAY)
        return hashtable
end

