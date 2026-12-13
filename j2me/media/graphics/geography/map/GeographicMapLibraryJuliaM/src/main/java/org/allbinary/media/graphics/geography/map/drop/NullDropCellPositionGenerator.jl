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
# package org.allbinary.media.graphics.geography.map.drop

# extends BaseDropCellPositionGenerator: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NullDropCellPositionGenerator <: JObject
    NullDropCellPositionGenerator() = new()
end

const NullDropCellPositionGenerator_instanceValue = Ref{Any}(nothing)
const NullDropCellPositionGenerator_instanceSet = Ref(false)
function staticGet_instance(::Type{NullDropCellPositionGenerator})
    if !NullDropCellPositionGenerator_instanceSet[]
        NullDropCellPositionGenerator_instanceSet[] = true
        NullDropCellPositionGenerator_instanceValue[] = AllBinary.newNullDropCellPositionGenerator()
    end
    NullDropCellPositionGenerator_instanceValue[]
end
function staticSet_instance(::Type{NullDropCellPositionGenerator}, value)
    NullDropCellPositionGenerator_instanceSet[] = true
    NullDropCellPositionGenerator_instanceValue[] = value
end

function initFieldsNullDropCellPositionGenerator(this::NullDropCellPositionGenerator)
    nothing
end

function initNullDropCellPositionGenerator(this::NullDropCellPositionGenerator)
    jInitBase(:BaseDropCellPositionGenerator, this)
    initFieldsNullDropCellPositionGenerator(this)
end

function newNullDropCellPositionGenerator()
    this = NullDropCellPositionGenerator()
    initNullDropCellPositionGenerator(this)
    this
end


function getInstance(::Type{NullDropCellPositionGenerator})
        return staticGet_instance(NullDropCellPositionGenerator)
end

