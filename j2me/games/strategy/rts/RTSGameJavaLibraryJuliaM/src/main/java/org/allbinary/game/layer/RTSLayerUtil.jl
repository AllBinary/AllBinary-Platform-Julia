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
# java-import org.allbinary.game.identification.GroupCommonFactory
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.direction.DirectionFactory
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.game.combat.weapon.WeaponProperties
# java-import org.allbinary.game.identification.BasicGroupFactory
# java-import org.allbinary.game.part.PartInterface
# java-import org.allbinary.game.part.weapon.BasicWeaponPart
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap
# java-import org.allbinary.util.ABHashtable

mutable struct RTSLayerUtil <: JObject
    logUtil::Any
    groupCommonFactory_pRTSLayerUtil::Any
    MAX_RELOAD_TIME_pRTSLayerUtil::Int64
    RTSLayerUtil() = new(nothing, nothing, Int64(0))
end

const RTSLayerUtil_instanceValue = Ref{Any}(nothing)
const RTSLayerUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{RTSLayerUtil})
    if !RTSLayerUtil_instanceSet[]
        RTSLayerUtil_instanceSet[] = true
        RTSLayerUtil_instanceValue[] = AllBinary.newRTSLayerUtil()
    end
    RTSLayerUtil_instanceValue[]
end
function staticSet_instance(::Type{RTSLayerUtil}, value)
    RTSLayerUtil_instanceSet[] = true
    RTSLayerUtil_instanceValue[] = value
end

function initFieldsRTSLayerUtil(this::RTSLayerUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.groupCommonFactory_pRTSLayerUtil = AllBinary.getInstance(GroupCommonFactory)
    this.MAX_RELOAD_TIME_pRTSLayerUtil = jDivide(jNarrow(Int64, staticGet_MAX_VALUE(Integer)), Int64(100000))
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


function createWeaponProperties(this::RTSLayerUtil, weaponProperties::jOverloadType(:WeaponProperties), currentLevel, lastLevel)
        local reloadTime::Int64 = AllBinary.getReloadTime(weaponProperties)
        if lastLevel > currentLevel
            reloadTime = reloadTime + Int64(50)
        elseif lastLevel < currentLevel
            reloadTime = reloadTime - Int64(50)
        end
        local newWeaponProperties = AllBinary.newWeaponProperties(reloadTime, AllBinary.getTargetingTime(weaponProperties), AllBinary.getUnscaled(AllBinary.getSpeed(weaponProperties)), jDivide(AllBinary.getDamage(weaponProperties), lastLevel) * currentLevel, AllBinary.getDissipation(weaponProperties))
        return newWeaponProperties
end


function downgrade(this::RTSLayerUtil, rtsLayer::jOverloadType(:RTSLayer))
        AllBinary.setLevel(rtsLayer, AllBinary.getLevel(rtsLayer) - (1 % Int32))
        local partInterfaceArray = AllBinary.getPartInterfaceArray(rtsLayer)
        local size::Int32 = jArrayLength(partInterfaceArray)
        local partInterface = nothing
        let
            local index::Int32 = size
            while (index -= Int32(1)) >= (0 % Int32)
            try
            partInterface = (partInterfaceArray[index + 1])
            AllBinary.setWeaponProperties(partInterface, AllBinary.createWeaponProperties(this, AllBinary.getWeaponProperties(partInterface), AllBinary.getLevel(rtsLayer), jAdd(AllBinary.getLevel(rtsLayer), (1 % Int32))))
            finally
            end
            end
        end
        AllBinary.select(rtsLayer)
        nothing
end


function upgrade(this::RTSLayerUtil, rtsLayer::jOverloadType(:RTSLayer))
        AllBinary.setLevel(rtsLayer, jAdd(AllBinary.getLevel(rtsLayer), (1 % Int32)))
        local partInterfaceArray = AllBinary.getPartInterfaceArray(rtsLayer)
        local size::Int32 = jArrayLength(partInterfaceArray)
        local partInterface = nothing
        let
            local index::Int32 = size
            while (index -= Int32(1)) >= (0 % Int32)
            try
            partInterface = (partInterfaceArray[index + 1])
            AllBinary.setWeaponProperties(partInterface, AllBinary.createWeaponProperties(this, AllBinary.getWeaponProperties(partInterface), AllBinary.getLevel(rtsLayer), AllBinary.getLevel(rtsLayer) - (1 % Int32)))
            finally
            end
            end
        end
        AllBinary.select(rtsLayer)
        nothing
end


function getCostExponential(this::RTSLayerUtil, cost)
        return (jDivide((cost * cost * cost), (cost * Int64(1000))))
end


function getWeaponPropertiesCost(this::RTSLayerUtil, weaponProperties::jOverloadType(:WeaponProperties))
        local cost::Int64 = (jAdd(jAdd(AllBinary.getDamage(weaponProperties), AllBinary.getRange(weaponProperties)), ((jDivide(this.MAX_RELOAD_TIME_pRTSLayerUtil, AllBinary.getReloadTime(weaponProperties))) >> (1 % Int32))))
        cost = AllBinary.getCostExponential(this, cost)
        return jNarrow(Int32, cost)
end


function getCost(this::RTSLayerUtil, rtsLayer::jOverloadType(:RTSLayer))
        local total::Int32 = (0 % Int32)
        local partInterfaceArray = AllBinary.getPartInterfaceArray(rtsLayer)
        local size::Int32 = jArrayLength(partInterfaceArray)
        local partInterface = nothing
        local weaponProperties = nothing
        let
            local index::Int32 = size - (1 % Int32)
            while index >= (0 % Int32)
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


function getDowngradeCost(this::RTSLayerUtil, rtsLayer::jOverloadType(:RTSLayer))
        local partInterfaceArray = AllBinary.getPartInterfaceArray(rtsLayer)
        local size::Int32 = jArrayLength(partInterfaceArray)
        local downgradeCost::Int32 = (0 % Int32)
        local partInterface = nothing
        local weaponProperties = nothing
        local downgradeWeaponCost::Int32 = Int32(0)
        local currentWeaponCost::Int32 = Int32(0)
        let
            local index::Int32 = size - (1 % Int32)
            while index >= (0 % Int32)
            try
            partInterface = (partInterfaceArray[index + 1])
            weaponProperties = AllBinary.getWeaponProperties(partInterface)
            downgradeWeaponCost = AllBinary.getWeaponPropertiesCost(this, AllBinary.createWeaponProperties(this, weaponProperties, AllBinary.getLevel(rtsLayer) - (1 % Int32), AllBinary.getLevel(rtsLayer)))
            currentWeaponCost = AllBinary.getWeaponPropertiesCost(this, weaponProperties)
            downgradeCost += (currentWeaponCost - downgradeWeaponCost)
            finally
                index -= Int32(1)
            end
            end
        end
        downgradeCost = jDivide(downgradeCost * (9 % Int32), (10 % Int32))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), "Total Cost: "), downgradeCost)), this, "getDowngradeCost")
        return downgradeCost
