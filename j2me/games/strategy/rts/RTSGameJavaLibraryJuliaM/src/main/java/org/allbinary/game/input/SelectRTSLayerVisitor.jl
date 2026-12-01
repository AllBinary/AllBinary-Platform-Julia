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
# package org.allbinary.game.input

# extends Visitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct SelectRTSLayerVisitor <: JObject
    SelectRTSLayerVisitor() = new()
end


function initFieldsSelectRTSLayerVisitor(this::SelectRTSLayerVisitor)
    nothing
end


function initSelectRTSLayerVisitor(this::SelectRTSLayerVisitor)
        initVisitor(this)
        initFieldsSelectRTSLayerVisitor(this)
        nothing
        nothing
end

function newSelectRTSLayerVisitor()
    this = SelectRTSLayerVisitor()
    initSelectRTSLayerVisitor(this)
    this
end

