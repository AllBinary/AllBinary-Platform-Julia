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
# package org.allbinary.game.configuration.feature

mutable struct InputFeatureFactory <: JObject
    REMOVE_DUPLICATE_KEY_PRESSES::Any
    INPUT_MAPPING::Any
    MULTI_KEY_PRESS::Any
    SINGLE_KEY_REPEAT_PRESS::Any
    SINGLE_KEY_PRESS::Any
    InputFeatureFactory() = new(nothing, nothing, nothing, nothing, nothing)
end

const InputFeatureFactory_instanceValue = Ref{Any}(nothing)
const InputFeatureFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{InputFeatureFactory})
    if !InputFeatureFactory_instanceSet[]
        InputFeatureFactory_instanceSet[] = true
        InputFeatureFactory_instanceValue[] = AllBinary.newInputFeatureFactory()
    end
    InputFeatureFactory_instanceValue[]
end
function staticSet_instance(::Type{InputFeatureFactory}, value)
    InputFeatureFactory_instanceSet[] = true
    InputFeatureFactory_instanceValue[] = value
end

function initFieldsInputFeatureFactory(this::InputFeatureFactory)
    this.REMOVE_DUPLICATE_KEY_PRESSES = AllBinary.newInputFeature("Remove Duplicate Key Presses")
    this.INPUT_MAPPING = AllBinary.newInputFeature("Input Mapping")
    this.MULTI_KEY_PRESS = AllBinary.newInputFeature("Multi Key Press")
    this.SINGLE_KEY_REPEAT_PRESS = AllBinary.newInputFeature("Single Key Repeat Press")
    this.SINGLE_KEY_PRESS = AllBinary.newInputFeature("Single Key Press")
    nothing
end


function getInstance(::Type{InputFeatureFactory})
        return staticGet_instance(InputFeatureFactory)
end


function initInputFeatureFactory(this::InputFeatureFactory)
        initFieldsInputFeatureFactory(this)
        nothing
        nothing
end

function newInputFeatureFactory()
    initializeJavaClass(InputFeatureFactory)
    this = InputFeatureFactory()
    initInputFeatureFactory(this)
    this
end


function isSingleKeyProcessing(this::InputFeatureFactory)
        local features = AllBinary.getInstance(Features)
        if AllBinary.isFeature(features, this.SINGLE_KEY_REPEAT_PRESS) || AllBinary.isFeature(features, this.SINGLE_KEY_PRESS)
            return true
        else
            return false
        end
end

