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
# package org.allbinary.graphics.displayable
# java-import javax.microedition.lcdui.Canvas
# java-import javax.microedition.lcdui.Command
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.Graphics
# java-import javax.microedition.lcdui.NullCommandListener
# java-import org.allbinary.graphics.displayable.command.MyCommandInterface
# java-import org.allbinary.graphics.displayable.command.MyCommandsFactory
# java-import org.allbinary.input.TouchJ2ME
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.media.audio.Sound
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.util.ABStack
# java-interfaces MyCanvas DisplayableInterface MyCommandInterface

# extends Canvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MyCanvas <: JObject
    logUtil::Any
    commonStrings::Any
    canvasStrings::Any
    stringUtil::Any
    displayInfo::Any
    name::Any
    childNameList::Any
    commandStack::Any
    commandListener::Any
    paused::Bool
    touchME::Any
    MyCanvas() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false, nothing)
end


function initFieldsMyCanvas(this::MyCanvas)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.canvasStrings = AllBinary.getInstance(CanvasStrings)
    this.stringUtil = AllBinary.getInstance(StringUtil)
    this.displayInfo = AllBinary.getInstance(DisplayInfoSingleton)
    
    
    
    this.commandListener = staticGet_NULL_COMMAND_LISTENER(NullCommandListener)
    
    this.touchME = AllBinary.newTouchJ2ME()
    nothing
end


function initMyCanvas(this::MyCanvas, name, childNameList::jOverloadType(:BasicArrayList))
        jInitBase(:Canvas, this)
        initFieldsMyCanvas(this)
        AllBinary.putF(this.logUtil, this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR)
        AllBinary.update(this.displayInfo, this, this.canvasStrings.CONSTRUCTOR)
        this.name = name
        this.childNameList = childNameList
        this.commandStack = AllBinary.createStack(AllBinary.getInstance(StdUtil))
        nothing
end

function newMyCanvas(name, childNameList::jOverloadType(:BasicArrayList))
    initializeJavaClass(MyCanvas)
    this = MyCanvas()
    initMyCanvas(this, name, childNameList)
    this
end


function getWidth(this::MyCanvas)
        return jSuperInvoke(AllBinary.getWidth, Canvas, this)
end


function getHeight(this::MyCanvas)
        return jSuperInvoke(AllBinary.getHeight, Canvas, this)
end


function setFullScreenMode(this::MyCanvas, mode)
        jSuperInvoke(AllBinary.setFullScreenMode, Canvas, this, mode)
        AllBinary.update(this.displayInfo, this, this.canvasStrings.SET_FULL_SCREEN_MODE)
        nothing
end


function sizeChanged(this::MyCanvas, w, h)
        AllBinary.update(this.displayInfo, this, this.canvasStrings.SIZE_CHANGED)
        nothing
end


function getCommandStack(this::MyCanvas)
        return this.commandStack
end


function isCommand(this::MyCanvas, command::jOverloadType(:Command))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        return AllBinary.contains(this.commandStack, command)
        finally
            Base.unlock(jLock)
        end
    end
end


function addCommand(this::MyCanvas, command::jOverloadType(:Command))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        if !AllBinary.contains(this.commandStack, command)
            AllBinary.push(this.commandStack, command)
            jSuperInvoke(AllBinary.addCommand, Canvas, this, command)
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function removeCommand(this::MyCanvas, command::jOverloadType(:Command))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.removeElement(this.commandStack, command)
        jSuperInvoke(AllBinary.removeCommand, Canvas, this, command)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function removeAllCommands(this::MyCanvas)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local size::Int32 = AllBinary.size(this.commandStack)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            jSuperInvoke(AllBinary.removeCommand, Canvas, this, (AllBinary.pop(this.commandStack)))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function setCommandListener(this::MyCanvas, l::jOverloadType(:CommandListener))
        jSuperInvoke(AllBinary.setCommandListener, Canvas, this, l)
        this.commandListener = l
        nothing
end


function getCustomCommandListener(this::MyCanvas)
        return this.commandListener
end


function isPaused(this::MyCanvas)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        return this.paused
        finally
            Base.unlock(jLock)
        end
    end
end


function removePauseCommand(this::MyCanvas)
        AllBinary.removeCommand(this, AllBinary.getInstance(MyCommandsFactory).PAUSE_COMMAND)
        nothing
end


function pause(this::MyCanvas)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.canvasStrings.PAUSE)
        AllBinary.removePauseCommand(this)
        AllBinary.addCommand(this, AllBinary.getInstance(MyCommandsFactory).RESUME_COMMAND)
        AllBinary.setPaused(this, true)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function unPause(this::MyCanvas)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.canvasStrings.UN_PAUSE)
        AllBinary.removeCommand(this, AllBinary.getInstance(MyCommandsFactory).RESUME_COMMAND)
        AllBinary.addCommand(this, AllBinary.getInstance(MyCommandsFactory).PAUSE_COMMAND)
        AllBinary.setPaused(this, false)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function process(this::MyCanvas)
        AllBinary.process(this.displayInfo)
        nothing
end


function paint(this::MyCanvas, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function draw(this::MyCanvas, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function hasChild(this::MyCanvas, displayable::jOverloadType(:MyCanvas))
        return AllBinary.contains(this.childNameList, displayable.name)
end


function destroy(this::MyCanvas)
        AllBinary.putF(this.logUtil, "Destroyed MyCanvas", this, "destroy")
        nothing
end


function setPaused(this::MyCanvas, isPaused)
        this.paused = isPaused
        nothing
end


function keyPressedByDevice(this::MyCanvas, keyCode, deviceId)
        nothing
        nothing
end


function keyRepeatedByDevice(this::MyCanvas, keyCode, deviceId)
        nothing
        nothing
end


function keyReleasedByDevice(this::MyCanvas, keyCode, deviceId)
        nothing
        nothing
end


function pointerDragged(this::MyCanvas, x, y)
        AllBinary.pointerDragged(this.touchME, x, y)
        nothing
end


function pointerPressed(this::MyCanvas, x, y)
        AllBinary.pointerPressed(this.touchME, x, y)
        nothing
end


function pointerReleased(this::MyCanvas, x, y)
        AllBinary.pointerReleased(this.touchME, x, y)
        nothing
end


function nextSong(this::MyCanvas, nextSongSound::jOverloadType(:Sound), leftVolume, rightVolume)
        nothing
        nothing
end

