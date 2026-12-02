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
# java-import javax.microedition.lcdui.Canvas
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.input.event.GameKeyEventHandler
# java-import org.allbinary.game.input.event.GameKeyEventUtil
# java-import org.allbinary.game.score.displayable.HighScoresCanvas
# java-import org.allbinary.graphics.Anchor
# java-import org.allbinary.graphics.displayable.DisplayInfoSingleton
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.util.BasicArrayList
# java-interfaces HighScoresCanvasLevelChangeInputProcessor UpdateMyFontInterface

# extends HighScoresCanvasInputProcessor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HighScoresCanvasLevelChangeInputProcessor <: JObject
    displayInfoSingleton::Any
    INSTRUCTIONS::Any
    myFontProcessor::Any
    anchor::Int32
    fontHeight::Int32
    HighScoresCanvasLevelChangeInputProcessor() = new(nothing, nothing, nothing, Int32(0), Int32(0))
end


function initFieldsHighScoresCanvasLevelChangeInputProcessor(this::HighScoresCanvasLevelChangeInputProcessor)
    this.displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
    this.INSTRUCTIONS = "(Right = Next Track, Left = Previous Track)"
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.anchor = staticGet_TOP_LEFT(Anchor)
    this.fontHeight = (0 % Int32)
    nothing
end


function initHighScoresCanvasLevelChangeInputProcessor(this::HighScoresCanvasLevelChangeInputProcessor, highScoresCanvas::jOverloadType(:HighScoresCanvas))
        jInitBase(:HighScoresCanvasInputProcessor, this, highScoresCanvas)
        initFieldsHighScoresCanvasLevelChangeInputProcessor(this)
        nothing
end

function newHighScoresCanvasLevelChangeInputProcessor(highScoresCanvas::jOverloadType(:HighScoresCanvas))
    initializeJavaClass(HighScoresCanvasLevelChangeInputProcessor)
    this = HighScoresCanvasLevelChangeInputProcessor()
    initHighScoresCanvasLevelChangeInputProcessor(this, highScoresCanvas)
    this
end


function updateMeasurement(this::HighScoresCanvasLevelChangeInputProcessor, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.fontHeight = AllBinary.getHeight(font)
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function open(this::HighScoresCanvasLevelChangeInputProcessor)
        AllBinary.addListener(AllBinary.getInstance(GameKeyEventHandler), this)
        nothing
end


function close(this::HighScoresCanvasLevelChangeInputProcessor)
        AllBinary.removeListener(AllBinary.getInstance(GameKeyEventHandler), this)
        nothing
end


function update(this::HighScoresCanvasLevelChangeInputProcessor)
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local list = AllBinary.getGameKeyEventList(this)
        local size::Int32 = AllBinary.size(list)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            local anyType = list.objectArray[index + 1]
            local key::Int32 = AllBinary.getKey(GameKeyEventUtil, anyType)
            if key == staticGet_RIGHT(Canvas)
                AllBinary.nextGameLevel(AllBinary.getGameInfo(AllBinary.getHighScoresCanvas(this)))
            elseif key == staticGet_LEFT(Canvas)
                AllBinary.previousGameLevel(AllBinary.getGameInfo(AllBinary.getHighScoresCanvas(this)))
            end
            AllBinary.executeUpdate(AllBinary.getHighScoresCanvas(this))
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.clear(list)
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function paint(this::HighScoresCanvasLevelChangeInputProcessor, graphics::jOverloadType(:Graphics))
        AllBinary.process(this.myFontProcessor, graphics)
        local width::Int32 = AllBinary.getLastWidth(this.displayInfoSingleton)
        local topScoresWidth::Int32 = (AllBinary.stringWidth(AllBinary.getFont(graphics), this.INSTRUCTIONS) >> (1 % Int32))
        AllBinary.drawString(graphics, this.INSTRUCTIONS, (width >> (1 % Int32)) - topScoresWidth, this.fontHeight * (2 % Int32), this.anchor)
        nothing
end

