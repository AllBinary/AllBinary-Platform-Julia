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
# package org.allbinary.math
# java-import jsinterop.annotations.JsType
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonPhoneStrings
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.string.CommonStrings
# java-import jsinterop.annotations.JsMethod
# java-import jsinterop.annotations.JsConstructor
# java-import jsinterop.annotations.JsProperty

mutable struct AngleFactory <: JObject
    logUtil::Any
    TOTAL_ANGLE::Int16
    QUARTER_TOTAL_ANGLE::Int16
    angleArray::Any
    NEGATIVE_ONE::Int16
    NOT_ANGLE::Any
    DOWN::Any
    UP::Any
    LEFT::Any
    RIGHT::Any
    frameUtil::Any
    AngleFactory() = new(nothing, Int16(0), Int16(0), nothing, Int16(0), nothing, nothing, nothing, nothing, nothing, nothing)
end

const AngleFactory_instanceValue = Ref{Any}(nothing)
const AngleFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{AngleFactory})
    if !AngleFactory_instanceSet[]
        AngleFactory_instanceSet[] = true
        AngleFactory_instanceValue[] = AllBinary.newAngleFactory()
    end
    AngleFactory_instanceValue[]
end
function staticSet_instance(::Type{AngleFactory}, value)
    AngleFactory_instanceSet[] = true
    AngleFactory_instanceValue[] = value
end

function initFieldsAngleFactory(this::AngleFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.TOTAL_ANGLE = (360 % Int32)
    this.QUARTER_TOTAL_ANGLE = (90 % Int32)
    this.angleArray = jNewArray(Any, jNarrow(Int32, this.TOTAL_ANGLE), nothing)
    this.NEGATIVE_ONE = jNarrow(Int16, -(1 % Int32))
    this.NOT_ANGLE = AllBinary.newNamedAngle(this.NEGATIVE_ONE, AllBinary.getInstance(CommonStrings).EMPTY)
    
    
    
    
    this.frameUtil = AllBinary.getInstance(FrameUtil)
    nothing
end


function getInstance(::Type{AngleFactory})
        return staticGet_instance(AngleFactory)
end


function initAngleFactory(this::AngleFactory)
        initFieldsAngleFactory(this)
        local commonPhoneStrings = AllBinary.getInstance(CommonPhoneStrings)
        local total::Int16 = jNarrow(Int16, jArrayLength(this.angleArray))
        this.UP = AllBinary.newNamedAngle(jNarrow(Int16, (0 % Int32)), commonPhoneStrings.UP)
        this.angleArray[(0 % Int32) + 1] = this.UP
        let
            local index::Int32 = (1 % Int32)
            while index < (90 % Int32)
            try
            this.angleArray[index + 1] = AllBinary.newAngle(jNarrow(Int16, index))
            finally
                index += Int32(1)
            end
            end
        end
        this.RIGHT = AllBinary.newNamedAngle(jNarrow(Int16, (90 % Int32)), commonPhoneStrings.RIGHT)
        this.angleArray[(90 % Int32) + 1] = this.RIGHT
        let
            index = (91 % Int32)
            while index < (180 % Int32)
            try
            this.angleArray[index + 1] = AllBinary.newAngle(jNarrow(Int16, index))
            finally
                index += Int32(1)
            end
            end
        end
        this.DOWN = AllBinary.newNamedAngle(jNarrow(Int16, (180 % Int32)), commonPhoneStrings.DOWN)
        this.angleArray[(180 % Int32) + 1] = this.DOWN
        let
            index = (181 % Int32)
            while index < (270 % Int32)
            try
            this.angleArray[index + 1] = AllBinary.newAngle(jNarrow(Int16, index))
            finally
                index += Int32(1)
            end
            end
        end
        this.LEFT = AllBinary.newNamedAngle(jNarrow(Int16, (270 % Int32)), commonPhoneStrings.LEFT)
        this.angleArray[(270 % Int32) + 1] = this.LEFT
        let
            index = (271 % Int32)
            while index < jNarrow(Int32, total)
            try
            this.angleArray[index + 1] = AllBinary.newAngle(jNarrow(Int16, index))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

function newAngleFactory()
    initializeJavaClass(AngleFactory)
    this = AngleFactory()
    initAngleFactory(this)
    this
end


function getAt(this::AngleFactory, index)
        local adjustedIndex::Int32 = jNarrow(Int32, AllBinary.adjustAngleToFrameAngle(this.frameUtil, index))
        return this.angleArray[adjustedIndex + 1]
end


function getClosestDirection(this::AngleFactory, angle)
        if (angle >= (315 % Int32) && angle < (360 % Int32)) || (angle >= (0 % Int32) && angle < (45 % Int32))
            return this.UP
        elseif angle >= (45 % Int32) && angle < (135 % Int32)
            return this.RIGHT
        elseif angle >= (135 % Int32) && angle < (225 % Int32)
            return this.DOWN
        elseif angle >= (225 % Int32) && angle < (315 % Int32)
            return this.LEFT
        end
        throw(jNewException("RuntimeException", ""))
end


function getGeneralDirection(this::AngleFactory)
        return this.NOT_ANGLE
end


function main(::Type{AngleFactory}, args)
        local stringMaker = AllBinary.newStringMaker()
        local angleFactory = AllBinary.getInstance(AngleFactory)
        let
            local index::Int32 = (0 % Int32)
            while index < (360 % Int32)
            try
            AllBinary.append(AllBinary.appendshort(AllBinary.append(AllBinary.appendint(stringMaker, index), AllBinary.getInstance(CommonSeps).FORWARD_SLASH), jNarrow(Int16, AllBinary.getValue(AllBinary.getClosestDirection(angleFactory, index)))), AllBinary.getInstance(CommonSeps).NEW_LINE)
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.putF(AllBinary.getInstance(LogUtil), AllBinary.toString(stringMaker), "main", "main")
        nothing
end

