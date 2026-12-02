#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2002 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen
# java-import javax.microedition.lcdui.Command
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.Form
# java-import javax.microedition.lcdui.NullCommandListener
# java-import org.allbinary.canvas.Processor
# java-import org.allbinary.game.displayable.canvas.MenuListener
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.command.MyCommandInterface
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.util.ABStack
# java-interfaces CommandForm MyCommandInterface MenuListener

# extends Form: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct CommandForm <: JObject
    logUtil::Any
    commonStrings::Any
    repaintProcessor::Any
    commandStack::Any
    CommandForm() = new(nothing, nothing, nothing, nothing)
end

const CommandForm_NULL_COMMAND_FORMValue = Ref{Any}(nothing)
const CommandForm_NULL_COMMAND_FORMSet = Ref(false)
function staticGet_NULL_COMMAND_FORM(::Type{CommandForm})
    if !CommandForm_NULL_COMMAND_FORMSet[]
        CommandForm_NULL_COMMAND_FORMSet[] = true
        CommandForm_NULL_COMMAND_FORMValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    CommandForm_NULL_COMMAND_FORMValue[]
end
function staticSet_NULL_COMMAND_FORM(::Type{CommandForm}, value)
    CommandForm_NULL_COMMAND_FORMSet[] = true
    CommandForm_NULL_COMMAND_FORMValue[] = value
end

function initFieldsCommandForm(this::CommandForm)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.repaintProcessor = AllBinary.create(AllBinary.getInstance(ScreenRepaintProcessorFactory), this)
    
    nothing
end


function getNullCommandForm(::Type{CommandForm})
        if staticGet_NULL_COMMAND_FORM(CommandForm) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_NULL_COMMAND_FORM(CommandForm, AllBinary.newCommandForm(staticGet_NULL_COMMAND_LISTENER(NullCommandListener), AllBinary.getInstance(StringUtil).EMPTY_STRING, AllBinary.getInstance(BasicColorFactory).BLACK, AllBinary.getInstance(BasicColorFactory).WHITE))
        end
        return (staticGet_NULL_COMMAND_FORM(CommandForm))
end


function initCommandForm(this::CommandForm, commandListener::jOverloadType(:CommandListener), formTitle, backgrounBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:Form, this, formTitle)
        initFieldsCommandForm(this)
        this.commandStack = AllBinary.createStack(AllBinary.getInstance(StdUtil))
        try
            AllBinary.process(this.repaintProcessor)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e)
        end
        nothing
end

function newCommandForm(commandListener::jOverloadType(:CommandListener), formTitle, backgrounBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(CommandForm)
    this = CommandForm()
    initCommandForm(this, commandListener, formTitle, backgrounBasicColor, foregroundBasicColor)
    this
end


function initCommands(this::CommandForm, cmdListener::jOverloadType(:CommandListener))
        nothing
        nothing
end


function open(this::CommandForm)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, "open")
        nothing
end


function close(this::CommandForm)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CLOSE)
        nothing
end


function update(this::CommandForm)
        AllBinary.process(this.repaintProcessor)
        nothing
end


function getSourceId(this::CommandForm)
        return (0 % Int32)
end


function addCommand(this::CommandForm, command::jOverloadType(:Command))
        AllBinary.push(this.commandStack, command)
        jSuperInvoke(AllBinary.addCommand, Form, this, command)
        nothing
end


function removeAllCommands(this::CommandForm)
        local size::Int32 = AllBinary.size(this.commandStack)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            jSuperInvoke(AllBinary.removeCommand, Form, this, (AllBinary.pop(this.commandStack)))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
end

