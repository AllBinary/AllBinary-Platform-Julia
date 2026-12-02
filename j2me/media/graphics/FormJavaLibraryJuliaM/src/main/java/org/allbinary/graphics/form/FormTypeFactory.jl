#=
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
=#
# Generated Code Do Not Modify
# package org.allbinary.graphics.form
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.logic.string.StringUtil

mutable struct FormTypeFactory <: JObject
    UNK::Any
    NULL_FORM_TYPE::Any
    TEMP_HORIZONTAL_FORM::Any
    HORIZONTAL_FORM::Any
    VERTICAL_CENTER_FORM::Any
    FormTypeFactory() = new(nothing, nothing, nothing, nothing, nothing)
end

const FormTypeFactory_instanceValue = Ref{Any}(nothing)
const FormTypeFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{FormTypeFactory})
    if !FormTypeFactory_instanceSet[]
        FormTypeFactory_instanceSet[] = true
        FormTypeFactory_instanceValue[] = AllBinary.newFormTypeFactory()
    end
    FormTypeFactory_instanceValue[]
end
function staticSet_instance(::Type{FormTypeFactory}, value)
    FormTypeFactory_instanceSet[] = true
    FormTypeFactory_instanceValue[] = value
end

function initFieldsFormTypeFactory(this::FormTypeFactory)
    this.UNK = "Unknown FormType"
    this.NULL_FORM_TYPE = AllBinary.newFormType(AllBinary.getInstance(StringUtil).NULL_STRING)
    this.TEMP_HORIZONTAL_FORM = AllBinary.newFormType("TempHorizontal")
    this.HORIZONTAL_FORM = AllBinary.newFormType("Horizontal")
    this.VERTICAL_CENTER_FORM = AllBinary.newFormType("Vertical")
    nothing
end

function initFormTypeFactory(this::FormTypeFactory)
    initFieldsFormTypeFactory(this)
end

function newFormTypeFactory()
    this = FormTypeFactory()
    initFormTypeFactory(this)
    this
end


function getInstance(::Type{FormTypeFactory})
        return staticGet_instance(FormTypeFactory)
end


function getFormType(this::FormTypeFactory)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        local formType = nothing
        if AllBinary.isPortrait(displayInfo)
            formType = this.VERTICAL_CENTER_FORM
        else
            formType = this.HORIZONTAL_FORM
        end
        return formType
end

