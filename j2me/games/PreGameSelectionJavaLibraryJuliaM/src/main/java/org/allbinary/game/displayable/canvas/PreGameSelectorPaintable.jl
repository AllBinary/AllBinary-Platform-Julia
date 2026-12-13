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
# package org.allbinary.game.displayable.canvas
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.draw.CanvasDrawLineString
# java-import org.allbinary.graphics.paint.InitUpdatePaintable

# extends InitUpdatePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameSelectorPaintable <: JObject
    title_pPreGameSelectorPaintable::Any
    canvasDrawLineString_pPreGameSelectorPaintable::Any
    preGameScrollSelectionForm_pPreGameSelectorPaintable::Any
    PreGameSelectorPaintable() = new(nothing, nothing, nothing)
end


function initFieldsPreGameSelectorPaintable(this::PreGameSelectorPaintable)
    
    
    
    nothing
end


function initPreGameSelectorPaintable(this::PreGameSelectorPaintable, title, preGameScrollSelectionForm::jOverloadType(:PreGameScrollSelectionForm))
        jInitBase(:InitUpdatePaintable, this)
        initFieldsPreGameSelectorPaintable(this)
        this.title_pPreGameSelectorPaintable = title
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        this.canvasDrawLineString_pPreGameSelectorPaintable = AllBinary.newCanvasDrawLineString(AllBinary.getLastHalfWidth(displayInfo), (0 % Int32))
        this.preGameScrollSelectionForm_pPreGameSelectorPaintable = preGameScrollSelectionForm
        nothing
end

function newPreGameSelectorPaintable(title, preGameScrollSelectionForm::jOverloadType(:PreGameScrollSelectionForm))
    initializeJavaClass(PreGameSelectorPaintable)
    this = PreGameSelectorPaintable()
    initPreGameSelectorPaintable(this, title, preGameScrollSelectionForm)
    this
end


function update(this::PreGameSelectorPaintable)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        this.canvasDrawLineString_pPreGameSelectorPaintable = AllBinary.newCanvasDrawLineString(AllBinary.getLastHalfWidth(displayInfo), (0 % Int32))
        nothing
end


function paint(this::PreGameSelectorPaintable, graphics::jOverloadType(:Graphics))
        AllBinary.setColor(graphics, AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).WHITE))
        AllBinary.paint(this.canvasDrawLineString_pPreGameSelectorPaintable, graphics, this.title_pPreGameSelectorPaintable, (0 % Int32))
        AllBinary.paint(AllBinary.getPreGameSelectionForm(this), graphics)
        nothing
end


function getPreGameSelectionForm(this::PreGameSelectorPaintable)
        return this.preGameScrollSelectionForm_pPreGameSelectorPaintable
end

