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
mutable struct Unit1DecalGameResources <: JObject
    Unit1DecalGameResources() = new()
end

const Unit1DecalGameResources_instanceValue = Ref{Any}(nothing)
const Unit1DecalGameResources_instanceSet = Ref(false)
function staticGet_instance(::Type{Unit1DecalGameResources})
    if !Unit1DecalGameResources_instanceSet[]
        Unit1DecalGameResources_instanceSet[] = true
        Unit1DecalGameResources_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    Unit1DecalGameResources_instanceValue[]
end
function staticSet_instance(::Type{Unit1DecalGameResources}, value)
    Unit1DecalGameResources_instanceSet[] = true
    Unit1DecalGameResources_instanceValue[] = value
end

function initFieldsUnit1DecalGameResources(this::Unit1DecalGameResources)
    nothing
end


function getInstance(::Type{Unit1DecalGameResources})
        if staticGet_instance(Unit1DecalGameResources) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(Unit1DecalGameResources, newUnit1DecalGameResources())
        end
        return (staticGet_instance(Unit1DecalGameResources))
end


function initUnit1DecalGameResources(this::Unit1DecalGameResources)
        initBasicGameResources(this)
        initFieldsUnit1DecalGameResources(this)
        local ROOT = "/unit_decal"
        local SMALL = "_20_by_20.png"
        local MEDIUM = SMALL
        local SIZE_FOUR = SMALL
        local SIZE_FIVE = SMALL
        local SIZE_SIX = SMALL
        local SIZE = Any[SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]
        AllBinary.init(this, ROOT, SIZE)
        nothing
end

function newUnit1DecalGameResources()
    this = Unit1DecalGameResources()
    initUnit1DecalGameResources(this)
    this
end


function append(this::Unit1DecalGameResources, ROOT, sizeString)
        AllBinary.append(this, ROOT, sizeString)
        nothing
end


function getString(this::Unit1DecalGameResources)
        if AllBinary.isAndroid(AndroidUtil)
            return AllBinary.getStringForFeature(AllBinary.getInstance(GameGraphicsResourceUtil), AllBinary.getInstance(GraphicsFeatureFactory).SPRITE_QUARTER_ROTATION_GRAPHICS)
        else
            return AllBinary.getString(this)
        end
end

