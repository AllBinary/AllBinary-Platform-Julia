#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit

# extends BasicGameResources: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct Unit2DecalGameResources <: JObject
    Unit2DecalGameResources() = new()
end

const Unit2DecalGameResources_instanceValue = Ref{Any}(nothing)
const Unit2DecalGameResources_instanceSet = Ref(false)
function staticGet_instance(::Type{Unit2DecalGameResources})
    if !Unit2DecalGameResources_instanceSet[]
        Unit2DecalGameResources_instanceSet[] = true
        Unit2DecalGameResources_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    Unit2DecalGameResources_instanceValue[]
end
function staticSet_instance(::Type{Unit2DecalGameResources}, value)
    Unit2DecalGameResources_instanceSet[] = true
    Unit2DecalGameResources_instanceValue[] = value
end

function initFieldsUnit2DecalGameResources(this::Unit2DecalGameResources)
    nothing
end


function getInstance(::Type{Unit2DecalGameResources})
        if staticGet_instance(Unit2DecalGameResources) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(Unit2DecalGameResources, newUnit2DecalGameResources())
        end
        return (staticGet_instance(Unit2DecalGameResources))
end


function initUnit2DecalGameResources(this::Unit2DecalGameResources)
        initBasicGameResources(this)
        initFieldsUnit2DecalGameResources(this)
        local ROOT = "/unit_decal"
        local SMALL = "_30_by_30.png"
        local MEDIUM = SMALL
        local SIZE_FOUR = SMALL
        local SIZE_FIVE = SMALL
        local SIZE_SIX = SMALL
        local SIZE = Any[SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]
        AllBinary.init(this, ROOT, SIZE)
        nothing
end

function newUnit2DecalGameResources()
    this = Unit2DecalGameResources()
    initUnit2DecalGameResources(this)
    this
end


function append(this::Unit2DecalGameResources, ROOT, sizeString)
        AllBinary.append(this, ROOT, sizeString)
        nothing
end


function getString(this::Unit2DecalGameResources)
        if AllBinary.isAndroid(AndroidUtil)
            return AllBinary.getStringForFeature(AllBinary.getInstance(GameGraphicsResourceUtil), AllBinary.getInstance(GraphicsFeatureFactory).SPRITE_QUARTER_ROTATION_GRAPHICS)
        else
            return AllBinary.getString(this)
        end
end

