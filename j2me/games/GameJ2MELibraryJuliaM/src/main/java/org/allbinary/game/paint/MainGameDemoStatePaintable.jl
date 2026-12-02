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
# package org.allbinary.game.paint
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.paint.Paintable

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MainGameDemoStatePaintable <: JObject
    ownershipPaintableInterface::Any
    menuPaintableInterface::Any
    MainGameDemoStatePaintable() = new(nothing, nothing)
end


function initFieldsMainGameDemoStatePaintable(this::MainGameDemoStatePaintable)
    
    
    nothing
end


function initMainGameDemoStatePaintable(this::MainGameDemoStatePaintable, ownershipPaintableInterface::jOverloadType(:Paintable), menuPaintableInterface::jOverloadType(:Paintable))
        jInitBase(:Paintable, this)
        initFieldsMainGameDemoStatePaintable(this)
        this.ownershipPaintableInterface = ownershipPaintableInterface
        this.menuPaintableInterface = menuPaintableInterface
        nothing
end

function newMainGameDemoStatePaintable(ownershipPaintableInterface::jOverloadType(:Paintable), menuPaintableInterface::jOverloadType(:Paintable))
    initializeJavaClass(MainGameDemoStatePaintable)
    this = MainGameDemoStatePaintable()
    initMainGameDemoStatePaintable(this, ownershipPaintableInterface, menuPaintableInterface)
    this
end


function paint(this::MainGameDemoStatePaintable, graphics::jOverloadType(:Graphics))
        AllBinary.paint(this.menuPaintableInterface, graphics)
        AllBinary.paint(this.ownershipPaintableInterface, graphics)
        nothing
end


function getOwnershipPaintableInterface(this::MainGameDemoStatePaintable)
        return this.ownershipPaintableInterface
end


function getMenuPaintableInterface(this::MainGameDemoStatePaintable)
        return this.menuPaintableInterface
end

