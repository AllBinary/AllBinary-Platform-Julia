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

mutable struct UnitItemArrayFactory <: JObject
    commonSeps::Any
    basicColor::Any
    resources::Any
    UnitItemArrayFactory() = new()
end

const UnitItemArrayFactory_ITEMSValue = Ref{Any}(nothing)
const UnitItemArrayFactory_ITEMSSet = Ref(false)
function staticGet_ITEMS(::Type{UnitItemArrayFactory})
    if !UnitItemArrayFactory_ITEMSSet[]
        UnitItemArrayFactory_ITEMSSet[] = true
        UnitItemArrayFactory_ITEMSValue[] = AllBinary.getInstance(CustomItemUtil).CUSTOM_ITEM_ARRAY
    end
    UnitItemArrayFactory_ITEMSValue[]
end
function staticSet_ITEMS(::Type{UnitItemArrayFactory}, value)
    UnitItemArrayFactory_ITEMSSet[] = true
    UnitItemArrayFactory_ITEMSValue[] = value
end

function initFieldsUnitItemArrayFactory(this::UnitItemArrayFactory)
    this.commonSeps = nothing
    this.basicColor = nothing
    this.resources = nothing
    this.commonSeps = AllBinary.getInstance(CommonSeps)
    this.basicColor = AllBinary.getInstance(BasicColorFactory).WHITE
    
    nothing
end


function initUnitItemArrayFactory(this::UnitItemArrayFactory, resources)
        initFieldsUnitItemArrayFactory(this)
        this.resources = resources
        nothing
end

function newUnitItemArrayFactory(resources)
    this = UnitItemArrayFactory()
    initUnitItemArrayFactory(this, resources)
    this
end


function createFlagItem(this::UnitItemArrayFactory, flagResources, layerInterfaceFactoryInterface)
        local name = flagResources.NAME
        local index::Int32 = jIndexOf(name, this.commonSeps.SPACE)
        if index >= Int32(0)
            name = jSubstring(name, index)
        end
        return AllBinary.createNamedFlagItem(this, flagResources, name, layerInterfaceFactoryInterface)
end


function createNamedFlagItem(this::UnitItemArrayFactory, flagResources, name, layerInterfaceFactoryInterface)
        local IMAGE_CACHE = AllBinary.getInstance(GameFeatureImageCacheFactory)
        local image = AllBinary.getWithKey(IMAGE_CACHE, flagResources.RESOURCE_ICON)
        local item = newLayerInterfaceFactoryImageItem(name, image, staticGet_LAYOUT_DEFAULT(ImageItem), flagResources.NAME, this.basicColor, Any[newRTSLayerTextAnimation(AllBinary.getInstance(RTSGameStrings).DRAGGABLE, image)], layerInterfaceFactoryInterface)
        return item
end


function getItems(this::UnitItemArrayFactory)
        return staticGet_ITEMS(UnitItemArrayFactory)
end


function getResources(this::UnitItemArrayFactory)
        return this.resources
end


function indexOf(this::UnitItemArrayFactory, basicGameResources)
        let
            local index::Int32 = jArrayLength(this.resources) - Int32(1)
            while index >= Int32(0)
            try
            if this.resources[index + 1] === basicGameResources
                return index
            end
            finally
                index -= Int32(1)
            end
            end
        end
        return -Int32(1)
end

