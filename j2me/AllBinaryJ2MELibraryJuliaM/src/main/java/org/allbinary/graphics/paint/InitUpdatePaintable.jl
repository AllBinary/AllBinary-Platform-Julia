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
# package org.allbinary.graphics.paint
# java-interfaces InitUpdatePaintable InitUpdatePaintableInterface

# extends Paintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct InitUpdatePaintable <: JObject
    InitUpdatePaintable() = new()
end


function initFieldsInitUpdatePaintable(this::InitUpdatePaintable)
    nothing
end


function initInitUpdatePaintable(this::InitUpdatePaintable)
        jInitBase(:Paintable, this)
        initFieldsInitUpdatePaintable(this)
        nothing
        nothing
end

function newInitUpdatePaintable()
    initializeJavaClass(InitUpdatePaintable)
    this = InitUpdatePaintable()
    initInitUpdatePaintable(this)
    this
end


function init(this::InitUpdatePaintable)
        nothing
        nothing
end


function update(this::InitUpdatePaintable)
        nothing
        nothing
end