end


function getUpgradeCost(this::RTSLayerUtil, rtsLayer::jOverloadType(:RTSLayer))
        local upgradeCost::Int32 = (0 % Int32)
        local partInterfaceArray = AllBinary.getPartInterfaceArray(rtsLayer)
        local size::Int32 = jArrayLength(partInterfaceArray)
        local partInterface = nothing
        local weaponProperties = nothing
        local upgradedWeaponCost::Int32 = Int32(0)
        local currentWeaponCost::Int32 = Int32(0)
        let
            local index::Int32 = size - (1 % Int32)
            while index >= (0 % Int32)
            try
            partInterface = (partInterfaceArray[index + 1])
            weaponProperties = AllBinary.getWeaponProperties(partInterface)
            upgradedWeaponCost = AllBinary.getWeaponPropertiesCost(this, AllBinary.createWeaponProperties(this, weaponProperties, jAdd(AllBinary.getLevel(rtsLayer), (1 % Int32)), AllBinary.getLevel(rtsLayer)))
            currentWeaponCost = AllBinary.getWeaponPropertiesCost(this, weaponProperties)
            upgradeCost += (upgradedWeaponCost - currentWeaponCost)
            finally
                index -= Int32(1)
            end
            end
        end
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), "Total Cost: "), upgradeCost)), this, "getUpgradeCost")
        return upgradeCost
end


function destroyAndClear(this::RTSLayerUtil, list::jOverloadType(:BasicArrayList))
        local rtsLayer = nothing
        let
            local index::Int32 = AllBinary.size(list) - (1 % Int32)
            while index >= (0 % Int32)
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


function createFakeRTSLayerHashtable(this::RTSLayerUtil, baseRaceTrackGeographicMap::jOverloadType(:BaseRaceTrackGeographicMap))
        local hashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
        local layerManager = AllBinary.newFakeLayerManager(staticGet_NONE(GameInfo))
        AllBinary.setGeographicMapInterface(layerManager, Any[baseRaceTrackGeographicMap])
        AllBinary.put(hashtable, staticGet_ID(AllBinaryGameLayerManager), layerManager)
        AllBinary.put(hashtable, AllBinary.getInstance(DirectionFactory).NAME, AllBinary.getInstance(DirectionFactory).LEFT)
        AllBinary.put(hashtable, this.groupCommonFactory_pRTSLayerUtil.ID, AllBinary.getInstance(BasicGroupFactory).NONE_ARRAY)
        return hashtable
end

