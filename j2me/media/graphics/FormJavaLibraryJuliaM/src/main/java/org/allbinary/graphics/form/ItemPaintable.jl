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
# package org.allbinary.graphics.form
# java-import javax.microedition.lcdui.Graphics

mutable struct ItemPaintable <: JObject
    ItemPaintable() = new()
end


function initFieldsItemPaintable(this::ItemPaintable)
    nothing
end

function initItemPaintable(this::ItemPaintable)
    initFieldsItemPaintable(this)
end

function newItemPaintable()
    this = ItemPaintable()
    initItemPaintable(this)
    this
end


function paint(this::ItemPaintable, graphics::jOverloadType(:Graphics), currentIndex, x, y)
        nothing
        nothing
end

