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
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton

mutable struct CenterStaticViewPositionFactory <: JObject
    CenterStaticViewPositionFactory() = new()
end


function initFieldsCenterStaticViewPositionFactory(this::CenterStaticViewPositionFactory)
    nothing
end


function initCenterStaticViewPositionFactory(this::CenterStaticViewPositionFactory)
        initFieldsCenterStaticViewPositionFactory(this)
        nothing
        nothing
end

function newCenterStaticViewPositionFactory()
    initializeJavaClass(CenterStaticViewPositionFactory)
    this = CenterStaticViewPositionFactory()
    initCenterStaticViewPositionFactory(this)
    this
end


function getInstance(this::CenterStaticViewPositionFactory, z)
        local displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
        return AllBinary.newStaticViewPosition((AllBinary.getLastWidth(displayInfoSingleton) >> (1 % Int32)), (AllBinary.getLastHeight(displayInfoSingleton) >> (1 % Int32)), z)
end

