#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.building

# extends BuildingPropertiesFactory: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SimulatedBuildingPropertiesFactory <: JObject
    SimulatedBuildingPropertiesFactory() = new()
end

const SimulatedBuildingPropertiesFactory_instanceCValue = Ref{Any}(nothing)
const SimulatedBuildingPropertiesFactory_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{SimulatedBuildingPropertiesFactory})
    if !SimulatedBuildingPropertiesFactory_instanceCSet[]
        SimulatedBuildingPropertiesFactory_instanceCSet[] = true
        SimulatedBuildingPropertiesFactory_instanceCValue[] = newSimulatedBuildingPropertiesFactory()
    end
    SimulatedBuildingPropertiesFactory_instanceCValue[]
end
function staticSet_instanceC(::Type{SimulatedBuildingPropertiesFactory}, value)
    SimulatedBuildingPropertiesFactory_instanceCSet[] = true
    SimulatedBuildingPropertiesFactory_instanceCValue[] = value
end

function initFieldsSimulatedBuildingPropertiesFactory(this::SimulatedBuildingPropertiesFactory)
    nothing
end

function initSimulatedBuildingPropertiesFactory(this::SimulatedBuildingPropertiesFactory)
    initBuildingPropertiesFactory(this)
    initFieldsSimulatedBuildingPropertiesFactory(this)
end

function newSimulatedBuildingPropertiesFactory()
    this = SimulatedBuildingPropertiesFactory()
    initSimulatedBuildingPropertiesFactory(this)
    this
end


function getInstance(::Type{SimulatedBuildingPropertiesFactory})
        return staticGet_instanceC(SimulatedBuildingPropertiesFactory)
end


function getEfficiencyPerLevel(this::SimulatedBuildingPropertiesFactory, buildingLayer)
        return Int32(0)
end


function getDamageFloaters(this::SimulatedBuildingPropertiesFactory, buildingLayer)
        local damageFloaters = AllBinary.getInstance(DamageFloaters)
        this.damageFloatersPaintableInterface = damageFloaters
        return damageFloaters
end


function getHealthBar(this::SimulatedBuildingPropertiesFactory, buildingLayer)
        return AllBinary.getInstance(NullPaintable)
end


function getHashtable(this::SimulatedBuildingPropertiesFactory)
        return AllBinary.getInstance(StdUtil).NULL_TABLE
end


function getTrackingEvent(this::SimulatedBuildingPropertiesFactory, buildingLayer)
        return newTrackingEvent(AllBinary.getInstance(TrackingEventHandler))
end

