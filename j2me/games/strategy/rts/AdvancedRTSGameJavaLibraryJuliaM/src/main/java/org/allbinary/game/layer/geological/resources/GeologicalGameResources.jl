#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources

# extends BasicGameResources: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GeologicalGameResources <: JObject
    GeologicalGameResources() = new()
end

const GeologicalGameResources_instanceValue = Ref{Any}(nothing)
const GeologicalGameResources_instanceSet = Ref(false)
function staticGet_instance(::Type{GeologicalGameResources})
    if !GeologicalGameResources_instanceSet[]
        GeologicalGameResources_instanceSet[] = true
        GeologicalGameResources_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    GeologicalGameResources_instanceValue[]
end
function staticSet_instance(::Type{GeologicalGameResources}, value)
    GeologicalGameResources_instanceSet[] = true
    GeologicalGameResources_instanceValue[] = value
end

function initFieldsGeologicalGameResources(this::GeologicalGameResources)
    nothing
end


function getInstance(::Type{GeologicalGameResources})
        if staticGet_instance(GeologicalGameResources) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(GeologicalGameResources, newGeologicalGameResources())
        end
        return (staticGet_instance(GeologicalGameResources))
end


function initGeologicalGameResources(this::GeologicalGameResources)
        initBasicGameResources(this)
        initFieldsGeologicalGameResources(this)
        local ROOT = "/resource"
        local SMALL = "_20_by_20.png"
        local MEDIUM = SMALL
        local SIZE_FOUR = SMALL
        local SIZE_FIVE = SMALL
        local SIZE_SIX = SMALL
        local SIZE = Any[SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]
        AllBinary.init(this, ROOT, SIZE)
        nothing
end

function newGeologicalGameResources()
    this = GeologicalGameResources()
    initGeologicalGameResources(this)
    this
end


function append(this::GeologicalGameResources, ROOT, sizeString)
        AllBinary.append(this, ROOT, sizeString)
        nothing
end


function getString(this::GeologicalGameResources)
        if AllBinary.isAndroid(AndroidUtil)
            return AllBinary.getStringForFeature(AllBinary.getInstance(GameGraphicsResourceUtil), AllBinary.getInstance(GraphicsFeatureFactory).SPRITE_QUARTER_ROTATION_GRAPHICS)
        else
            return AllBinary.getString(this)
        end
end

