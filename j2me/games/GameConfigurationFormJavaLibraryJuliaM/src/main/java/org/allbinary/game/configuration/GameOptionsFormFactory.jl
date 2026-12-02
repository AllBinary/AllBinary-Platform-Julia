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
# package org.allbinary.game.configuration
# java-import javax.microedition.lcdui.CommandListener
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.displayable.screen.CommandForm
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings

mutable struct GameOptionsFormFactory <: JObject
    logUtil::Any
    GameOptionsFormFactory() = new(nothing)
end

const GameOptionsFormFactory_instanceValue = Ref{Any}(nothing)
const GameOptionsFormFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GameOptionsFormFactory})
    if !GameOptionsFormFactory_instanceSet[]
        GameOptionsFormFactory_instanceSet[] = true
        GameOptionsFormFactory_instanceValue[] = AllBinary.newGameOptionsFormFactory()
    end
    GameOptionsFormFactory_instanceValue[]
end
function staticSet_instance(::Type{GameOptionsFormFactory}, value)
    GameOptionsFormFactory_instanceSet[] = true
    GameOptionsFormFactory_instanceValue[] = value
end

function initFieldsGameOptionsFormFactory(this::GameOptionsFormFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    nothing
end


function initGameOptionsFormFactory(this::GameOptionsFormFactory)
        initFieldsGameOptionsFormFactory(this)
        nothing
        nothing
end

function newGameOptionsFormFactory()
    initializeJavaClass(GameOptionsFormFactory)
    this = GameOptionsFormFactory()
    initGameOptionsFormFactory(this)
    this
end


function getInstance(::Type{GameOptionsFormFactory})
        return staticGet_instance(GameOptionsFormFactory)
end


function init(this::GameOptionsFormFactory, commandListener::jOverloadType(:CommandListener), title, backgrounBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        try
            return AllBinary.newGameOptionsForm(commandListener, title, backgrounBasicColor, foregroundBasicColor)
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.INIT, e)
            return AllBinary.getNullCommandForm(CommandForm)
        end
end

