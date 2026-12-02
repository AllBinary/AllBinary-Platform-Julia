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

mutable struct FormType <: JObject
    name::Any
    FormType() = new(nothing)
end


function initFieldsFormType(this::FormType)
    
    nothing
end


function initFormType(this::FormType, name)
        initFieldsFormType(this)
        this.name = name
        nothing
end

function newFormType(name)
    initializeJavaClass(FormType)
    this = FormType()
    initFormType(this, name)
    this
end


function toString(this::FormType)
        return this.name
end

