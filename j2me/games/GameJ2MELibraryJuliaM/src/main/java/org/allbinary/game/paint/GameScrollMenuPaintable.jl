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
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.ColorChangeEventHandler
# java-import org.allbinary.graphics.color.ColorChangeListener
# java-import org.allbinary.graphics.form.FormPaintable
# java-import org.allbinary.graphics.form.ScrollSelectionForm
# java-import org.allbinary.graphics.form.item.ABStringComponent
# java-import org.allbinary.graphics.form.item.ABTextItem
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-interfaces GameScrollMenuPaintable ColorChangeListener

# extends BasicGameDemoPaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GameScrollMenuPaintable <: JObject
    GameScrollMenuPaintable() = new()
end


function initFieldsGameScrollMenuPaintable(this::GameScrollMenuPaintable)
    nothing
end


function initGameScrollMenuPaintable(this::GameScrollMenuPaintable, mainDemoStatePaintable::jOverloadType(:Paintable), ownershipPaintable::jOverloadType(:Paintable), helpPaintableInterface::jOverloadType(:Paintable), basicColor::jOverloadType(:BasicColor))
        jInitBase(:BasicGameDemoPaintable, this, mainDemoStatePaintable, ownershipPaintable, helpPaintableInterface)
        AllBinary.setColor(this, basicColor)
        AllBinary.addListenerInterface(AllBinary.getInstance(ColorChangeEventHandler), this)
        nothing
end

function newGameScrollMenuPaintable(mainDemoStatePaintable::jOverloadType(:Paintable), ownershipPaintable::jOverloadType(:Paintable), helpPaintableInterface::jOverloadType(:Paintable), basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(GameScrollMenuPaintable)
    this = GameScrollMenuPaintable()
    initGameScrollMenuPaintable(this, mainDemoStatePaintable, ownershipPaintable, helpPaintableInterface, basicColor)
    this
end


function setState(this::GameScrollMenuPaintable, state)
        AllBinary.setCurrentStatePaintable(this, AllBinary.getMainDemoStatePaintable(this))
        nothing
end


function onEvent(this::GameScrollMenuPaintable, eventObject::jOverloadType(:AllBinaryEventObject))
        nothing
        nothing
end


function setColor(this::GameScrollMenuPaintable, basicColor::jOverloadType(:BasicColor))
        local mainGameDemoStatePaintable = (AllBinary.getMainDemoStatePaintable(this))
        local formPaintable = (AllBinary.getMenuPaintableInterface(mainGameDemoStatePaintable))
        local scrollSelectionForm = (AllBinary.getForm(formPaintable))
        AllBinary.setBasicColorP(AllBinary.getOwnershipPaintableInterface(mainGameDemoStatePaintable), basicColor)
        AllBinary.setButtonBasicColor(scrollSelectionForm, basicColor)
        local item = nothing
        local stringComponent = nothing
        let
            local index::Int32 = AllBinary.size(scrollSelectionForm) - (1 % Int32)
            while index >= (0 % Int32)
            try
            item = (AllBinary.get(scrollSelectionForm, index))
            stringComponent = AllBinary.getLabelStringComponent(item)
            if stringComponent !== nothing
                AllBinary.setForegroundBasicColor(stringComponent, basicColor)
            end
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end

