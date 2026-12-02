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
# package org.allbinary.game.tracking
# java-import javax.microedition.lcdui.Graphics

mutable struct Tracking <: JObject
    Tracking() = new()
end


function initFieldsTracking(this::Tracking)
    nothing
end


function initTracking(this::Tracking)
        initFieldsTracking(this)
        nothing
        nothing
end

function newTracking()
    initializeJavaClass(Tracking)
    this = Tracking()
    initTracking(this)
    this
end


function paint(this::Tracking, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end

