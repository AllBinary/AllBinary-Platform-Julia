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
# package org.allbinary.game.displayable.canvas
# java-import javax.microedition.lcdui.NullCanvas
# java-import org.allbinary.canvas.RunnableCanvas
# java-import org.allbinary.game.commands.GameCommandsFactory
# java-import org.allbinary.game.input.GameInputStrings
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList

# extends BasicMenuInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct DemoCanvasBasicStartInputProcessor <: JObject
    DemoCanvasBasicStartInputProcessor() = new()
end


function initFieldsDemoCanvasBasicStartInputProcessor(this::DemoCanvasBasicStartInputProcessor)
    nothing
end


function initDemoCanvasBasicStartInputProcessor(this::DemoCanvasBasicStartInputProcessor, gameKeyEventList::jOverloadType(:BasicArrayList), gameCanvas::jOverloadType(:RunnableCanvas))
        jInitBase(:BasicMenuInputProcessor, this, gameKeyEventList, -(1 % Int32), gameCanvas)
        nothing
end

function newDemoCanvasBasicStartInputProcessor(gameKeyEventList::jOverloadType(:BasicArrayList), gameCanvas::jOverloadType(:RunnableCanvas))
    initializeJavaClass(DemoCanvasBasicStartInputProcessor)
    this = DemoCanvasBasicStartInputProcessor()
    initDemoCanvasBasicStartInputProcessor(this, gameKeyEventList, gameCanvas)
    this
end


function processInputList(this::DemoCanvasBasicStartInputProcessor)
        local list = AllBinary.getGameKeyEventList(this)
        local size::Int32 = AllBinary.size(list)
        local gameKeyEvent = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            gameKeyEvent = (list.objectArray[index + 1])
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Start GameKey: "), AllBinary.toString(AllBinary.getInstance(StringUtil), gameKeyEvent))), this, AllBinary.getInstance(GameInputStrings).PROCESS_INPUT)
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.commandAction(AllBinary.getCustomCommandListener(AllBinary.getCanvas(this)), AllBinary.getInstance(GameCommandsFactory).START_COMMAND, staticGet_NULL_CANVAS(NullCanvas))
        return size
end

