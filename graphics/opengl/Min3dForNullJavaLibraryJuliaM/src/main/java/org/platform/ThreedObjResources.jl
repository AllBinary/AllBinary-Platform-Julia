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
# package org.platform
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.util.ABHashtable

mutable struct ThreedObjResources <: JObject
    hashtable::Any
    ThreedObjResources() = new(nothing)
end

const ThreedObjResources_instanceValue = Ref{Any}(nothing)
const ThreedObjResources_instanceSet = Ref(false)
function staticGet_instance(::Type{ThreedObjResources})
    if !ThreedObjResources_instanceSet[]
        ThreedObjResources_instanceSet[] = true
        ThreedObjResources_instanceValue[] = AllBinary.newThreedObjResources()
    end
    ThreedObjResources_instanceValue[]
end
function staticSet_instance(::Type{ThreedObjResources}, value)
    ThreedObjResources_instanceSet[] = true
    ThreedObjResources_instanceValue[] = value
end

function initFieldsThreedObjResources(this::ThreedObjResources)
    this.hashtable = AllBinary.createHashtable(AllBinary.getInstance(StdUtil))
    nothing
end

function initThreedObjResources(this::ThreedObjResources)
    initFieldsThreedObjResources(this)
end

function newThreedObjResources()
    this = ThreedObjResources()
    initThreedObjResources(this)
    this
end


function getInstance(::Type{ThreedObjResources})
        return staticGet_instance(ThreedObjResources)
end


function get(this::ThreedObjResources, resourceName)
        local resourceName2 = (AllBinary.get(this.hashtable, resourceName))
        if resourceName2 != nothing
            return resourceName2
        end
        return resourceName
end

