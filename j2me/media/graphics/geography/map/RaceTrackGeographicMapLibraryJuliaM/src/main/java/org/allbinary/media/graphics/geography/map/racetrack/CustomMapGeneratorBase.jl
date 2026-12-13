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
# package org.allbinary.media.graphics.geography.map.racetrack
# java-import org.allbinary.logic.NullUtil

mutable struct CustomMapGeneratorBase <: JObject
    CustomMapGeneratorBase() = new()
end


function initFieldsCustomMapGeneratorBase(this::CustomMapGeneratorBase)
    nothing
end

function initCustomMapGeneratorBase(this::CustomMapGeneratorBase)
    initFieldsCustomMapGeneratorBase(this)
end

function newCustomMapGeneratorBase()
    this = CustomMapGeneratorBase()
    initCustomMapGeneratorBase(this)
    this
end


function copyMapIntoCustomMap(this::CustomMapGeneratorBase)
        nothing
        nothing
end


function getCustomMapArray(this::CustomMapGeneratorBase)
        return AllBinary.getInstance(NullUtil).NULL_INT_ARRAY_ARRAY
end


function getCustomType(this::CustomMapGeneratorBase, column, row, currentType)
        return -(1 % Int32)
end

