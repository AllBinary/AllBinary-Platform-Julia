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
# package org.allbinary.media.graphics.geography.map

mutable struct GeographicMapCellHistoryProgressBase <: JObject
    GeographicMapCellHistoryProgressBase() = new()
end

const GeographicMapCellHistoryProgressBase_instanceValue = Ref{Any}(nothing)
const GeographicMapCellHistoryProgressBase_instanceSet = Ref(false)
function staticGet_instance(::Type{GeographicMapCellHistoryProgressBase})
    if !GeographicMapCellHistoryProgressBase_instanceSet[]
        GeographicMapCellHistoryProgressBase_instanceSet[] = true
        GeographicMapCellHistoryProgressBase_instanceValue[] = AllBinary.newGeographicMapCellHistoryProgressBase()
    end
    GeographicMapCellHistoryProgressBase_instanceValue[]
end
function staticSet_instance(::Type{GeographicMapCellHistoryProgressBase}, value)
    GeographicMapCellHistoryProgressBase_instanceSet[] = true
    GeographicMapCellHistoryProgressBase_instanceValue[] = value
end

function initFieldsGeographicMapCellHistoryProgressBase(this::GeographicMapCellHistoryProgressBase)
    nothing
end


function getInstance(::Type{GeographicMapCellHistoryProgressBase})
        return staticGet_instance(GeographicMapCellHistoryProgressBase)
end


function initGeographicMapCellHistoryProgressBase(this::GeographicMapCellHistoryProgressBase)
        initFieldsGeographicMapCellHistoryProgressBase(this)
        nothing
        nothing
end

function newGeographicMapCellHistoryProgressBase()
    initializeJavaClass(GeographicMapCellHistoryProgressBase)
    this = GeographicMapCellHistoryProgressBase()
    initGeographicMapCellHistoryProgressBase(this)
    this
end


function init(this::GeographicMapCellHistoryProgressBase)
        throw(jNewException("RuntimeException", ""))
        nothing
end


function isAnyProgress(this::GeographicMapCellHistoryProgressBase)
        throw(jNewException("RuntimeException", ""))
end

