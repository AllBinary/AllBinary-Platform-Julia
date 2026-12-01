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
# package org.allbinary.game.input

mutable struct SelectAdvancedRTSLayerVisitorFactory <: JObject
    SelectAdvancedRTSLayerVisitorFactory() = new()
end

const SelectAdvancedRTSLayerVisitorFactory_instanceValue = Ref{Any}(nothing)
const SelectAdvancedRTSLayerVisitorFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{SelectAdvancedRTSLayerVisitorFactory})
    if !SelectAdvancedRTSLayerVisitorFactory_instanceSet[]
        SelectAdvancedRTSLayerVisitorFactory_instanceSet[] = true
        SelectAdvancedRTSLayerVisitorFactory_instanceValue[] = newSelectAdvancedRTSLayerVisitorFactory()
    end
    SelectAdvancedRTSLayerVisitorFactory_instanceValue[]
end
function staticSet_instance(::Type{SelectAdvancedRTSLayerVisitorFactory}, value)
    SelectAdvancedRTSLayerVisitorFactory_instanceSet[] = true
    SelectAdvancedRTSLayerVisitorFactory_instanceValue[] = value
end

function initFieldsSelectAdvancedRTSLayerVisitorFactory(this::SelectAdvancedRTSLayerVisitorFactory)
    nothing
end


function getInstance(::Type{SelectAdvancedRTSLayerVisitorFactory})
        return staticGet_instance(SelectAdvancedRTSLayerVisitorFactory)
end


function initSelectAdvancedRTSLayerVisitorFactory(this::SelectAdvancedRTSLayerVisitorFactory)
        initFieldsSelectAdvancedRTSLayerVisitorFactory(this)
        nothing
        nothing
end

function newSelectAdvancedRTSLayerVisitorFactory()
    this = SelectAdvancedRTSLayerVisitorFactory()
    initSelectAdvancedRTSLayerVisitorFactory(this)
    this
end


function create(this::SelectAdvancedRTSLayerVisitorFactory, selectedRTSLayersPlayerGameInput)
        return newSelectAdvancedRTSLayerVisitor(selectedRTSLayersPlayerGameInput)
end

