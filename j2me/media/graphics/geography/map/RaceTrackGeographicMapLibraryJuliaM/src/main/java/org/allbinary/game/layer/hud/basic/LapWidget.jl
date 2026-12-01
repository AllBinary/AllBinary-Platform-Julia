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

# extends BasicHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LapWidget <: JObject
    LAP_STR::Any
    OF_STR::Any
    string::Any
    LapWidget() = new()
end


function initFieldsLapWidget(this::LapWidget)
    this.LAP_STR = nothing
    this.OF_STR = nothing
    this.string = nothing
    this.LAP_STR = "Lap "
    this.OF_STR = " of "
    this.string = AllBinary.getInstance(StringUtil).EMPTY_STRING
    nothing
end


function initLapWidget(this::LapWidget, location, direction, basicColor)
        initBasicHud(this, location, direction, Int32(2), basicColor)
        initFieldsLapWidget(this)
        this.updateMaxHeight = Int32(15)
        this.updateMaxWidth = Int32(40)
        nothing
end

function newLapWidget(location, direction, basicColor)
    this = LapWidget()
    initLapWidget(this, location, direction, basicColor)
    this
end


function update(this::LapWidget, lapInfo)
        local stringBuffer = newStringMaker()
        AllBinary.delete(stringBuffer, Int32(0), AllBinary.length(stringBuffer))
        AllBinary.append(stringBuffer, this.LAP_STR)
        AllBinary.appendint(stringBuffer, ((AllBinary.getCurrentLap(lapInfo)) % Int32))
        AllBinary.append(stringBuffer, this.OF_STR)
        AllBinary.appendint(stringBuffer, ((AllBinary.getTotalLaps(lapInfo)) % Int32))
        this.string = AllBinary.toString(stringBuffer)
        nothing
end


function paint(this::LapWidget, graphics)
        AllBinary.paintString(this, graphics, this.string)
        nothing
end

