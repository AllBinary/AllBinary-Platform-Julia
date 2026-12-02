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
# java-import org.allbinary.graphics.paint.InitUpdatePaintable
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings

# extends InitUpdatePaintable: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct OverlayPaintable <: JObject
    logUtil::Any
    OverlayPaintable() = new(nothing)
end


function initFieldsOverlayPaintable(this::OverlayPaintable)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end


function initOverlayPaintable(this::OverlayPaintable)
        jInitBase(:InitUpdatePaintable, this)
        initFieldsOverlayPaintable(this)
        nothing
        nothing
end

function newOverlayPaintable()
    initializeJavaClass(OverlayPaintable)
    this = OverlayPaintable()
    initOverlayPaintable(this)
    this
end


function update(this::OverlayPaintable)
        try
            nothing
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.UPDATE, e)
        end
        nothing
end


function paint(this::OverlayPaintable, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end

