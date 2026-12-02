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
# package org.allbinary.game.score.displayable
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.TextField
# java-import org.allbinary.PostGameCommandFactory
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.game.score.HighScore
# java-import org.allbinary.game.score.HighScoresHelperBaseInterface
# java-import org.allbinary.game.score.HighScoresFactoryInterface
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.form.item.CustomTextBox
# java-import org.allbinary.graphics.paint.NullPaintable
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.graphics.paint.SimpleTextPaintable
# java-import org.allbinary.input.event.VirtualKeyboardEventHandler
# java-import org.allbinary.logic.system.os.GenericOperatingSystem
# java-import org.allbinary.logic.system.os.OperatingSystemFactory
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory

# extends CustomTextBox: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HighScoreTextBox <: JObject
    virtualKeyboardEventHandler::Any
    highScoreUtil::Any
    pleaseWait::Any
    paintable::Any
    submitted::Bool
    HighScoreTextBox() = new(nothing, nothing, nothing, nothing, false)
end


function initFieldsHighScoreTextBox(this::HighScoreTextBox)
    this.virtualKeyboardEventHandler = AllBinary.getInstance(VirtualKeyboardEventHandler)
    
    this.pleaseWait = AllBinary.newSimpleTextPaintable(this.commonStrings.PLEASE_WAIT, AllBinary.getInstance(BasicColorFactory).WHITE)
    this.paintable = AllBinary.getInstance(NullPaintable)
    this.submitted = false
    nothing
end


function initHighScoreTextBox(this::HighScoreTextBox, highScoresFactoryInterface::jOverloadType(:HighScoresFactoryInterface), highScoresHelper::jOverloadType(:HighScoresHelperBaseInterface), abeClientInformation::jOverloadType(:AbeClientInformationInterface), gameInfo::jOverloadType(:GameInfo), cmdListener::jOverloadType(:CommandListener), name, highScore::jOverloadType(:HighScore), backgrounBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:CustomTextBox, this, cmdListener, "New High Score Enter Name:", name, (12 % Int32), staticGet_ANY(TextField), AllBinary.getDefaultFont(Font), backgrounBasicColor, foregroundBasicColor)
        initFieldsHighScoreTextBox(this)
        this.highScoreUtil = AllBinary.newHighScoreUtil(highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore)
        local operatingSystemInterface = AllBinary.getOperatingSystemInstance(AllBinary.getInstance(OperatingSystemFactory))
        if AllBinary.isOverScan(operatingSystemInterface)
            local username = AllBinary.getUserName(AllBinary.getInstance(InApplicationPurchaseFactory))
            AllBinary.setString(AllBinary.getTextFieldItem(this), username)
        end
        nothing
end

function newHighScoreTextBox(highScoresFactoryInterface::jOverloadType(:HighScoresFactoryInterface), highScoresHelper::jOverloadType(:HighScoresHelperBaseInterface), abeClientInformation::jOverloadType(:AbeClientInformationInterface), gameInfo::jOverloadType(:GameInfo), cmdListener::jOverloadType(:CommandListener), name, highScore::jOverloadType(:HighScore), backgrounBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(HighScoreTextBox)
    this = HighScoreTextBox()
    initHighScoreTextBox(this, highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore, backgrounBasicColor, foregroundBasicColor)
    this
end


function initCommands(this::HighScoreTextBox, cmdListener::jOverloadType(:CommandListener))
        AllBinary.removeAllCommands(this)
        AllBinary.addCommands(AllBinary.getInstance(PostGameCommandFactory), this)
        AllBinary.addCommand(this, staticGet_SUBMIT_TEXTBOX_COMMAND(HighScoreUtil))
        AllBinary.setCommandListener(this, cmdListener)
        nothing
end


function open(this::HighScoreTextBox)
        AllBinary.open(this.virtualKeyboardEventHandler)
        this.paintable = AllBinary.getInstance(NullPaintable)
        jSuperInvoke(AllBinary.open, CustomTextBox, this)
        nothing
end


function close(this::HighScoreTextBox)
        AllBinary.close(this.virtualKeyboardEventHandler)
        this.paintable = this.pleaseWait
        AllBinary.onChangeRepaint(this.repaintBehavior, this)
        jSuperInvoke(AllBinary.close, CustomTextBox, this)
        AllBinary.removeCommand(this, staticGet_SUBMIT_TEXTBOX_COMMAND(HighScoreUtil))
        AllBinary.update(this)
        if this.submitted
            AllBinary.saveHighScore(this.highScoreUtil)
        else
            nothing
        end
        this.paintable = AllBinary.getInstance(NullPaintable)
        AllBinary.onChangeRepaint(this.repaintBehavior, this)
        nothing
end


function update(this::HighScoreTextBox)
        local name = AllBinary.getString(AllBinary.getTextFieldItem(this))
        AllBinary.update(this.highScoreUtil, name)
        jSuperInvoke(AllBinary.update, CustomTextBox, this)
        nothing
end


function paint(this::HighScoreTextBox, graphics::jOverloadType(:Graphics))
        jSuperInvoke(AllBinary.paint, CustomTextBox, this, graphics)
        AllBinary.paint(this.paintable, graphics)
        nothing
end


function saveHighScore(this::HighScoreTextBox)
        AllBinary.saveHighScore(this.highScoreUtil)
        nothing
end


function submit(this::HighScoreTextBox)
        AllBinary.submit(this.highScoreUtil, this)
        nothing
end

