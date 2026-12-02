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
# package org.allbinary.canvas
# java-import org.allbinary.logic.string.StringMaker

#ActualPlatform
# extends BaseGameStatistics: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GameStatisticsFactory <: JObject
    stringBuffer::Any
    GameStatisticsFactory() = new(nothing)
end

const GameStatisticsFactory_instanceValue = Ref{Any}(nothing)
const GameStatisticsFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GameStatisticsFactory})
    if !GameStatisticsFactory_instanceSet[]
        GameStatisticsFactory_instanceSet[] = true
        GameStatisticsFactory_instanceValue[] = AllBinary.newGameStatisticsFactory()
    end
    GameStatisticsFactory_instanceValue[]
end
function staticSet_instance(::Type{GameStatisticsFactory}, value)
    GameStatisticsFactory_instanceSet[] = true
    GameStatisticsFactory_instanceValue[] = value
end

function initFieldsGameStatisticsFactory(this::GameStatisticsFactory)
    this.stringBuffer = AllBinary.newStringMaker()
    nothing
end

function initGameStatisticsFactory(this::GameStatisticsFactory)
    jInitBase(:BaseGameStatistics, this)
    initFieldsGameStatisticsFactory(this)
end

function newGameStatisticsFactory()
    this = GameStatisticsFactory()
    initGameStatisticsFactory(this)
    this
end


function getInstance(::Type{GameStatisticsFactory})
        return staticGet_instance(GameStatisticsFactory)
end


function add(this::GameStatisticsFactory, string)
        if AllBinary.length(this.stringBuffer) > (12000 % Int32)
            AllBinary.delete(this.stringBuffer, (0 % Int32), AllBinary.length(this.stringBuffer))
            AllBinary.append(this.stringBuffer, "Old Stats Cleared")
        end
        AllBinary.append(this.stringBuffer, string)
        nothing
end


function toString(this::GameStatisticsFactory)
        return AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), jSuperInvoke(AllBinary.toString, BaseGameStatistics, this)), AllBinary.toString(this.stringBuffer)))
end

