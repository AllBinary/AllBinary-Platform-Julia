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
# package org.allbinary.game.commands
# java-import javax.microedition.lcdui.Command
# java-import org.allbinary.graphics.displayable.CanvasStrings
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonStrings

mutable struct GameCommandsFactory <: JObject
    TOGGLE_FULLSCREEN::Any
    TOGGLE_KEYBOARD::Any
    SET_MENU_DISPLAYABLE::Any
    APPLICATION_UPDATE::Any
    DISPLAY_ABOUT::Any
    OPEN_WEB_URL::Any
    CLOSE_OPTIONS::Any
    DISPLAY_OPTIONS::Any
    START_TRACE::Any
    STOP_TRACE::Any
    DEFAULT_OPTIONS::Any
    SHOW_GAME_CANVAS::Any
    CLOSE_AND_SHOW_GAME_CANVAS::Any
    QUIT_COMMAND::Any
    RESTART_COMMAND::Any
    DISPLAY_SAVE_FORM::Any
    SAVE::Any
    DISPLAY_LOAD_FORM::Any
    LOAD_FILE::Any
    DELETE_FILE::Any
    EXIT_COMMAND::Any
    EXIT_WITHOUT_PROGRESS_COMMAND::Any
    START_COMMAND::Any
    CONTINUE_COMMAND::Any
    SELECT_COMMAND::Any
    FEATURE_UPDATE::Any
    BUY_COMMAND::Any
    GameCommandsFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const GameCommandsFactory_instanceValue = Ref{Any}(nothing)
const GameCommandsFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{GameCommandsFactory})
    if !GameCommandsFactory_instanceSet[]
        GameCommandsFactory_instanceSet[] = true
        GameCommandsFactory_instanceValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    GameCommandsFactory_instanceValue[]
end
function staticSet_instance(::Type{GameCommandsFactory}, value)
    GameCommandsFactory_instanceSet[] = true
    GameCommandsFactory_instanceValue[] = value
end

function initFieldsGameCommandsFactory(this::GameCommandsFactory)
    this.TOGGLE_FULLSCREEN = AllBinary.newCommand("Toggle FullScreen", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.TOGGLE_KEYBOARD = AllBinary.newCommand("Keyboard", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.SET_MENU_DISPLAYABLE = AllBinary.newCommand("Set Menu Displayable", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.APPLICATION_UPDATE = AllBinary.newCommand(AllBinary.getInstance(CommonStrings).UPDATE, AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.DISPLAY_ABOUT = AllBinary.newCommand(AllBinary.getInstance(CanvasStrings).ABOUT, AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (2 % Int32))
    this.OPEN_WEB_URL = AllBinary.newCommand("Open Web URL", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (2 % Int32))
    this.CLOSE_OPTIONS = AllBinary.newCommand("Back", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.DISPLAY_OPTIONS = AllBinary.newCommand(AllBinary.getInstance(CanvasStrings).OPTIONS, AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (2 % Int32))
    this.START_TRACE = AllBinary.newCommand("Start Trace", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.STOP_TRACE = AllBinary.newCommand("Stop Trace", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.DEFAULT_OPTIONS = AllBinary.newCommand("Default", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.SHOW_GAME_CANVAS = AllBinary.newCommand("Back to Game", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.CLOSE_AND_SHOW_GAME_CANVAS = AllBinary.newCommand("Back", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.QUIT_COMMAND = AllBinary.newCommand("Quit", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_STOP(Command), (1 % Int32))
    this.RESTART_COMMAND = AllBinary.newCommand("Restart", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (0 % Int32))
    this.DISPLAY_SAVE_FORM = AllBinary.newCommand("Save To", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (3 % Int32))
    this.SAVE = AllBinary.newCommand("Save", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (3 % Int32))
    this.DISPLAY_LOAD_FORM = AllBinary.newCommand("Load", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (3 % Int32))
    this.LOAD_FILE = AllBinary.newCommand("Load File", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (3 % Int32))
    this.DELETE_FILE = AllBinary.newCommand("Delete File", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.EXIT_COMMAND = AllBinary.newCommand("Exit", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_EXIT(Command), (2 % Int32))
    this.EXIT_WITHOUT_PROGRESS_COMMAND = AllBinary.newCommand("Exit Without Progress", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_EXIT(Command), (2 % Int32))
    this.START_COMMAND = AllBinary.newCommand(AllBinary.getInstance(CommonStrings).START, AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.CONTINUE_COMMAND = AllBinary.newCommand("Continue", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.SELECT_COMMAND = AllBinary.newCommand("Select", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.FEATURE_UPDATE = AllBinary.newCommand("Feature Update", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    this.BUY_COMMAND = AllBinary.newCommand("BUY", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    nothing
end


function getInstance(::Type{GameCommandsFactory})
        if staticGet_instance(GameCommandsFactory) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_instance(GameCommandsFactory, AllBinary.newGameCommandsFactory())
        end
        return (staticGet_instance(GameCommandsFactory))
end


function initGameCommandsFactory(this::GameCommandsFactory)
        initFieldsGameCommandsFactory(this)
        nothing
        nothing
end

function newGameCommandsFactory()
    initializeJavaClass(GameCommandsFactory)
    this = GameCommandsFactory()
    initGameCommandsFactory(this)
    this
end

