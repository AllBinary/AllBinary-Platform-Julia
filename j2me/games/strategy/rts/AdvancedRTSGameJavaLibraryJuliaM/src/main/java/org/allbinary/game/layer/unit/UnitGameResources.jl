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
mutable struct UnitGameResources <: JObject
    NAME::Any
    RESOURCE_ICON_ANIMATION::Any
    RESOURCE_ICON_BUILD::Any
    RESOURCE_ICON::Any
    ICON_SIZE::Any
    UnitGameResources() = new()
end

const UnitGameResources_ICONValue = Ref{Any}(nothing)
const UnitGameResources_ICONSet = Ref(false)
function staticGet_ICON(::Type{UnitGameResources})
    if !UnitGameResources_ICONSet[]
        UnitGameResources_ICONSet[] = true
        UnitGameResources_ICONValue[] = "_icon"
    end
    UnitGameResources_ICONValue[]
end
function staticSet_ICON(::Type{UnitGameResources}, value)
    UnitGameResources_ICONSet[] = true
    UnitGameResources_ICONValue[] = value
end
const UnitGameResources_BUILDValue = Ref{Any}(nothing)
const UnitGameResources_BUILDSet = Ref(false)
function staticGet_BUILD(::Type{UnitGameResources})
    if !UnitGameResources_BUILDSet[]
        UnitGameResources_BUILDSet[] = true
        UnitGameResources_BUILDValue[] = "_build"
    end
    UnitGameResources_BUILDValue[]
end
function staticSet_BUILD(::Type{UnitGameResources}, value)
    UnitGameResources_BUILDSet[] = true
    UnitGameResources_BUILDValue[] = value
end
const UnitGameResources_DESTROYValue = Ref{Any}(nothing)
const UnitGameResources_DESTROYSet = Ref(false)
function staticGet_DESTROY(::Type{UnitGameResources})
    if !UnitGameResources_DESTROYSet[]
        UnitGameResources_DESTROYSet[] = true
        UnitGameResources_DESTROYValue[] = "_destroy"
    end
    UnitGameResources_DESTROYValue[]
end
function staticSet_DESTROY(::Type{UnitGameResources}, value)
    UnitGameResources_DESTROYSet[] = true
    UnitGameResources_DESTROYValue[] = value
end
const UnitGameResources_ICON_BUILDValue = Ref{Any}(nothing)
const UnitGameResources_ICON_BUILDSet = Ref(false)
function staticGet_ICON_BUILD(::Type{UnitGameResources})
    if !UnitGameResources_ICON_BUILDSet[]
        UnitGameResources_ICON_BUILDSet[] = true
        UnitGameResources_ICON_BUILDValue[] = jstr("_icon") * jstr(staticGet_BUILD(UnitGameResources))
    end
    UnitGameResources_ICON_BUILDValue[]
end
function staticSet_ICON_BUILD(::Type{UnitGameResources}, value)
    UnitGameResources_ICON_BUILDSet[] = true
    UnitGameResources_ICON_BUILDValue[] = value
end

function initFieldsUnitGameResources(this::UnitGameResources)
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


function initUnitGameResources(this::UnitGameResources)
        initBasicGameResources(this)
        initFieldsUnitGameResources(this)
        nothing
        nothing
end

function newUnitGameResources()
    this = UnitGameResources()
    initUnitGameResources(this)
    this
end


function append(this::UnitGameResources, ROOT, sizeString)
        AllBinary.append(this, ROOT, sizeString)
        local string = AllBinary.getName(AllBinary.getInstance(GameGraphicsResourceUtil))
        AllBinary.delete(staticGet_stringBuffer(BasicGameResources), Int32(0), AllBinary.length(staticGet_stringBuffer(BasicGameResources)))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), ROOT)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), staticGet_DESTROY(UnitGameResources))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), string)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), sizeString)
        this.RESOURCE_DESTROY = AllBinary.toString(staticGet_stringBuffer(BasicGameResources))
        AllBinary.delete(staticGet_stringBuffer(BasicGameResources), Int32(0), AllBinary.length(staticGet_stringBuffer(BasicGameResources)))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), staticGet_ICON(UnitGameResources))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), ROOT)
        this.RESOURCE_ICON_ANIMATION = AllBinary.toString(staticGet_stringBuffer(BasicGameResources))
        AllBinary.delete(staticGet_stringBuffer(BasicGameResources), Int32(0), AllBinary.length(staticGet_stringBuffer(BasicGameResources)))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), ROOT)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), staticGet_ICON(UnitGameResources))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), string)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), this.ICON_SIZE)
        this.RESOURCE_ICON = AllBinary.toString(staticGet_stringBuffer(BasicGameResources))
        AllBinary.delete(staticGet_stringBuffer(BasicGameResources), Int32(0), AllBinary.length(staticGet_stringBuffer(BasicGameResources)))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), ROOT)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), staticGet_ICON_BUILD(UnitGameResources))
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), string)
        AllBinary.append(staticGet_stringBuffer(BasicGameResources), this.ICON_SIZE)
        this.RESOURCE_ICON_BUILD = AllBinary.toString(staticGet_stringBuffer(BasicGameResources))
        nothing
end


function getString(this::UnitGameResources)
        if AllBinary.isAndroid(AndroidUtil)
            return AllBinary.getStringForFeature(AllBinary.getInstance(GameGraphicsResourceUtil), AllBinary.getInstance(GraphicsFeatureFactory).SPRITE_QUARTER_ROTATION_GRAPHICS)
        else
            return AllBinary.getString(this)
        end
end

