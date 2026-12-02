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
# package org.allbinary.game.combat.destroy.event
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.logic.util.event.AllBinaryEventObject
# java-import org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface
# java-interfaces DestroyEventFactory AllBinaryEventObjectFactoryInterface

mutable struct DestroyEventFactory <: JObject
    combatGameCanvas::Any
    DestroyEventFactory() = new(nothing)
end


function initFieldsDestroyEventFactory(this::DestroyEventFactory)
    
    nothing
end


function initDestroyEventFactory(this::DestroyEventFactory, combatGameCanvas::jOverloadType(:AllBinaryGameCanvas))
        initFieldsDestroyEventFactory(this)
        this.combatGameCanvas = combatGameCanvas
        nothing
end

function newDestroyEventFactory(combatGameCanvas::jOverloadType(:AllBinaryGameCanvas))
    initializeJavaClass(DestroyEventFactory)
    this = DestroyEventFactory()
    initDestroyEventFactory(this, combatGameCanvas)
    this
end


function getInstance(this::DestroyEventFactory)
        return AllBinary.newDestroyedEvent(this.combatGameCanvas)
end

