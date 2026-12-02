#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type

mutable struct LogConfigTypeFactory <: JObject
    NO_DESCRIPTION::Any
    OS::Any
    FACTORYERROR::Any
    LogConfigTypeFactory() = new(nothing, nothing, nothing)
end

const LogConfigTypeFactory_instanceValue = Ref{Any}(nothing)
const LogConfigTypeFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{LogConfigTypeFactory})
    if !LogConfigTypeFactory_instanceSet[]
        LogConfigTypeFactory_instanceSet[] = true
        LogConfigTypeFactory_instanceValue[] = AllBinary.newLogConfigTypeFactory()
    end
    LogConfigTypeFactory_instanceValue[]
end
function staticSet_instance(::Type{LogConfigTypeFactory}, value)
    LogConfigTypeFactory_instanceSet[] = true
    LogConfigTypeFactory_instanceValue[] = value
end

function initFieldsLogConfigTypeFactory(this::LogConfigTypeFactory)
    this.NO_DESCRIPTION = "No Description"
    this.OS = AllBinary.newLogConfigType("Operating System", this.NO_DESCRIPTION)
    this.FACTORYERROR = AllBinary.newLogConfigType("Factory Error", this.NO_DESCRIPTION)
    nothing
end


function getInstance(::Type{LogConfigTypeFactory})
        return staticGet_instance(LogConfigTypeFactory)
end


function initLogConfigTypeFactory(this::LogConfigTypeFactory)
        initFieldsLogConfigTypeFactory(this)
        AllBinary.add(staticGet_LOGGING(LogConfigTypes), this.OS)
        AllBinary.add(staticGet_LOGGING(LogConfigTypes), this.FACTORYERROR)
        nothing
end

function newLogConfigTypeFactory()
    initializeJavaClass(LogConfigTypeFactory)
    this = LogConfigTypeFactory()
    initLogConfigTypeFactory(this)
    this
end

