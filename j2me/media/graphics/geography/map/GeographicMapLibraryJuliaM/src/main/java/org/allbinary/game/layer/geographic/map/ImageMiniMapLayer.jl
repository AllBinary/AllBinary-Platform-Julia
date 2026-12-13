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
# package org.allbinary.game.layer.geographic.map
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.Image
# java-import javax.microedition.lcdui.NullImage
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.image.PaintableToImageUtil
# java-import org.allbinary.media.graphics.geography.map.BasicGeographicMap
# java-import org.allbinary.view.ViewPositionBase

# extends MiniMapLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ImageMiniMapLayer <: JObject
    image_pImageMiniMapLayer::Any
    anchor_pImageMiniMapLayer::Int32
    ImageMiniMapLayer() = new(nothing, Int32(0))
end


function initFieldsImageMiniMapLayer(this::ImageMiniMapLayer)
    this.image_pImageMiniMapLayer = staticGet_NULL_IMAGE(NullImage)
    this.anchor_pImageMiniMapLayer = staticGet_TOP_LEFT(Anchor)
    nothing
end


function initImageMiniMapLayer(this::ImageMiniMapLayer, geographicMapInterface::jOverloadType(:BasicGeographicMap), viewPosition::jOverloadType(:ViewPositionBase))
        jInitBase(:MiniMapLayer, this, geographicMapInterface, viewPosition)
        initFieldsImageMiniMapLayer(this)
        nothing
end

function newImageMiniMapLayer(geographicMapInterface::jOverloadType(:BasicGeographicMap), viewPosition::jOverloadType(:ViewPositionBase))
    initializeJavaClass(ImageMiniMapLayer)
    this = ImageMiniMapLayer()
    initImageMiniMapLayer(this, geographicMapInterface, viewPosition)
    this
end


function init(this::ImageMiniMapLayer)
        local aWidth::Int32 = AllBinary.getWidth(this.allBinaryTiledLayer)
        local aHeight::Int32 = AllBinary.getHeight(this.allBinaryTiledLayer)
        this.image_pImageMiniMapLayer = AllBinary.getImage(PaintableToImageUtil, this.allBinaryTiledLayer, aWidth, aHeight)
        nothing
end


function paint(this::ImageMiniMapLayer, graphics::jOverloadType(:Graphics))
        AllBinary.drawImage(graphics, this.image_pImageMiniMapLayer, this.x, this.y, this.anchor_pImageMiniMapLayer)
        AllBinary.paintDots(this, graphics)
        nothing
end

