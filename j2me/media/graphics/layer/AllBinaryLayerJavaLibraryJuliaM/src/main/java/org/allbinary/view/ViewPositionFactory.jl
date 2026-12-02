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
# package org.allbinary.view
# java-interfaces ViewPositionFactory ViewPositionFactoryInterface

mutable struct ViewPositionFactory <: JObject
    ViewPositionFactory() = new()
end


function initFieldsViewPositionFactory(this::ViewPositionFactory)
    nothing
end

function initViewPositionFactory(this::ViewPositionFactory)
    initFieldsViewPositionFactory(this)
end

function newViewPositionFactory()
    this = ViewPositionFactory()
    initViewPositionFactory(this)
    this
end


function getInstance(this::ViewPositionFactory)
        return AllBinary.getInstanceD(ViewPosition)
end

