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
# package org.allbinary.game.ag.layer.hud.basic.notification
# java-import org.allbinary.game.layer.hud.event.GameNotificationEvent
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.java.bool.BooleanFactory
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct GameNotification <: JObject
    stringList::Any
    timeList::Any
    colorList::Any
    GameNotification() = new(nothing, nothing, nothing)
end

const GameNotification_NULL_GAME_NOTIFICATION_EVENTValue = Ref{Any}(nothing)
const GameNotification_NULL_GAME_NOTIFICATION_EVENTSet = Ref(false)
function staticGet_NULL_GAME_NOTIFICATION_EVENT(::Type{GameNotification})
    if !GameNotification_NULL_GAME_NOTIFICATION_EVENTSet[]
        GameNotification_NULL_GAME_NOTIFICATION_EVENTSet[] = true
        GameNotification_NULL_GAME_NOTIFICATION_EVENTValue[] = AllBinary.newGameNotificationEvent(AllBinary.getInstance(NullUtil).NULL_OBJECT, AllBinary.getInstance(StringUtil).EMPTY_STRING, (0 % Int32), AllBinary.getInstance(BasicColorFactory).RED, AllBinary.getInstance(BooleanFactory).FALSE)
    end
    GameNotification_NULL_GAME_NOTIFICATION_EVENTValue[]
end
function staticSet_NULL_GAME_NOTIFICATION_EVENT(::Type{GameNotification}, value)
    GameNotification_NULL_GAME_NOTIFICATION_EVENTSet[] = true
    GameNotification_NULL_GAME_NOTIFICATION_EVENTValue[] = value
end

function initFieldsGameNotification(this::GameNotification)
    this.stringList = AllBinary.newBasicArrayListD()
    this.timeList = AllBinary.newBasicArrayListD()
    this.colorList = AllBinary.newBasicArrayListD()
    nothing
end

function initGameNotification(this::GameNotification)
    initFieldsGameNotification(this)
end

function newGameNotification()
    this = GameNotification()
    initGameNotification(this)
    this
end


function add(this::GameNotification, string, seconds::jOverloadType(:Integer), basicColor::jOverloadType(:BasicColor))
        if !AllBinary.contains(this.stringList, string)
            AllBinary.add(this.stringList, string)
            AllBinary.add(this.timeList, seconds)
            AllBinary.add(this.colorList, basicColor)
        end
        nothing
end


function clear(this::GameNotification)
        AllBinary.clear(this.stringList)
        AllBinary.clear(this.timeList)
        AllBinary.clear(this.colorList)
        nothing
end


function getSize(this::GameNotification)
        return AllBinary.size(this.stringList)
end

