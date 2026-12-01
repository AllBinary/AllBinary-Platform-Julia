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
mutable struct Unit3DecalGameResources <: JObject
    Unit3DecalGameResources() = new()
end

const Unit3DecalGameResources_instanceValue = Ref{Any}(nothing)
const Unit3DecalGameResources_instanceSet = Ref(false)
function staticGet_instance(::Type{Unit3DecalGameResources})
    if !Unit3DecalGameResources_instanceSet[]
        Unit3DecalGameResources_instanceSet[] = true
        Unit3DecalGameResources_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    Unit3DecalGameResources_instanceValue[]
end
function staticSet_instance(::Type{Unit3DecalGameResources}, value)
    Unit3DecalGameResources_instanceSet[] = true
    Unit3DecalGameResources_instanceValue[] = value
end

function initFieldsUnit3DecalGameResources(this::Unit3DecalGameResources)
    nothing
end


function getInstance(::Type{Unit3DecalGameResources})
        if staticGet_instance(Unit3DecalGameResources) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(Unit3DecalGameResources, newUnit3DecalGameResources())
        end
        return (staticGet_instance(Unit3DecalGameResources))
end


function initUnit3DecalGameResources(this::Unit3DecalGameResources)
        initBasicGameResources(this)
        initFieldsUnit3DecalGameResources(this)
        local ROOT = "/unit_decal"
        local SMALL = "_40_by_40.png"
        local MEDIUM = SMALL
        local SIZE_FOUR = SMALL
        local SIZE_FIVE = SMALL
        local SIZE_SIX = SMALL
        local SIZE = Any[SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]
        AllBinary.init(this, ROOT, SIZE)
        nothing
end

function newUnit3DecalGameResources()
    this = Unit3DecalGameResources()
    initUnit3DecalGameResources(this)
    this
end


function append(this::Unit3DecalGameResources, ROOT, sizeString)
        AllBinary.append(this, ROOT, sizeString)
        nothing
end


function getString(this::Unit3DecalGameResources)
        if AllBinary.isAndroid(AndroidUtil)
            return AllBinary.getStringForFeature(AllBinary.getInstance(GameGraphicsResourceUtil), AllBinary.getInstance(GraphicsFeatureFactory).SPRITE_QUARTER_ROTATION_GRAPHICS)
        else
            return AllBinary.getString(this)
        end
end

