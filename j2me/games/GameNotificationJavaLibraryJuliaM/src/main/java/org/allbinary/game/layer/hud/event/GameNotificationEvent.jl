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
# package org.allbinary.game.layer.hud.event
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.util.event.AllBinaryEventObject

# extends AllBinaryEventObject: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GameNotificationEvent <: JObject
    string::Any
    seconds::Any
    basicColor::Any
    removeable::Any
    GameNotificationEvent() = new(nothing, nothing, nothing, nothing)
end


function initFieldsGameNotificationEvent(this::GameNotificationEvent)
    this.string = AllBinary.getInstance(StringUtil).EMPTY_STRING
    
    this.basicColor = AllBinary.getInstance(BasicColorFactory).BLACK
    
    nothing
end


function initGameNotificationEvent(this::GameNotificationEvent, anyType, string, seconds::jOverloadType(:Integer), basicColor::jOverloadType(:BasicColor), permanent::jOverloadType(:Boolean))
        jInitBase(:AllBinaryEventObject, this, anyType)
        initFieldsGameNotificationEvent(this)
        AllBinary.setString(this, string)
        this.seconds = seconds
        AllBinary.setBasicColorP(this, basicColor)
        this.removeable = permanent
        nothing
end

function newGameNotificationEvent(anyType, string, seconds::jOverloadType(:Integer), basicColor::jOverloadType(:BasicColor), permanent::jOverloadType(:Boolean))
    initializeJavaClass(GameNotificationEvent)
    this = GameNotificationEvent()
    initGameNotificationEvent(this, anyType, string, seconds, basicColor, permanent)
    this
end


function getString(this::GameNotificationEvent)
        return this.string
end


function getSeconds(this::GameNotificationEvent)
        return this.seconds
end


function getBasicColorP(this::GameNotificationEvent)
        return this.basicColor
end


function getPermanent(this::GameNotificationEvent)
        return this.removeable
end


function setString(this::GameNotificationEvent, string)
        this.string = string
        nothing
end


function setBasicColorP(this::GameNotificationEvent, basicColor::jOverloadType(:BasicColor))
        this.basicColor = basicColor
        nothing
end

