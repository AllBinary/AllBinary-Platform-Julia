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
# package org.allbinary.game.layer.pickup
# java-import org.allbinary.logic.string.StringUtil

mutable struct PickedUpLayerTypeFactory <: JObject
    NONE::Any
    BEAM::Any
    MINE::Any
    PROJECTILE::Any
    ENHANCEMENT::Any
    MORPH::Any
    PART::Any
    HEAL::Any
    LIFE::Any
    POINTS::Any
    PickedUpLayerTypeFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const PickedUpLayerTypeFactory_instanceValue = Ref{Any}(nothing)
const PickedUpLayerTypeFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{PickedUpLayerTypeFactory})
    if !PickedUpLayerTypeFactory_instanceSet[]
        PickedUpLayerTypeFactory_instanceSet[] = true
        PickedUpLayerTypeFactory_instanceValue[] = AllBinary.newPickedUpLayerTypeFactory()
    end
    PickedUpLayerTypeFactory_instanceValue[]
end
function staticSet_instance(::Type{PickedUpLayerTypeFactory}, value)
    PickedUpLayerTypeFactory_instanceSet[] = true
    PickedUpLayerTypeFactory_instanceValue[] = value
end

function initFieldsPickedUpLayerTypeFactory(this::PickedUpLayerTypeFactory)
    this.NONE = AllBinary.newPickedUpLayerType(AllBinary.getInstance(StringUtil).NULL_STRING)
    this.BEAM = AllBinary.newPickedUpLayerType("BEAM")
    this.MINE = AllBinary.newPickedUpLayerType("MINE")
    this.PROJECTILE = AllBinary.newPickedUpLayerType("PROJECTILE")
    this.ENHANCEMENT = AllBinary.newPickedUpLayerType("Enhancement")
    this.MORPH = AllBinary.newPickedUpLayerType("Morph")
    this.PART = AllBinary.newPickedUpLayerType("Part")
    this.HEAL = AllBinary.newPickedUpLayerType("Heal")
    this.LIFE = AllBinary.newPickedUpLayerType("Life")
    this.POINTS = AllBinary.newPickedUpLayerType("Points")
    nothing
end

function initPickedUpLayerTypeFactory(this::PickedUpLayerTypeFactory)
    initFieldsPickedUpLayerTypeFactory(this)
end

function newPickedUpLayerTypeFactory()
    this = PickedUpLayerTypeFactory()
    initPickedUpLayerTypeFactory(this)
    this
end


function getInstance(::Type{PickedUpLayerTypeFactory})
        return staticGet_instance(PickedUpLayerTypeFactory)
end

