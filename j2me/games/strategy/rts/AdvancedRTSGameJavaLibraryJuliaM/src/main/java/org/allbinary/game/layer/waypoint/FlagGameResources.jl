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
# package org.allbinary.game.layer.waypoint

# extends BasicGameResources: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct FlagGameResources <: JObject
    NAME::Any
    RESOURCE_ICON_ANIMATION::Any
    RESOURCE_ICON_BUILD::Any
    RESOURCE_ICON::Any
    ICON_SIZE::Any
    FlagGameResources() = new()
end

const FlagGameResources_ICONValue = Ref{Any}(nothing)
const FlagGameResources_ICONSet = Ref(false)
function staticGet_ICON(::Type{FlagGameResources})
    if !FlagGameResources_ICONSet[]
        FlagGameResources_ICONSet[] = true
        FlagGameResources_ICONValue[] = "_icon"
    end
    FlagGameResources_ICONValue[]
end
function staticSet_ICON(::Type{FlagGameResources}, value)
    FlagGameResources_ICONSet[] = true
    FlagGameResources_ICONValue[] = value
end
const FlagGameResources_BUILDValue = Ref{Any}(nothing)
const FlagGameResources_BUILDSet = Ref(false)
function staticGet_BUILD(::Type{FlagGameResources})
    if !FlagGameResources_BUILDSet[]
        FlagGameResources_BUILDSet[] = true
        FlagGameResources_BUILDValue[] = "_build"
    end
    FlagGameResources_BUILDValue[]
end
function staticSet_BUILD(::Type{FlagGameResources}, value)
    FlagGameResources_BUILDSet[] = true
    FlagGameResources_BUILDValue[] = value
end
const FlagGameResources_DESTROYValue = Ref{Any}(nothing)
const FlagGameResources_DESTROYSet = Ref(false)
function staticGet_DESTROY(::Type{FlagGameResources})
    if !FlagGameResources_DESTROYSet[]
        FlagGameResources_DESTROYSet[] = true
        FlagGameResources_DESTROYValue[] = "_destroy"
    end
    FlagGameResources_DESTROYValue[]
end
function staticSet_DESTROY(::Type{FlagGameResources}, value)
    FlagGameResources_DESTROYSet[] = true
    FlagGameResources_DESTROYValue[] = value
end
const FlagGameResources_ICON_BUILDValue = Ref{Any}(nothing)
const FlagGameResources_ICON_BUILDSet = Ref(false)
function staticGet_ICON_BUILD(::Type{FlagGameResources})
    if !FlagGameResources_ICON_BUILDSet[]
        FlagGameResources_ICON_BUILDSet[] = true
        FlagGameResources_ICON_BUILDValue[] = jstr("_icon") * jstr(staticGet_BUILD(FlagGameResources))
    end
    FlagGameResources_ICON_BUILDValue[]
end
function staticSet_ICON_BUILD(::Type{FlagGameResources}, value)
    FlagGameResources_ICON_BUILDSet[] = true
    FlagGameResources_ICON_BUILDValue[] = value
end

function initFieldsFlagGameResources(this::FlagGameResources)
    this.NAME = nothing
    this.RESOURCE_ICON_ANIMATION = nothing
    this.RESOURCE_ICON_BUILD = nothing
    this.RESOURCE_ICON = nothing
    this.ICON_SIZE = nothing
    this.NAME = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.RESOURCE_ICON_ANIMATION = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.RESOURCE_ICON_BUILD = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.RESOURCE_ICON = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.ICON_SIZE = "_64_by_64.png"
    nothing
end


function initFlagGameResources(this::FlagGameResources)
        initBasicGameResources(this)
        initFieldsFlagGameResources(this)
        nothing
        nothing
end

function newFlagGameResources()
    this = FlagGameResources()
    initFlagGameResources(this)
    this
end


function append(this::FlagGameResources, ROOT, sizeString)
        AllBinary.append(this, ROOT, sizeString)
        local string = AllBinary.getName(AllBinary.getInstance(GameGraphicsResourceUtil))
        AllBinary.delete(staticGet_stringBuffer(BasicGameResources), Int32(0), AllBinary.length(staticGet_stringBuffer(BasicGameResources)))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), ROOT)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), staticGet_DESTROY(FlagGameResources))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), string)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), sizeString)
        this.RESOURCE_DESTROY = AllBinary.toString(staticGet_stringBuffer(BasicGameResources))
        AllBinary.delete(staticGet_stringBuffer(BasicGameResources), Int32(0), AllBinary.length(staticGet_stringBuffer(BasicGameResources)))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), staticGet_ICON(FlagGameResources))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), ROOT)
        this.RESOURCE_ICON_ANIMATION = AllBinary.toString(staticGet_stringBuffer(BasicGameResources))
        AllBinary.delete(staticGet_stringBuffer(BasicGameResources), Int32(0), AllBinary.length(staticGet_stringBuffer(BasicGameResources)))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), ROOT)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), staticGet_ICON(FlagGameResources))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), string)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), this.ICON_SIZE)
        this.RESOURCE_ICON = AllBinary.toString(staticGet_stringBuffer(BasicGameResources))
        AllBinary.delete(staticGet_stringBuffer(BasicGameResources), Int32(0), AllBinary.length(staticGet_stringBuffer(BasicGameResources)))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), ROOT)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), staticGet_ICON_BUILD(FlagGameResources))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), string)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), this.ICON_SIZE)
        this.RESOURCE_ICON_BUILD = AllBinary.toString(staticGet_stringBuffer(BasicGameResources))
        nothing
end

