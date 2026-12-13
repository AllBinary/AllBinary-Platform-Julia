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
# package org.allbinary.game.layer.hud.basic
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.game.graphics.hud.BasicHud
# java-import org.allbinary.game.layer.hud.LapInfo
# java-import org.allbinary.graphics.color.BasicColor

# extends BasicHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LapWidget <: JObject
    LAP_STR_pLapWidget::Any
    OF_STR_pLapWidget::Any
    string_pLapWidget::Any
    LapWidget() = new(nothing, nothing, nothing)
end


function initFieldsLapWidget(this::LapWidget)
    this.LAP_STR_pLapWidget = "Lap "
    this.OF_STR_pLapWidget = " of "
    this.string_pLapWidget = AllBinary.getInstance(StringUtil).EMPTY_STRING
    nothing
end


function initLapWidget(this::LapWidget, location, direction, basicColor::jOverloadType(:BasicColor))
        jInitBase(:BasicHud, this, location, direction, (2 % Int32), basicColor)
        initFieldsLapWidget(this)
        this.updateMaxHeight = (15 % Int32)
        this.updateMaxWidth = (40 % Int32)
        nothing
end

function newLapWidget(location, direction, basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(LapWidget)
    this = LapWidget()
    initLapWidget(this, location, direction, basicColor)
    this
end


function update(this::LapWidget, lapInfo::jOverloadType(:LapInfo))
        local stringBuffer = AllBinary.newStringMaker()
        AllBinary.delete(stringBuffer, (0 % Int32), AllBinary.length(stringBuffer))
        AllBinary.append(stringBuffer, this.LAP_STR_pLapWidget)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.getCurrentLap(lapInfo)))
        AllBinary.append(stringBuffer, this.OF_STR_pLapWidget)
        AllBinary.appendint(stringBuffer, jNarrow(Int32, AllBinary.getTotalLaps(lapInfo)))
        this.string_pLapWidget = AllBinary.toString(stringBuffer)
        nothing
end


function paint(this::LapWidget, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paintString, BasicHud, this, graphics, this.string_pLapWidget)
        nothing
end

