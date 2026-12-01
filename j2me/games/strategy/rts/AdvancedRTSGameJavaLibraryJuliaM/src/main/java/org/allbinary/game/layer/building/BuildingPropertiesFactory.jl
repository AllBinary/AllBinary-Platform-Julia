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

mutable struct BuildingPropertiesFactory <: JObject
    damageFloatersPaintableInterface::Any
    BuildingPropertiesFactory() = new()
end

const BuildingPropertiesFactory_instanceValue = Ref{Any}(nothing)
const BuildingPropertiesFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{BuildingPropertiesFactory})
    if !BuildingPropertiesFactory_instanceSet[]
        BuildingPropertiesFactory_instanceSet[] = true
        BuildingPropertiesFactory_instanceValue[] = newBuildingPropertiesFactory()
    end
    BuildingPropertiesFactory_instanceValue[]
end
function staticSet_instance(::Type{BuildingPropertiesFactory}, value)
    BuildingPropertiesFactory_instanceSet[] = true
    BuildingPropertiesFactory_instanceValue[] = value
end

function initFieldsBuildingPropertiesFactory(this::BuildingPropertiesFactory)
    this.damageFloatersPaintableInterface = nothing
    this.damageFloatersPaintableInterface = AllBinary.getInstance(NullPaintable)
    nothing
end

function initBuildingPropertiesFactory(this::BuildingPropertiesFactory)
    initFieldsBuildingPropertiesFactory(this)
end

function newBuildingPropertiesFactory()
    this = BuildingPropertiesFactory()
    initBuildingPropertiesFactory(this)
    this
end


function getInstance(::Type{BuildingPropertiesFactory})
        return staticGet_instance(BuildingPropertiesFactory)
end


function getEfficiencyPerLevel(this::BuildingPropertiesFactory, buildingLayer)
        return Int32(10000) ÷ AllBinary.getMaxLevel(buildingLayer) + Int32(10000) % AllBinary.getMaxLevel(buildingLayer)
end


function getDamageFloaters(this::BuildingPropertiesFactory, buildingLayer)
        local damageFloaters = AllBinary.getInstance(DamageFloaters)
        if AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(GameFeatureFactory).DAMAGE_FLOATERS)
            damageFloaters = newPtsDamageFloaters(buildingLayer)
            this.damageFloatersPaintableInterface = damageFloaters
        else
            damageFloaters = newDamageFloaters()
        end
        return damageFloaters
end


function getHealthBar(this::BuildingPropertiesFactory, buildingLayer)
        local healthBar = AllBinary.getInstance(NullPaintable)
        if AllBinary.isFeature(AllBinary.getInstance(Features), AllBinary.getInstance(GameFeatureFactory).HEALTH_BARS)
            healthBar = newHealthBar(buildingLayer, AllBinary.getHealthInterface(buildingLayer), newHealthBarTwodAnimation((buildingLayer), AllBinary.getInstance(BasicHudFactory).BOTTOMLEFT), -Int32(1))
        end
        return healthBar
end


function getHashtable(this::BuildingPropertiesFactory)
        return AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
end


function getTrackingEvent(this::BuildingPropertiesFactory, buildingLayer)
        return newTrackingEvent(buildingLayer)
end

