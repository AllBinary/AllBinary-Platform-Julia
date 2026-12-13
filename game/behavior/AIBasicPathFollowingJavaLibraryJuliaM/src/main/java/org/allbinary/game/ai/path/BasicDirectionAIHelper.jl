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
# package org.allbinary.game.ai.path
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.direction.Direction
# java-import org.allbinary.direction.DirectionFactory
# java-import org.allbinary.math.AngleIncrementInfo
# java-import org.allbinary.math.AngleInfo

mutable struct BasicDirectionAIHelper <: JObject
    name_pBasicDirectionAIHelper::Any
    angleInfo_pBasicDirectionAIHelper::Any
    BasicDirectionAIHelper() = new(nothing, nothing)
end


function initFieldsBasicDirectionAIHelper(this::BasicDirectionAIHelper)
    
    
    nothing
end


function initBasicDirectionAIHelper(this::BasicDirectionAIHelper, name, angleInfo::jOverloadType(:AngleInfo))
        initFieldsBasicDirectionAIHelper(this)
        this.name_pBasicDirectionAIHelper = name
        this.angleInfo_pBasicDirectionAIHelper = angleInfo
        nothing
end

function newBasicDirectionAIHelper(name, angleInfo::jOverloadType(:AngleInfo))
    initializeJavaClass(BasicDirectionAIHelper)
    this = BasicDirectionAIHelper()
    initBasicDirectionAIHelper(this, name, angleInfo)
    this
end


function turnAI(this::BasicDirectionAIHelper, frame)
        local keyDirection::Int32 = -(1 % Int32)
        local directionAngle::Int32 = AllBinary.getFrameAngle(AllBinary.getAngleIncrementInfo(this.angleInfo_pBasicDirectionAIHelper), frame)
        local angle::Int16 = AllBinary.getAngle(this.angleInfo_pBasicDirectionAIHelper)
        local degrees::Int32 = Base.abs(directionAngle - jNarrow(Int32, angle))
        if degrees < (180 % Int32)
            if jNarrow(Int32, angle) > directionAngle
                keyDirection = staticGet_LEFT(Canvas)
            elseif jNarrow(Int32, angle) < directionAngle
                keyDirection = staticGet_RIGHT(Canvas)
            end
        else
            if jNarrow(Int32, angle) > directionAngle
                keyDirection = staticGet_RIGHT(Canvas)
            elseif jNarrow(Int32, angle) < directionAngle
                keyDirection = staticGet_LEFT(Canvas)
            end
        end
        return keyDirection
end


function getAIKeyPressed(this::BasicDirectionAIHelper, frame::jOverloadType(:Integer))
        local angle::Int16 = jNarrow(Int16, AllBinary.getFrameAngle(AllBinary.getAngleIncrementInfo(this.angleInfo_pBasicDirectionAIHelper), AllBinary.intValue(frame)))
        if AllBinary.getAngle(this.angleInfo_pBasicDirectionAIHelper) != angle
            return AllBinary.turnAI(this, AllBinary.intValue(frame))
        else
            return staticGet_UP(Canvas)
        end
end


function getAIKeyPressedFromDirection(this::BasicDirectionAIHelper, geographicMapDirectionData::jOverloadType(:Direction))
        local keyDirection::Int32 = -(1 % Int32)
        local angleIncrementInfo = AllBinary.getAngleIncrementInfo(this.angleInfo_pBasicDirectionAIHelper)
        local directionFactory = AllBinary.getInstance(DirectionFactory)
        if geographicMapDirectionData === directionFactory.DOWN
            keyDirection = AllBinary.getAIKeyPressed(this, angleIncrementInfo.DOWN_FRAME)
        elseif geographicMapDirectionData === directionFactory.UP
            keyDirection = AllBinary.getAIKeyPressed(this, angleIncrementInfo.UP_FRAME)
        elseif geographicMapDirectionData === directionFactory.LEFT
            keyDirection = AllBinary.getAIKeyPressed(this, angleIncrementInfo.LEFT_FRAME)
        elseif geographicMapDirectionData === directionFactory.RIGHT
            keyDirection = AllBinary.getAIKeyPressed(this, angleIncrementInfo.RIGHT_FRAME)
        end
        return keyDirection
end


function getAngleInfoP(this::BasicDirectionAIHelper)
        return this.angleInfo_pBasicDirectionAIHelper
end


function getName(this::BasicDirectionAIHelper)
        return this.name_pBasicDirectionAIHelper
end

