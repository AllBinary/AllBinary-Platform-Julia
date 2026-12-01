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
# package org.allbinary.game.layer

# extends PlayerOwnedRTSLayers: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AdvancedPlayerOwnedRTSLayers <: JObject
    unitsList::Any
    waypointsList::Any
    buildingList::Any
    baseList::Any
    garrisonList::Any
    houseList::Any
    labList::Any
    factoryList::Any
    AdvancedPlayerOwnedRTSLayers() = new()
end


function initFieldsAdvancedPlayerOwnedRTSLayers(this::AdvancedPlayerOwnedRTSLayers)
    this.unitsList = nothing
    this.waypointsList = nothing
    this.buildingList = nothing
    this.baseList = nothing
    this.garrisonList = nothing
    this.houseList = nothing
    this.labList = nothing
    this.factoryList = nothing
    this.unitsList = newBasicArrayListD()
    this.waypointsList = newBasicArrayListD()
    this.buildingList = newBasicArrayListD()
    this.baseList = newBasicArrayListD()
    this.garrisonList = newBasicArrayListD()
    this.houseList = newBasicArrayListD()
    this.labList = newBasicArrayListD()
    this.factoryList = newBasicArrayListD()
    nothing
end

function initAdvancedPlayerOwnedRTSLayers(this::AdvancedPlayerOwnedRTSLayers)
    initPlayerOwnedRTSLayers(this)
    initFieldsAdvancedPlayerOwnedRTSLayers(this)
end

function newAdvancedPlayerOwnedRTSLayers()
    this = AdvancedPlayerOwnedRTSLayers()
    initAdvancedPlayerOwnedRTSLayers(this)
    this
end


function addUnit(this::AdvancedPlayerOwnedRTSLayers, rtsLayer)
        AllBinary.add(this.unitsList, rtsLayer)
        AllBinary.add(this.rtsLayerList, rtsLayer)
        nothing
end


function addWaypoint(this::AdvancedPlayerOwnedRTSLayers, rtsLayer)
        AllBinary.add(this.waypointsList, rtsLayer)
        AllBinary.add(this.rtsLayerList, rtsLayer)
        nothing
end


function addBase(this::AdvancedPlayerOwnedRTSLayers, rtsLayer)
        AllBinary.add(this.baseList, rtsLayer)
        AllBinary.add(this.buildingList, rtsLayer)
        AllBinary.add(this.rtsLayerList, rtsLayer)
        nothing
end


function addGarrison(this::AdvancedPlayerOwnedRTSLayers, rtsLayer)
        AllBinary.add(this.garrisonList, rtsLayer)
        AllBinary.add(this.buildingList, rtsLayer)
        AllBinary.add(this.rtsLayerList, rtsLayer)
        nothing
end


function addHouse(this::AdvancedPlayerOwnedRTSLayers, rtsLayer)
        AllBinary.add(this.houseList, rtsLayer)
        AllBinary.add(this.buildingList, rtsLayer)
        AllBinary.add(this.rtsLayerList, rtsLayer)
        nothing
end


function addLab(this::AdvancedPlayerOwnedRTSLayers, rtsLayer)
        AllBinary.add(this.labList, rtsLayer)
        AllBinary.add(this.buildingList, rtsLayer)
        AllBinary.add(this.rtsLayerList, rtsLayer)
        nothing
end


function addFactory(this::AdvancedPlayerOwnedRTSLayers, rtsLayer)
        AllBinary.add(this.factoryList, rtsLayer)
        AllBinary.add(this.buildingList, rtsLayer)
        AllBinary.add(this.rtsLayerList, rtsLayer)
        nothing
end


function removeUnit(this::AdvancedPlayerOwnedRTSLayers, gameLayer)
        AllBinary.remove(this.unitsList, gameLayer)
        AllBinary.remove(this.rtsLayerList, gameLayer)
        nothing
end


function removeWaypoint(this::AdvancedPlayerOwnedRTSLayers, gameLayer)
        AllBinary.remove(this.waypointsList, gameLayer)
        AllBinary.remove(this.rtsLayerList, gameLayer)
        nothing
end


function getUnitsList(this::AdvancedPlayerOwnedRTSLayers)
        return this.unitsList
end


function getWaypointsList(this::AdvancedPlayerOwnedRTSLayers)
        return this.waypointsList
end


function getBaseList(this::AdvancedPlayerOwnedRTSLayers)
        return this.baseList
end


function getGarrisonList(this::AdvancedPlayerOwnedRTSLayers)
        return this.garrisonList
end


function getHouseList(this::AdvancedPlayerOwnedRTSLayers)
        return this.houseList
end


function getLabList(this::AdvancedPlayerOwnedRTSLayers)
        return this.labList
end


function getFactoryList(this::AdvancedPlayerOwnedRTSLayers)
        return this.factoryList
end


function getTotalBuildings(this::AdvancedPlayerOwnedRTSLayers)
        return AllBinary.size(this.baseList) + AllBinary.size(this.garrisonList) + AllBinary.size(this.houseList) + AllBinary.size(this.labList) + AllBinary.size(this.factoryList)
end


function removeBuilding(this::AdvancedPlayerOwnedRTSLayers, layerInterface)
        AllBinary.add(this.buildingList, layerInterface)
        if AllBinary.remove(AllBinary.getBaseList(this), layerInterface)
            AllBinary.remove(this.rtsLayerList, layerInterface)
        elseif AllBinary.remove(AllBinary.getFactoryList(this), layerInterface)
            AllBinary.remove(this.rtsLayerList, layerInterface)
        elseif AllBinary.remove(AllBinary.getGarrisonList(this), layerInterface)
            AllBinary.remove(this.rtsLayerList, layerInterface)
        elseif AllBinary.remove(AllBinary.getLabList(this), layerInterface)
            AllBinary.remove(this.rtsLayerList, layerInterface)
        elseif AllBinary.remove(AllBinary.getHouseList(this), layerInterface)
            AllBinary.remove(this.rtsLayerList, layerInterface)
        end
        nothing
end


function toString(this::AdvancedPlayerOwnedRTSLayers)
        local stringBuffer = newStringMaker()
        AllBinary.append(stringBuffer, AllBinary.toString(this))
        AllBinary.append(stringBuffer, " Bases: ")
        AllBinary.appendint(stringBuffer, AllBinary.size(AllBinary.getBaseList(this)))
        AllBinary.append(stringBuffer, " Factory: ")
        AllBinary.appendint(stringBuffer, AllBinary.size(AllBinary.getFactoryList(this)))
        AllBinary.append(stringBuffer, " Garrison: ")
        AllBinary.appendint(stringBuffer, AllBinary.size(AllBinary.getGarrisonList(this)))
        AllBinary.append(stringBuffer, " Labs: ")
        AllBinary.appendint(stringBuffer, AllBinary.size(AllBinary.getLabList(this)))
        AllBinary.append(stringBuffer, " Houses: ")
        AllBinary.appendint(stringBuffer, AllBinary.size(AllBinary.getHouseList(this)))
        AllBinary.append(stringBuffer, " Waypoints: ")
        AllBinary.appendint(stringBuffer, AllBinary.size(AllBinary.getWaypointsList(this)))
        AllBinary.append(stringBuffer, " Units: ")
        AllBinary.appendint(stringBuffer, AllBinary.size(AllBinary.getUnitsList(this)))
        return AllBinary.toString(stringBuffer)
end


function getBuildingList(this::AdvancedPlayerOwnedRTSLayers)
        return this.buildingList
end

