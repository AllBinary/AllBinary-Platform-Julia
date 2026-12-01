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
# package org.allbinary.game.input.form

mutable struct PrimaryWaypointHelper <: JObject
    waypointLayer::Any
    PrimaryWaypointHelper() = new()
end

const PrimaryWaypointHelper_instanceValue = Ref{Any}(nothing)
const PrimaryWaypointHelper_instanceSet = Ref(false)
function staticGet_instance(::Type{PrimaryWaypointHelper})
    if !PrimaryWaypointHelper_instanceSet[]
        PrimaryWaypointHelper_instanceSet[] = true
        PrimaryWaypointHelper_instanceValue[] = newPrimaryWaypointHelper()
    end
    PrimaryWaypointHelper_instanceValue[]
end
function staticSet_instance(::Type{PrimaryWaypointHelper}, value)
    PrimaryWaypointHelper_instanceSet[] = true
    PrimaryWaypointHelper_instanceValue[] = value
end

function initFieldsPrimaryWaypointHelper(this::PrimaryWaypointHelper)
    this.waypointLayer = nothing
    this.waypointLayer = staticGet_NULL_PATH_FINDING_LAYER(NullPathFindingLayer)
    nothing
end


function getInstance(::Type{PrimaryWaypointHelper})
        return staticGet_instance(PrimaryWaypointHelper)
end


function initPrimaryWaypointHelper(this::PrimaryWaypointHelper)
        initFieldsPrimaryWaypointHelper(this)
        nothing
        nothing
end

function newPrimaryWaypointHelper()
    this = PrimaryWaypointHelper()
    initPrimaryWaypointHelper(this)
    this
end


function getWaypointLayer(this::PrimaryWaypointHelper)
        return this.waypointLayer
end


function setWaypointLayer(this::PrimaryWaypointHelper, waypointLayer)
        this.waypointLayer = waypointLayer
        nothing
end

