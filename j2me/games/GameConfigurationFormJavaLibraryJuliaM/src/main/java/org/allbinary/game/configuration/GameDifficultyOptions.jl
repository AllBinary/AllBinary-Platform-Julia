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
# java-import javax.microedition.lcdui.Choice
# java-import javax.microedition.lcdui.ChoiceGroup
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.NullImage
# java-import org.allbinary.MIDPUtil
# java-import org.allbinary.game.commands.GameCommandsFactory
# java-import org.allbinary.game.configuration.persistance.GameDifficultyFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.displayable.screen.CommandForm
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList

# extends CommandForm: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GameDifficultyOptions <: JObject
    meUtil::Any
    list::Any
    GameDifficultyOptions() = new(nothing, nothing)
end


function initFieldsGameDifficultyOptions(this::GameDifficultyOptions)
    this.meUtil = AllBinary.getInstance(MIDPUtil)
    
    nothing
end


function initGameDifficultyOptions(this::GameDifficultyOptions, commandListener::jOverloadType(:CommandListener), title, list::jOverloadType(:BasicArrayList), backgrounBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:CommandForm, this, commandListener, title, backgrounBasicColor, foregroundBasicColor)
        initFieldsGameDifficultyOptions(this)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.list = list
        AllBinary.update(this)
        AllBinary.initCommands(this, commandListener)
        local gameDifficultyFactory = AllBinary.getInstance(GameDifficultyFactory)
        AllBinary.setSelectedId(this, AllBinary.getLevel(gameDifficultyFactory))
        nothing
end

function newGameDifficultyOptions(commandListener::jOverloadType(:CommandListener), title, list::jOverloadType(:BasicArrayList), backgrounBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(GameDifficultyOptions)
    this = GameDifficultyOptions()
    initGameDifficultyOptions(this, commandListener, title, list, backgrounBasicColor, foregroundBasicColor)
    this
end


function open(this::GameDifficultyOptions)
        jSuperInvoke(AllBinary.open, CommandForm, this)
        nothing
end


function close(this::GameDifficultyOptions)
        jSuperInvoke(AllBinary.close, CommandForm, this)
        AllBinary.save(this)
        nothing
end


function save(this::GameDifficultyOptions)
        local gameDifficultyFactory = AllBinary.getInstance(GameDifficultyFactory)
        AllBinary.setLevel(gameDifficultyFactory, AllBinary.getSelectedId(this))
        nothing
end


function initCommands(this::GameDifficultyOptions, cmdListener::jOverloadType(:CommandListener))
        local gameCommandsFactory = AllBinary.getInstance(GameCommandsFactory)
        AllBinary.removeAllCommands(this)
        AllBinary.addCommand(this, gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
        AllBinary.setCommandListener(this, cmdListener)
        nothing
end


function update(this::GameDifficultyOptions)
        AllBinary.deleteAll(this)
        AllBinary.add(this, this.list, "Difficulty", staticGet_EXCLUSIVE(Choice))
        jSuperInvoke(AllBinary.update, CommandForm, this)
        nothing
end


function add(this::GameDifficultyOptions, list::jOverloadType(:BasicArrayList), name, option)
        local choiceGroup = AllBinary.getChoiceGroup(this, list, name, option)
        if AllBinary.size(list) > (0 % Int32)
            AllBinary.setSelectedIndex(choiceGroup, (0 % Int32), true)
        end
        AllBinary.appendItem(this.meUtil, this, choiceGroup)
        nothing
end


function getChoiceGroup(this::GameDifficultyOptions, list::jOverloadType(:BasicArrayList), name, option)
        local METHOD_NAME = "addChoiceGroup"
        local NAME = "Adding Choice: "
        local choiceGroup = AllBinary.newChoiceGroup(name, option, AllBinary.getArrayInstance(AllBinary.getInstance(StringUtil)), staticGet_NULL_IMAGE_ARRAY(NullImage))
        local size::Int32 = AllBinary.size(list)
        local anyType = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            anyType = list.objectArray[index + 1]
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), NAME), AllBinary.toString(anyType))), this, METHOD_NAME)
            AllBinary.append(choiceGroup, AllBinary.toString(anyType), staticGet_NULL_IMAGE(NullImage))
            finally
                index += Int32(1)
            end
            end
        end
        return choiceGroup
end


function setSelectedId(this::GameDifficultyOptions, id)
        local choiceGroup = (AllBinary.get(this, (0 % Int32)))
        AllBinary.setSelectedIndex(choiceGroup, id, true)
        nothing
end


function getSelectedId(this::GameDifficultyOptions)
        local choiceGroup = (AllBinary.get(this, (0 % Int32)))
        return AllBinary.getSelectedIndex(choiceGroup)
end


function getSelectedText(this::GameDifficultyOptions)
        local choiceGroup = (AllBinary.get(this, (0 % Int32)))
        local value::Int32 = AllBinary.intValue(jstr(AllBinary.getString(choiceGroup, AllBinary.getSelectedIndex(choiceGroup))))
        return value
end

