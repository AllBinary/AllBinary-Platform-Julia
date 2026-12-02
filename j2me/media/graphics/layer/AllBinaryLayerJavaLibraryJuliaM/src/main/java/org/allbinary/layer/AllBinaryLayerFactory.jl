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
# package org.allbinary.layer
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.view.ViewPosition
# java-interfaces AllBinaryLayerFactory AllBinaryLayerFactoryInterface

mutable struct AllBinaryLayerFactory <: JObject
    rectangle::Any
    AllBinaryLayerFactory() = new(nothing)
end


function initFieldsAllBinaryLayerFactory(this::AllBinaryLayerFactory)
    
    nothing
end


function initAllBinaryLayerFactory(this::AllBinaryLayerFactory, rectangle::jOverloadType(:Rectangle))
        initFieldsAllBinaryLayerFactory(this)
        this.rectangle = rectangle
        nothing
end

function newAllBinaryLayerFactory(rectangle::jOverloadType(:Rectangle))
    initializeJavaClass(AllBinaryLayerFactory)
    this = AllBinaryLayerFactory()
    initAllBinaryLayerFactory(this, rectangle)
    this
end


function getInstance(this::AllBinaryLayerFactory)
        return AllBinary.newAllBinaryLayer(AllBinary.getInstance(StringUtil).EMPTY_STRING, this.rectangle, AllBinary.getInstanceD(ViewPosition))
end

