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
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.graphics.displayable.MyCanvas
# java-import org.allbinary.logic.string.StringUtil

mutable struct EndGameInfo <: JObject
    NORMAL_GAME_OVER_WIN::Any
    TEASER_DEMO_GAME_END_LAST_LEVEL::Any
    TEASER_DEMO_GAME_END::Any
    gameOverStr::Any
    winStr::Any
    EndGameInfo() = new(nothing, nothing, nothing, nothing, nothing)
end


function initFieldsEndGameInfo(this::EndGameInfo)
    this.NORMAL_GAME_OVER_WIN = "You Won"
    this.TEASER_DEMO_GAME_END_LAST_LEVEL = "End of Demo."
    this.TEASER_DEMO_GAME_END = "Demo Game Over."
    this.gameOverStr = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.winStr = this.gameOverStr
    nothing
end

function initEndGameInfo(this::EndGameInfo)
    initFieldsEndGameInfo(this)
end

function newEndGameInfo()
    this = EndGameInfo()
    initEndGameInfo(this)
    this
end


function update(this::EndGameInfo, gameInfo::jOverloadType(:GameInfo), myCanvas::jOverloadType(:MyCanvas))
        if AllBinary.isLastLevel(gameInfo)
            AllBinary.setWinStr(this, this.TEASER_DEMO_GAME_END_LAST_LEVEL)
            AllBinary.setGameOverStr(this, this.TEASER_DEMO_GAME_END_LAST_LEVEL)
        else
            AllBinary.setWinStr(this, this.NORMAL_GAME_OVER_WIN)
            AllBinary.setGameOverStr(this, this.TEASER_DEMO_GAME_END)
        end
        nothing
end


function getGameOverStr(this::EndGameInfo)
        return this.gameOverStr
end


function setGameOverStr(this::EndGameInfo, gameOverStr)
        this.gameOverStr = gameOverStr
        nothing
end


function getWinStr(this::EndGameInfo)
        return this.winStr
end


function setWinStr(this::EndGameInfo, winStr)
        this.winStr = winStr
        nothing
end

