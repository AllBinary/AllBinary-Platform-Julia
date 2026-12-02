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
# package org.allbinary.game.ag.layer.hud.basic.score
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.ag.layer.hud.basic.NumberStringHud
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory

# extends NumberStringHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ScoreHudWidget <: JObject
    ScoreHudWidget() = new()
end


function initFieldsScoreHudWidget(this::ScoreHudWidget)
    nothing
end


function getInstance(::Type{ScoreHudWidget}, maxscore, location, direction)
        return AllBinary.newScoreHudWidget(maxscore, location, direction, (2 % Int32), AllBinary.getInstance(BasicColorFactory).GREY)
end


function initScoreHudWidget(this::ScoreHudWidget, maxscore, location, direction, bufferZone, basicColor::jOverloadType(:BasicColor))
        jInitBase(:NumberStringHud, this, "Pts ", maxscore, location, direction, bufferZone, basicColor)
        this.updateMaxHeight = (14 % Int32)
        nothing
end

function newScoreHudWidget(maxscore, location, direction, bufferZone, basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(ScoreHudWidget)
    this = ScoreHudWidget()
    initScoreHudWidget(this, maxscore, location, direction, bufferZone, basicColor)
    this
end


function updateMeasurement(this::ScoreHudWidget, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.updateMaxWidth = AllBinary.getSize(font) * (5 % Int32)
        jSuperInvoke(AllBinary.updateMeasurement, NumberStringHud, this, graphics)
        nothing
end

