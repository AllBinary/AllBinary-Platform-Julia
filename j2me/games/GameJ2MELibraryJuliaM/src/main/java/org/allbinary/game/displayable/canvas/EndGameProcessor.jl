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
# java-import org.allbinary.canvas.Processor
# java-import org.allbinary.game.score.HighScores
# java-import org.allbinary.game.score.HighScoresHelperBase
# java-import org.allbinary.game.score.NullHighScoresSingletonFactory
# java-import org.allbinary.game.state.GameStateFactory
# java-import org.allbinary.graphics.paint.NullPaintable

# extends Processor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct EndGameProcessor <: JObject
    gameStateFactory::Any
    gameCanvas::Any
    WAIT::Int64
    EndGameProcessor() = new(nothing, nothing, Int64(0))
end


function initFieldsEndGameProcessor(this::EndGameProcessor)
    this.gameStateFactory = AllBinary.getInstance(GameStateFactory)
    
    this.WAIT = Int64(5000)
    nothing
end


function initEndGameProcessor(this::EndGameProcessor, gameCanvas::jOverloadType(:AllBinaryGameCanvas))
        jInitBase(:Processor, this)
        initFieldsEndGameProcessor(this)
        this.gameCanvas = gameCanvas
        nothing
end

function newEndGameProcessor(gameCanvas::jOverloadType(:AllBinaryGameCanvas))
    initializeJavaClass(EndGameProcessor)
    this = EndGameProcessor()
    initEndGameProcessor(this, gameCanvas)
    this
end


function process(this::EndGameProcessor)
        if AllBinary.isHighScoreSubmitted(this.gameCanvas)
            if AllBinary.isElapsedTNT(AllBinary.getGameStateTimeHelper(this.gameCanvas), this.WAIT)
                if AllBinary.getGameState(this.gameCanvas) == this.gameStateFactory.SHOW_END_RESULT_GAME_STATE
                    local highScoresBase = (this.gameCanvas.highScoresHelper)
                    local highScores = AllBinary.getSelectedHighScores(highScoresBase)
                    if highScores !== AllBinary.getInstance(NullHighScoresSingletonFactory)
                        AllBinary.selectHighScores(highScoresBase)
                        AllBinary.setHighScores(AllBinary.getRealHighScoresPaintable(this.gameCanvas), highScores)
                        AllBinary.setGameState(this.gameCanvas, this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE)
                        AllBinary.setHighScoresPaintable(this.gameCanvas, AllBinary.getRealHighScoresPaintable(this.gameCanvas))
                    end
                elseif AllBinary.getGameState(this.gameCanvas) == this.gameStateFactory.SHOW_HIGH_SCORE_GAME_STATE
                    AllBinary.setGameState(this.gameCanvas, this.gameStateFactory.SHOW_END_RESULT_GAME_STATE)
                    AllBinary.setHighScoresPaintable(this.gameCanvas, AllBinary.getInstance(NullPaintable))
                end
            end
        end
        nothing
end

