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
# java-import javax.microedition.lcdui.Command
# java-import javax.microedition.lcdui.CommandListener
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.game.commands.GameCommandsFactory
# java-import org.allbinary.game.displayable.canvas.GameCommandCanvas
# java-import org.allbinary.game.layer.AllBinaryGameLayerManager
# java-import org.allbinary.game.paint.ColorFillBasePaintable
# java-import org.allbinary.game.paint.ColorFillPaintableFactory
# java-import org.allbinary.game.score.HighScoreCommandsFactory
# java-import org.allbinary.game.score.HighScores
# java-import org.allbinary.game.score.HighScoresCanvasInputProcessor
# java-import org.allbinary.game.score.HighScoresCanvasInputProcessorFactoryInterface
# java-import org.allbinary.game.score.HighScoresFactoryInterface
# java-import org.allbinary.game.score.HighScoresHelperBase
# java-import org.allbinary.game.score.HighScoresPaintable
# java-import org.allbinary.game.score.HighScoresResultsListener
# java-import org.allbinary.game.score.NoHighScoresFactory
# java-import org.allbinary.game.score.NullHighScoresSingletonFactory
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.paint.NullPaintable
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.graphics.paint.SimpleTextPaintable
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.thread.SecondaryThreadPool
# java-interfaces HighScoresCanvas HighScoresResultsListener

# extends GameCommandCanvas: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HighScoresCanvas <: JObject
    paintable::Any
    highScoreCommandsFactory::Any
    waitPaintable::Any
    highScoresPaintable::Any
    highScoresFactoryInterface::Any
    colorFillPaintable::Any
    highScoresHelper::Any
    gameInfo::Any
    highScoresCanvasInputProcessor::Any
    currentCommand::Any
    hasPainted::Bool
    HighScoresCanvas() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false)
end

const HighScoresCanvas_NAMEValue = Ref{Any}(nothing)
const HighScoresCanvas_NAMESet = Ref(false)
function staticGet_NAME(::Type{HighScoresCanvas})
    if !HighScoresCanvas_NAMESet[]
        HighScoresCanvas_NAMESet[] = true
        HighScoresCanvas_NAMEValue[] = "HighScoresCanvas"
    end
    HighScoresCanvas_NAMEValue[]
end
function staticSet_NAME(::Type{HighScoresCanvas}, value)
    HighScoresCanvas_NAMESet[] = true
    HighScoresCanvas_NAMEValue[] = value
end

function initFieldsHighScoresCanvas(this::HighScoresCanvas)
    this.paintable = AllBinary.getInstance(NullPaintable)
    this.highScoreCommandsFactory = AllBinary.getInstance(HighScoreCommandsFactory)
    this.waitPaintable = AllBinary.newSimpleTextPaintable(this.commonStrings.PLEASE_WAIT_FOR_SERVER, AllBinary.getInstance(BasicColorFactory).WHITE)
    
    
    
    this.highScoresHelper = AllBinary.newHighScoresHelperBase()
    
    
    this.currentCommand = this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[(0 % Int32) + 1]
    this.hasPainted = false
    nothing
end


function initHighScoresCanvas(this::HighScoresCanvas, commandListener::jOverloadType(:CommandListener), allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager), gameInfo::jOverloadType(:GameInfo), paintable::jOverloadType(:HighScoresPaintable), highScoresFactoryInterface::jOverloadType(:HighScoresFactoryInterface), highScoresCanvasInputProcessorFactoryInterface::jOverloadType(:HighScoresCanvasInputProcessorFactoryInterface))
        jInitBase(:GameCommandCanvas, this, commandListener, staticGet_NAME(HighScoresCanvas), AllBinary.getBackgroundBasicColor(allBinaryGameLayerManager), AllBinary.getForegroundBasicColor(allBinaryGameLayerManager))
        initFieldsHighScoresCanvas(this)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.highScoresPaintable = paintable
        this.highScoresFactoryInterface = highScoresFactoryInterface
        this.highScoresCanvasInputProcessor = AllBinary.getInstance(highScoresCanvasInputProcessorFactoryInterface, this)
        this.gameInfo = gameInfo
        AllBinary.setBasicColorP(this.waitPaintable, AllBinary.getForegroundBasicColor(allBinaryGameLayerManager))
        AllBinary.setBasicColorP(AllBinary.getHighScoresPaintable(this), AllBinary.getForegroundBasicColor(allBinaryGameLayerManager))
        this.colorFillPaintable = AllBinary.getInstance(AllBinary.getInstance(ColorFillPaintableFactory), AllBinary.getBackgroundBasicColor(allBinaryGameLayerManager), false)
        if jArrayLength(AllBinary.getHighScoresArray(this.highScoresHelper)) == jArrayLength(AllBinary.getInstance(NoHighScoresFactory).NO_HIGH_SCORES)
            AllBinary.setPaintable(this, this.waitPaintable)
        else
            AllBinary.putF(this.logUtil, "Show HighScores that are already loaded", this, this.commonStrings.CONSTRUCTOR)
            AllBinary.updateCommand(this, this.currentCommand)
            AllBinary.setPaintable(this, AllBinary.getHighScoresPaintable(this))
        end
        AllBinary.runTask(AllBinary.getInstance(SecondaryThreadPool), AllBinary.newHighScoreRunnable(this))
        nothing
