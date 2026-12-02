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
# package org.allbinary.game.score
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.input.PlayerGameInput
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.score.displayable.HighScoresCanvas
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends PlayerGameInput: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HighScoresCanvasInputProcessor <: JObject
    highScoresCanvas::Any
    HighScoresCanvasInputProcessor() = new(nothing)
end


function initFieldsHighScoresCanvasInputProcessor(this::HighScoresCanvasInputProcessor)
    
    nothing
end


function initHighScoresCanvasInputProcessor(this::HighScoresCanvasInputProcessor, highScoresCanvas::jOverloadType(:HighScoresCanvas))
        jInitBase(:PlayerGameInput, this, AllBinary.newBasicArrayListD(), AllBinary.newBasicArrayListD(), -(1 % Int32))
        initFieldsHighScoresCanvasInputProcessor(this)
        this.highScoresCanvas = highScoresCanvas
        nothing
end

function newHighScoresCanvasInputProcessor(highScoresCanvas::jOverloadType(:HighScoresCanvas))
    initializeJavaClass(HighScoresCanvasInputProcessor)
    this = HighScoresCanvasInputProcessor()
    initHighScoresCanvasInputProcessor(this, highScoresCanvas)
    this
end


function open(this::HighScoresCanvasInputProcessor)
        nothing
        nothing
end


function close(this::HighScoresCanvasInputProcessor)
        nothing
        nothing
end


function onPressGameKeyEvent(this::HighScoresCanvasInputProcessor, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        jSuperInvoke(AllBinary.onPressGameKeyEvent, PlayerGameInput, this, gameKeyEvent)
        AllBinary.update(this)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onDownGameKeyEvent(this::HighScoresCanvasInputProcessor, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        jSuperInvoke(AllBinary.onDownGameKeyEvent, PlayerGameInput, this, gameKeyEvent)
        AllBinary.update(this)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function onUpGameKeyEvent(this::HighScoresCanvasInputProcessor, gameKeyEvent::jOverloadType(:GameKeyEvent))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        jSuperInvoke(AllBinary.onUpGameKeyEvent, PlayerGameInput, this, gameKeyEvent)
        AllBinary.update(this)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function paint(this::HighScoresCanvasInputProcessor, graphics::jOverloadType(:Graphics))
        nothing
        nothing
end


function getHighScoresCanvas(this::HighScoresCanvasInputProcessor)
        return this.highScoresCanvas
end

