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
# package org.allbinary.game.ag.layer.hud.basic
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.business.advertisement.GameAdStateFactory
# java-import org.allbinary.canvas.Processor
# java-import org.allbinary.game.GameAdState
# java-import org.allbinary.game.ag.layer.hud.basic.notification.GameNotification
# java-import org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud
# java-import org.allbinary.game.layer.hud.event.GameNotificationEventHandler
# java-import org.allbinary.graphics.CustomGPoint
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.time.GameTickTimeDelayHelper
# java-import org.allbinary.time.GameTickTimeDelayHelperFactory
# java-import org.allbinary.time.TimeDelayHelper
# java-import org.allbinary.util.CircularIndexUtil
# java-interfaces PlayerGameNotificationHud UpdateMyFontInterface

# extends GameNotificationHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PlayerGameNotificationHud <: JObject
    gameTickTimeDelayHelper::Any
    EMPTY_STRING::Any
    displayInfo::Any
    timeDelayHelper::Any
    circularIndexUtil::Any
    gameNotification::Any
    permanentGameNotification::Any
    setAndRemoveProcessor::Any
    nextUnremoveableProcessor::Any
    processor::Any
    PERMANENT_GAME_NOTIFICATION::Any
    lastString::Any
    string::Any
    point::Any
    width::Int32
    PlayerGameNotificationHud() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, Int32(0))
end


function initFieldsPlayerGameNotificationHud(this::PlayerGameNotificationHud)
    this.gameTickTimeDelayHelper = AllBinary.getInstance(GameTickTimeDelayHelperFactory)
    this.EMPTY_STRING = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
    this.timeDelayHelper = AllBinary.newTimeDelayHelper((0 % Int32))
    
    this.gameNotification = AllBinary.newGameNotification()
    this.permanentGameNotification = AllBinary.newGameNotification()
    this.setAndRemoveProcessor = AllBinary.newSetAndRemoveProcessor(this)
    this.nextUnremoveableProcessor = AllBinary.newNextUnremoveableProcessor(this)
    this.processor = AllBinary.getInstance(Processor)
    this.PERMANENT_GAME_NOTIFICATION = "Permanent Game Notification: "
    this.lastString = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.string = this.EMPTY_STRING
    this.point = staticGet_NULL_CUSTOM_POINT(CustomGPoint)
    
    nothing
end


function initPlayerGameNotificationHud(this::PlayerGameNotificationHud, location, direction, bufferZone, basicColor::jOverloadType(:BasicColor))
        jInitBase(:GameNotificationHud, this, location, direction, bufferZone, basicColor)
        initFieldsPlayerGameNotificationHud(this)
        this.circularIndexUtil = AllBinary.createInstance(CircularIndexUtil, (0 % Int32))
        local gameNotificationEventHandler = AllBinary.getInstance(GameNotificationEventHandler)
        AllBinary.removeAllListeners(gameNotificationEventHandler)
        AllBinary.addListenerInterface(gameNotificationEventHandler, this)
        nothing
end

function newPlayerGameNotificationHud(location, direction, bufferZone, basicColor::jOverloadType(:BasicColor))
    initializeJavaClass(PlayerGameNotificationHud)
    this = PlayerGameNotificationHud()
    initPlayerGameNotificationHud(this, location, direction, bufferZone, basicColor)
    this
end


function updateMeasurement(this::PlayerGameNotificationHud, graphics::jOverloadType(:Graphics))
        try
            jSuperInvoke(AllBinary.updateMeasurement, GameNotificationHud, this, graphics)
            local font = AllBinary.getFont(graphics)
            this.width = AllBinary.stringWidth(font, this.string)
            AllBinary.process(this.processor)
            this.processor = AllBinary.getInstance(Processor)
        catch e
            local logUtil = AllBinary.getInstance(LogUtil)
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(logUtil, commonStrings.EXCEPTION, this, commonStrings.UPDATE, e)
        end
        nothing
end


function getPoint(this::PlayerGameNotificationHud, x, y)
        this.point = AllBinary.getInstance3(CustomGPoint, (0 % Int32), (0 % Int32))
        AllBinary.setX(this.point, x)
        AllBinary.setY(this.point, y)
        return this.point