end

function newHighScoresCanvas(commandListener::jOverloadType(:CommandListener), allBinaryGameLayerManager::jOverloadType(:AllBinaryGameLayerManager), gameInfo::jOverloadType(:GameInfo), paintable::jOverloadType(:HighScoresPaintable), highScoresFactoryInterface::jOverloadType(:HighScoresFactoryInterface), highScoresCanvasInputProcessorFactoryInterface::jOverloadType(:HighScoresCanvasInputProcessorFactoryInterface))
    initializeJavaClass(HighScoresCanvas)
    this = HighScoresCanvas()
    initHighScoresCanvas(this, commandListener, allBinaryGameLayerManager, gameInfo, paintable, highScoresFactoryInterface, highScoresCanvasInputProcessorFactoryInterface)
    this
end


function initCommands(this::HighScoresCanvas, cmdListener::jOverloadType(:CommandListener))
        AllBinary.removeAllCommands(this)
        AllBinary.addCommand(this, AllBinary.getInstance(GameCommandsFactory).CLOSE_AND_SHOW_GAME_CANVAS)
        AllBinary.setCommandListener(this, cmdListener)
        nothing
end


function open(this::HighScoresCanvas)
        jSuperInvoke(AllBinary.open, GameCommandCanvas, this)
        AllBinary.open(this.highScoresCanvasInputProcessor)
        nothing
end


function close(this::HighScoresCanvas)
        jSuperInvoke(AllBinary.close, GameCommandCanvas, this)
        AllBinary.close(this.highScoresCanvasInputProcessor)
        nothing
end


function paint(this::HighScoresCanvas, graphics::jOverloadType(:Graphics))
        AllBinary.paint(this.colorFillPaintable, graphics)
        AllBinary.paint(this.paintable, graphics)
        if this.waitPaintable !== this.paintable
            AllBinary.paint(this.highScoresCanvasInputProcessor, graphics)
        end
        jSuperInvoke(AllBinary.paint, GameCommandCanvas, this, graphics)
        this.hasPainted = true
        nothing
end


function executeUpdate(this::HighScoresCanvas)
        try
            AllBinary.fetchHighScores(this.highScoresFactoryInterface, AllBinary.getGameInfo(this), this)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e)
        end
        nothing
end


function getHighScoresPaintable(this::HighScoresCanvas)
        return this.highScoresPaintable
end


function setHighScoresArray(this::HighScoresCanvas, highScoresArray)
        try
            if highScoresArray !== nothing
                AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), this.commonStrings.START), jArrayLength(highScoresArray))), this, "setHighScoresArray")
            else
                AllBinary.putF(this.logUtil, this.commonStrings.START, this, "setHighScoresArray")
            end
            AllBinary.setHighScoresArray(this.highScoresHelper, highScoresArray)
            AllBinary.updateCommand(this, this.currentCommand)
            AllBinary.setPaintable(this, AllBinary.getHighScoresPaintable(this))
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e)
        end
        nothing
end


function updateCommand(this::HighScoresCanvas, command::jOverloadType(:Command))
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.commonStrings.START), AllBinary.toString(this.stringUtil, command))), this, this.commonStrings.UPDATE)
        local gameCommandsFactory = AllBinary.getInstance(GameCommandsFactory)
        if AllBinary.isHighScoreCommand(this.highScoreCommandsFactory, command)
            local index::Int32 = AllBinary.getIndex(this.highScoreCommandsFactory, command)
            local nextIndex::Int32 = index + (1 % Int32)
            local highScoresArray = AllBinary.getHighScoresArray(this.highScoresHelper)
            if nextIndex >= jArrayLength(highScoresArray)
                nextIndex = (0 % Int32)
            end
            if jArrayLength(highScoresArray) > (0 % Int32)
                AllBinary.setHighScores(AllBinary.getHighScoresPaintable(this), highScoresArray[index + 1])
            else
                AllBinary.setHighScores(AllBinary.getHighScoresPaintable(this), AllBinary.getInstance(NullHighScoresSingletonFactory))
            end
            if index != nextIndex
                AllBinary.removeAllCommands(this)
                AllBinary.addCommand(this, gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
                AllBinary.addCommand(this, this.highScoreCommandsFactory.HIGH_SCORE_COMMANDS[nextIndex + 1])
            end
        end
        this.currentCommand = command
        AllBinary.close(this)
        jSuperInvoke(AllBinary.initMenu, GameCommandCanvas, this)
        AllBinary.open(this)
        AllBinary.onChangeRepaint(this.repaintBehavior, this)
        nothing
end


function getGameInfo(this::HighScoresCanvas)
        return this.gameInfo
end


function setPaintable(this::HighScoresCanvas, paintable::jOverloadType(:Paintable))
        this.paintable = paintable
        AllBinary.onChangeRepaint(this.repaintBehavior, this)
        nothing
end

