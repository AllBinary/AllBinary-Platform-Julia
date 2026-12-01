#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot  
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

mutable struct AdvancedRTSLayerUtil <: JObject
    AdvancedRTSLayerUtil() = new()
end

const AdvancedRTSLayerUtil_instanceValue = Ref{Any}(nothing)
const AdvancedRTSLayerUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{AdvancedRTSLayerUtil})
    if !AdvancedRTSLayerUtil_instanceSet[]
        AdvancedRTSLayerUtil_instanceSet[] = true
        AdvancedRTSLayerUtil_instanceValue[] = newAdvancedRTSLayerUtil()
    end
    AdvancedRTSLayerUtil_instanceValue[]
end
function staticSet_instance(::Type{AdvancedRTSLayerUtil}, value)
    AdvancedRTSLayerUtil_instanceSet[] = true
    AdvancedRTSLayerUtil_instanceValue[] = value
end

function initFieldsAdvancedRTSLayerUtil(this::AdvancedRTSLayerUtil)
    nothing
end

function initAdvancedRTSLayerUtil(this::AdvancedRTSLayerUtil)
    initFieldsAdvancedRTSLayerUtil(this)
end

function newAdvancedRTSLayerUtil()
    this = AdvancedRTSLayerUtil()
    initAdvancedRTSLayerUtil(this)
    this
end


function getInstance(::Type{AdvancedRTSLayerUtil})
        return staticGet_instance(AdvancedRTSLayerUtil)
end


function createFakeRTSLayerHashtable(this::AdvancedRTSLayerUtil, baseRaceTrackGeographicMap)
        local hashtable = AllBinary.createFakeRTSLayerHashtable(AllBinary.getInstance(RTSLayerUtil), baseRaceTrackGeographicMap)
        AllBinary.put(hashtable, staticGet_ID(WorkWaypoint), AllBinary.getAt(AllBinary.getInstance(SmallIntegerSingletonFactory), Int32(50)))
        return hashtable
end

