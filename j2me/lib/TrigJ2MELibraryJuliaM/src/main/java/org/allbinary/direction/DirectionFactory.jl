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
# package org.allbinary.direction
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonPhoneStrings
# java-import org.allbinary.string.CommonSeps

mutable struct DirectionFactory <: JObject
    NAME::Any
    LEFT::Any
    RIGHT::Any
    DOWN::Any
    UP::Any
    UP_LEFT::Any
    UP_RIGHT::Any
    DOWN_LEFT::Any
    DOWN_RIGHT::Any
    NOT_BORDERED_WITH::Any
    NO_DIRECTION::Any
    TOP::Any
    BOTTOM::Any
    ALL_DIRECTION::Any
    DirectionFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const DirectionFactory_instanceValue = Ref{Any}(nothing)
const DirectionFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{DirectionFactory})
    if !DirectionFactory_instanceSet[]
        DirectionFactory_instanceSet[] = true
        DirectionFactory_instanceValue[] = AllBinary.newDirectionFactory()
    end
    DirectionFactory_instanceValue[]
end
function staticSet_instance(::Type{DirectionFactory}, value)
    DirectionFactory_instanceSet[] = true
    DirectionFactory_instanceValue[] = value
end

function initFieldsDirectionFactory(this::DirectionFactory)
    this.NAME = "DIRECTION"
    this.LEFT = AllBinary.newDirection(AllBinary.getInstance(CommonPhoneStrings).LEFT, "WEST", (0 % Int32), (1 % Int32))
    this.RIGHT = AllBinary.newDirection(AllBinary.getInstance(CommonPhoneStrings).RIGHT, "EAST", (1 % Int32), (0 % Int32))
    this.DOWN = AllBinary.newDirection(AllBinary.getInstance(CommonPhoneStrings).DOWN, "SOUTH", (2 % Int32), (0 % Int32))
    this.UP = AllBinary.newDirection(AllBinary.getInstance(CommonPhoneStrings).UP, "NORTH", (3 % Int32), (0 % Int32))
    
    
    
    
    this.NOT_BORDERED_WITH = AllBinary.newDirection("NOT_BORDERED_WITH", "NOT_BORDERED_WITH", (8 % Int32), (0 % Int32))
    this.NO_DIRECTION = AllBinary.newDirection("NO_DIRECTION", "NO_DIRECTION", (9 % Int32), (0 % Int32))
    this.TOP = AllBinary.newDirection("TOP", "TOP", (10 % Int32), (0 % Int32))
    this.BOTTOM = AllBinary.newDirection("BOTTOM", "BOTTOM", (11 % Int32), (0 % Int32))
    this.ALL_DIRECTION = AllBinary.newDirection("ALL_DIRECTION", "ALL_DIRECTION", (12 % Int32), (0 % Int32))
    nothing
end


function getInstance(::Type{DirectionFactory})
        return staticGet_instance(DirectionFactory)
end


function initDirectionFactory(this::DirectionFactory)
        initFieldsDirectionFactory(this)
        local stringBuffer = AllBinary.newStringMaker()
        local commonSeps = AllBinary.getInstance(CommonSeps)
        this.UP_LEFT = AllBinary.newDirection("UP LEFT", AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(stringBuffer, AllBinary.getOtherName(this.UP)), commonSeps.SPACE), AllBinary.getOtherName(this.LEFT))), (4 % Int32), (0 % Int32))
        AllBinary.delete(stringBuffer, (0 % Int32), AllBinary.length(stringBuffer))
        this.UP_RIGHT = AllBinary.newDirection("UP RIGHT", AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(stringBuffer, AllBinary.getOtherName(this.UP)), commonSeps.SPACE), AllBinary.getOtherName(this.RIGHT))), (5 % Int32), (0 % Int32))
        AllBinary.delete(stringBuffer, (0 % Int32), AllBinary.length(stringBuffer))
        this.DOWN_LEFT = AllBinary.newDirection("DOWN LEFT", AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(stringBuffer, AllBinary.getOtherName(this.DOWN)), commonSeps.SPACE), AllBinary.getOtherName(this.LEFT))), (6 % Int32), (0 % Int32))
        AllBinary.delete(stringBuffer, (0 % Int32), AllBinary.length(stringBuffer))
        this.DOWN_RIGHT = AllBinary.newDirection("DOWN RIGHT", AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.append(stringBuffer, AllBinary.getOtherName(this.DOWN)), commonSeps.SPACE), AllBinary.getOtherName(this.RIGHT))), (7 % Int32), (0 % Int32))
        nothing
end

function newDirectionFactory()
    initializeJavaClass(DirectionFactory)
    this = DirectionFactory()
    initDirectionFactory(this)
    this
end