end


function add(this::PlayerGameNotificationHud, string, seconds::jOverloadType(:Integer), basicColor::jOverloadType(:BasicColor), permanent::jOverloadType(:Boolean))
        if AllBinary.booleanValue(permanent)
            if this.lastString != string
                this.lastString = string
                AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.PERMANENT_GAME_NOTIFICATION), string)), this, this.commonStrings.ADD)
            end
            AllBinary.add(this.permanentGameNotification, string, seconds, basicColor)
            AllBinary.setSize(this.circularIndexUtil, AllBinary.getSize(this.permanentGameNotification))
        else
            AllBinary.add(this.gameNotification, string, seconds, basicColor)
        end
        nothing
end


function processTick(this::PlayerGameNotificationHud)
        if AllBinary.isTime(this.timeDelayHelper, this.gameTickTimeDelayHelper.startTime)
            local gameAdState = AllBinary.getCurrentInstance(AllBinary.getInstance(GameAdStateFactory))
            if AllBinary.isShowingAtLocation(gameAdState, AllBinary.getLocation(this))
                this.offsetY = -(54 % Int32)
            else
                this.offsetY = (0 % Int32)
            end
            if AllBinary.getSize(this.gameNotification) > (0 % Int32)
                AllBinary.setAndRemove(this)
            elseif AllBinary.getSize(this.permanentGameNotification) > (0 % Int32)
                AllBinary.setNextUnremoveable(this)
            else
                this.string = this.EMPTY_STRING
            end
        end
        nothing
end


function setAndRemove(this::PlayerGameNotificationHud)
        this.string = (AllBinary.removeAt(this.gameNotification.stringList, (0 % Int32)))
        this.processor = this.setAndRemoveProcessor
        nothing
end


function setAndRemoveProcess(this::PlayerGameNotificationHud)
        AllBinary.setX(this, (AllBinary.getLastWidth(this.displayInfo) - this.width) >> (1 % Int32))
        AllBinary.setX(this.point, AllBinary.getX(this))
        AllBinary.setY(this.point, AllBinary.getY(this))
        local time = (AllBinary.removeAt(this.gameNotification.timeList, (0 % Int32)))
        local iTime::Int32 = AllBinary.intValue(time) * (1000 % Int32)
        if iTime == (0 % Int32)
            iTime = (500 % Int32)
        end
        this.timeDelayHelper.delay = iTime
        AllBinary.setBasicColorP(this, (AllBinary.removeAt(this.gameNotification.colorList, (0 % Int32))))
        nothing
end


function setNextUnremoveable(this::PlayerGameNotificationHud)
        local index::Int32 = AllBinary.getIndex(this.circularIndexUtil)
        this.string = (this.permanentGameNotification.stringList.objectArray[index + 1])
        this.processor = this.nextUnremoveableProcessor
        nothing
end


function setNextUnremoveableProcess(this::PlayerGameNotificationHud)
        local index::Int32 = AllBinary.getIndex(this.circularIndexUtil)
        AllBinary.setX(this, (AllBinary.getLastWidth(this.displayInfo) - this.width) >> (1 % Int32))
        AllBinary.setX(this.point, AllBinary.getX(this))
        AllBinary.setY(this.point, AllBinary.getY(this))
        local time = (this.permanentGameNotification.timeList.objectArray[index + 1])
        this.timeDelayHelper.delay = AllBinary.intValue(time) * (1000 % Int32)
        AllBinary.setBasicColorP(this, (this.permanentGameNotification.colorList.objectArray[index + 1]))
        AllBinary.next(this.circularIndexUtil)
        nothing
end


function clear(this::PlayerGameNotificationHud)
        AllBinary.clear(this.gameNotification)
        AllBinary.clear(this.permanentGameNotification)
        nothing
end


function paint(this::PlayerGameNotificationHud, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        jSuperInvoke(AllBinary.paintString, GameNotificationHud, this, graphics, this.string)
        nothing
end

