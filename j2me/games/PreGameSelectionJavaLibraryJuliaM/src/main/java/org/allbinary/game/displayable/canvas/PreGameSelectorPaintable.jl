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

# extends InitUpdatePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreGameSelectorPaintable <: JObject
    title::Any
    canvasDrawLineString::Any
    preGameScrollSelectionForm::Any
    PreGameSelectorPaintable() = new()
end


function initFieldsPreGameSelectorPaintable(this::PreGameSelectorPaintable)
    this.title = nothing
    this.canvasDrawLineString = nothing
    this.preGameScrollSelectionForm = nothing
    
    
    
    nothing
end


function initPreGameSelectorPaintable(this::PreGameSelectorPaintable, title, preGameScrollSelectionForm)
        initInitUpdatePaintable(this)
        initFieldsPreGameSelectorPaintable(this)
        this.title = title
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        this.canvasDrawLineString = newCanvasDrawLineString(AllBinary.getLastHalfWidth(displayInfo), Int32(0))
        this.preGameScrollSelectionForm = preGameScrollSelectionForm
        nothing
end

function newPreGameSelectorPaintable(title, preGameScrollSelectionForm)
    this = PreGameSelectorPaintable()
    initPreGameSelectorPaintable(this, title, preGameScrollSelectionForm)
    this
end


function update(this::PreGameSelectorPaintable)
        local displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
        this.canvasDrawLineString = newCanvasDrawLineString(AllBinary.getLastHalfWidth(displayInfo), Int32(0))
        nothing
end


function paint(this::PreGameSelectorPaintable, graphics)
        AllBinary.setColor(graphics, AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).WHITE))
        AllBinary.paint(this.canvasDrawLineString, graphics, this.title, Int32(0))
        AllBinary.paint(AllBinary.getPreGameSelectionForm(this), graphics)
        nothing
end


function getPreGameSelectionForm(this::PreGameSelectorPaintable)
        return this.preGameScrollSelectionForm
end

