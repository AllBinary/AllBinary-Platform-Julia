#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.item

# extends ABCustomImageItem: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LayerInterfaceFactoryImageItem <: JObject
    animationArray::Any
    layerInterfaceFactoryInterface::Any
    LayerInterfaceFactoryImageItem() = new()
end


function initFieldsLayerInterfaceFactoryImageItem(this::LayerInterfaceFactoryImageItem)
    this.animationArray = nothing
    this.layerInterfaceFactoryInterface = nothing
    
    
    nothing
end


function initLayerInterfaceFactoryImageItem(this::LayerInterfaceFactoryImageItem, label, img, layout, altText, basicColor, animationArray, layerInterfaceFactoryInterface)
        initABCustomImageItem(this, label, img, layout, altText, basicColor, Int32(0))
        initFieldsLayerInterfaceFactoryImageItem(this)
        this.animationArray = animationArray
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface
        nothing
end

function newLayerInterfaceFactoryImageItem(label, img, layout, altText, basicColor, animationArray, layerInterfaceFactoryInterface)
    this = LayerInterfaceFactoryImageItem()
    initLayerInterfaceFactoryImageItem(this, label, img, layout, altText, basicColor, animationArray, layerInterfaceFactoryInterface)
    this
end


function getLayerInterfaceFactoryInterface(this::LayerInterfaceFactoryImageItem)
        return this.layerInterfaceFactoryInterface
end


function paintXY(this::LayerInterfaceFactoryImageItem, graphics, x, y)
        AllBinary.paintXY(this, graphics, x, y)
        let
            local index::Int32 = jArrayLength(this.animationArray)
            while (index -= Int32(1)) >= Int32(0)
            try
            AllBinary.paintXY(this.animationArray[index + 1], graphics, x, y)
            finally
            end
            end
        end
        nothing
end

