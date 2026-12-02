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
# java-import org.allbinary.game.score.displayable.HighScoreTextBox
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
# java-import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-interfaces SaveHighScoreRunnable Runnable

mutable struct SaveHighScoreRunnable <: JObject
    progressCanvas::Any
    isLast::Bool
    textBox::Any
    SaveHighScoreRunnable() = new(nothing, false, nothing)
end


function initFieldsSaveHighScoreRunnable(this::SaveHighScoreRunnable)
    this.progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
    
    
    nothing
end


function initSaveHighScoreRunnable(this::SaveHighScoreRunnable, isLast, textBox::jOverloadType(:HighScoreTextBox))
        initFieldsSaveHighScoreRunnable(this)
        this.isLast = isLast
        this.textBox = textBox
        nothing
end

function newSaveHighScoreRunnable(isLast, textBox::jOverloadType(:HighScoreTextBox))
    initializeJavaClass(SaveHighScoreRunnable)
    this = SaveHighScoreRunnable()
    initSaveHighScoreRunnable(this, isLast, textBox)
    this
end


function run(this::SaveHighScoreRunnable)
        local logUtil = AllBinary.getInstance(LogUtil)
        try
            if this.isLast
                AllBinary.submit(this.textBox)
            else
                AllBinary.saveHighScore(this.textBox)
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(logUtil, commonStrings.EXCEPTION, this, "run", e)
            AllBinary.end_(this.progressCanvas)
        end
        nothing
end

