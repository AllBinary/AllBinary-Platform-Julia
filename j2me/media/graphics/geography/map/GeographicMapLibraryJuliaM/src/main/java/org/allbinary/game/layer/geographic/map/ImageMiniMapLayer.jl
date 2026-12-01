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

# extends MiniMapLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ImageMiniMapLayer <: JObject
    image::Any
    anchor::Int32
    ImageMiniMapLayer() = new()
end


function initFieldsImageMiniMapLayer(this::ImageMiniMapLayer)
    this.image = nothing
    this.anchor = Int32(0)
    this.image = staticGet_NULL_IMAGE(NullImage)
    this.anchor = staticGet_TOP_LEFT(Anchor)
    nothing
end


function initImageMiniMapLayer(this::ImageMiniMapLayer, geographicMapInterface, viewPosition)
        initMiniMapLayer(this, geographicMapInterface, viewPosition)
        initFieldsImageMiniMapLayer(this)
        nothing
end

function newImageMiniMapLayer(geographicMapInterface, viewPosition)
    this = ImageMiniMapLayer()
    initImageMiniMapLayer(this, geographicMapInterface, viewPosition)
    this
end


function init(this::ImageMiniMapLayer)
        local aWidth::Int32 = AllBinary.getWidth(this.allBinaryTiledLayer)
        local aHeight::Int32 = AllBinary.getHeight(this.allBinaryTiledLayer)
        this.image = AllBinary.getImage(PaintableToImageUtil, this.allBinaryTiledLayer, aWidth, aHeight)
        nothing
end


function paint(this::ImageMiniMapLayer, graphics)
        AllBinary.drawImage(graphics, this.image, this.x, this.y, this.anchor)
        AllBinary.paintDots(this, graphics)
        nothing
end

