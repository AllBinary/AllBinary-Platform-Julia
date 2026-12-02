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
# package org.allbinary.graphics.opengles.shader

mutable struct LoadedShaderManager <: JObject
    LoadedShaderManager() = new()
end

const LoadedShaderManager_instanceValue = Ref{Any}(nothing)
const LoadedShaderManager_instanceSet = Ref(false)
function staticGet_instance(::Type{LoadedShaderManager})
    if !LoadedShaderManager_instanceSet[]
        LoadedShaderManager_instanceSet[] = true
        LoadedShaderManager_instanceValue[] = AllBinary.newShaderManager(-(1 % Int32), -(1 % Int32))
    end
    LoadedShaderManager_instanceValue[]
end
function staticSet_instance(::Type{LoadedShaderManager}, value)
    LoadedShaderManager_instanceSet[] = true
    LoadedShaderManager_instanceValue[] = value
end

function initFieldsLoadedShaderManager(this::LoadedShaderManager)
    nothing
end

function initLoadedShaderManager(this::LoadedShaderManager)
    initFieldsLoadedShaderManager(this)
end

function newLoadedShaderManager()
    this = LoadedShaderManager()
    initLoadedShaderManager(this)
    this
end


function getInstance(::Type{LoadedShaderManager})
        return staticGet_instance(LoadedShaderManager)
end

