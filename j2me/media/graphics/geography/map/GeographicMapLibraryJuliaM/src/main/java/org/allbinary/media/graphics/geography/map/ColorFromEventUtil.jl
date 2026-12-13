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
# package org.allbinary.media.graphics.geography.map
# java-import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory

mutable struct ColorFromEventUtil <: JObject
    YELLOW_pColorFromEventUtil::Any
    COLOR_INT::Int32
    ColorFromEventUtil() = new(nothing, Int32(0))
end

const ColorFromEventUtil_instanceValue = Ref{Any}(nothing)
const ColorFromEventUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{ColorFromEventUtil})
    if !ColorFromEventUtil_instanceSet[]
        ColorFromEventUtil_instanceSet[] = true
        ColorFromEventUtil_instanceValue[] = AllBinary.newColorFromEventUtil()
    end
    ColorFromEventUtil_instanceValue[]
end
function staticSet_instance(::Type{ColorFromEventUtil}, value)
    ColorFromEventUtil_instanceSet[] = true
    ColorFromEventUtil_instanceValue[] = value
end

function initFieldsColorFromEventUtil(this::ColorFromEventUtil)
    this.YELLOW_pColorFromEventUtil = AllBinary.getInstance(BasicColorFactory).YELLOW
    this.COLOR_INT = AllBinary.intValue(this.YELLOW_pColorFromEventUtil)
    nothing
end

function initColorFromEventUtil(this::ColorFromEventUtil)
    initFieldsColorFromEventUtil(this)
end

function newColorFromEventUtil()
    this = ColorFromEventUtil()
    initColorFromEventUtil(this)
    this
end


function getInstance(::Type{ColorFromEventUtil})
        return staticGet_instance(ColorFromEventUtil)
end


function getForegroundColor(this::ColorFromEventUtil, gameCanvasInterface::jOverloadType(:AllBinaryGameCanvas))
        local color = this.YELLOW_pColorFromEventUtil
        local geographicMapCompositeInterface = (AllBinary.getLayerManager(gameCanvasInterface))
        local geographicMapInterface = AllBinary.getGeographicMapInterface(geographicMapCompositeInterface)[(0 % Int32) + 1]
        if geographicMapInterface !== nothing
            local foregroundBasicColor = AllBinary.getForegroundBasicColor(geographicMapInterface)
            color = foregroundBasicColor
        end
        return color
end

