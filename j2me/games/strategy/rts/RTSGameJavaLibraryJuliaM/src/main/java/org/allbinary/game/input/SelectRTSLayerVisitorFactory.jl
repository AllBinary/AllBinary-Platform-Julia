#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.input
# java-import org.allbinary.logic.util.visitor.Visitor
# java-interfaces SelectRTSLayerVisitorFactory SelectRTSLayerVisitorFactoryInterface

mutable struct SelectRTSLayerVisitorFactory <: JObject
    SelectRTSLayerVisitorFactory() = new()
end

const SelectRTSLayerVisitorFactory_instanceValue = Ref{Any}(nothing)
const SelectRTSLayerVisitorFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{SelectRTSLayerVisitorFactory})
    if !SelectRTSLayerVisitorFactory_instanceSet[]
        SelectRTSLayerVisitorFactory_instanceSet[] = true
        SelectRTSLayerVisitorFactory_instanceValue[] = AllBinary.newSelectRTSLayerVisitorFactory()
    end
    SelectRTSLayerVisitorFactory_instanceValue[]
end
function staticSet_instance(::Type{SelectRTSLayerVisitorFactory}, value)
    SelectRTSLayerVisitorFactory_instanceSet[] = true
    SelectRTSLayerVisitorFactory_instanceValue[] = value
end

function initFieldsSelectRTSLayerVisitorFactory(this::SelectRTSLayerVisitorFactory)
    nothing
end


function getInstance(::Type{SelectRTSLayerVisitorFactory})
        return staticGet_instance(SelectRTSLayerVisitorFactory)
end


function initSelectRTSLayerVisitorFactory(this::SelectRTSLayerVisitorFactory)
        initFieldsSelectRTSLayerVisitorFactory(this)
        nothing
        nothing
end

function newSelectRTSLayerVisitorFactory()
    initializeJavaClass(SelectRTSLayerVisitorFactory)
    this = SelectRTSLayerVisitorFactory()
    initSelectRTSLayerVisitorFactory(this)
    this
end


function create(this::SelectRTSLayerVisitorFactory, selectedRTSLayersPlayerGameInput::jOverloadType(:SelectedRTSLayersPlayerGameInput))
        return AllBinary.newSelectRTSLayerVisitor()
end

