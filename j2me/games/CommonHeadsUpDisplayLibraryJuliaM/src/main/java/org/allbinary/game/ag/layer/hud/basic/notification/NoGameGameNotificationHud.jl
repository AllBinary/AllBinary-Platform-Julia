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
# package org.allbinary.game.ag.layer.hud.basic.notification
# java-import org.allbinary.game.graphics.hud.BasicHudFactory
# java-import org.allbinary.graphics.color.BasicColorFactory

# extends GameNotificationHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NoGameGameNotificationHud <: JObject
    NoGameGameNotificationHud() = new()
end


function initFieldsNoGameGameNotificationHud(this::NoGameGameNotificationHud)
    nothing
end


function initNoGameGameNotificationHud(this::NoGameGameNotificationHud)
        jInitBase(:GameNotificationHud, this, AllBinary.getInstance(BasicHudFactory).TOPCENTER, AllBinary.getInstance(BasicHudFactory).HORIZONTAL, (2 % Int32), AllBinary.getInstance(BasicColorFactory).RED)
        this.updateMaxWidth = (40 % Int32)
        this.updateMaxHeight = (14 % Int32)
        nothing
end

function newNoGameGameNotificationHud()
    initializeJavaClass(NoGameGameNotificationHud)
    this = NoGameGameNotificationHud()
    initNoGameGameNotificationHud(this)
    this
end

