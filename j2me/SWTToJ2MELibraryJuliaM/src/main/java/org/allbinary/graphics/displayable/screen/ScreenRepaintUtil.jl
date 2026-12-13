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
# package org.allbinary.graphics.displayable.screen
# java-import javax.microedition.lcdui.Canvas
# java-import javax.microedition.lcdui.Displayable

mutable struct ScreenRepaintUtil <: JObject
    ScreenRepaintUtil() = new()
end


function initFieldsScreenRepaintUtil(this::ScreenRepaintUtil)
    nothing
end

function initScreenRepaintUtil(this::ScreenRepaintUtil)
    initFieldsScreenRepaintUtil(this)
end

function newScreenRepaintUtil()
    this = ScreenRepaintUtil()
    initScreenRepaintUtil(this)
    this
end


function repaint(::Type{ScreenRepaintUtil}, displayable::jOverloadType(:Displayable))
        nothing
        nothing
end

