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
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import org.allbinary.graphics.form.item.ABCustomImageItem
# java-import org.allbinary.animation.Animation
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.layer.LayerInterfaceFactoryInterface

# extends ABCustomImageItem: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LayerInterfaceFactoryImageItem <: JObject
    animationArray_pLayerInterfaceFactoryImageItem::Any
    layerInterfaceFactoryInterface_pLayerInterfaceFactoryImageItem::Any
    LayerInterfaceFactoryImageItem() = new(nothing, nothing)
end


function initFieldsLayerInterfaceFactoryImageItem(this::LayerInterfaceFactoryImageItem)
    
    
    nothing
end


function initLayerInterfaceFactoryImageItem(this::LayerInterfaceFactoryImageItem, label, img::jOverloadType(:Image), layout, altText, basicColor::jOverloadType(:BasicColor), animationArray, layerInterfaceFactoryInterface::jOverloadType(:LayerInterfaceFactoryInterface))
        jInitBase(:ABCustomImageItem, this, label, img, layout, altText, basicColor, (0 % Int32))
        initFieldsLayerInterfaceFactoryImageItem(this)
        this.animationArray_pLayerInterfaceFactoryImageItem = animationArray
        this.layerInterfaceFactoryInterface_pLayerInterfaceFactoryImageItem = layerInterfaceFactoryInterface
        nothing
end

function newLayerInterfaceFactoryImageItem(label, img::jOverloadType(:Image), layout, altText, basicColor::jOverloadType(:BasicColor), animationArray, layerInterfaceFactoryInterface::jOverloadType(:LayerInterfaceFactoryInterface))
    initializeJavaClass(LayerInterfaceFactoryImageItem)
    this = LayerInterfaceFactoryImageItem()
    initLayerInterfaceFactoryImageItem(this, label, img, layout, altText, basicColor, animationArray, layerInterfaceFactoryInterface)
    this
end


function getLayerInterfaceFactoryInterface(this::LayerInterfaceFactoryImageItem)
        return this.layerInterfaceFactoryInterface_pLayerInterfaceFactoryImageItem
end


function paintXY(this::LayerInterfaceFactoryImageItem, graphics::jOverloadType(:Graphics), x, y)
        jSuperInvoke(AllBinary.paintXY, ABCustomImageItem, this, graphics, x, y)
        let
            local index::Int32 = jArrayLength(this.animationArray_pLayerInterfaceFactoryImageItem)
            while (index -= Int32(1)) >= (0 % Int32)
            try
            AllBinary.paintXY(this.animationArray_pLayerInterfaceFactoryImageItem[index + 1], graphics, x, y)
            finally
            end
            end
        end
        nothing
end

