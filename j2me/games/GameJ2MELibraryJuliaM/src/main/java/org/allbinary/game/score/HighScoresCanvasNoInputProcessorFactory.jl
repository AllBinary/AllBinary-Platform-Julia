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
# java-import org.allbinary.game.score.displayable.HighScoresCanvas
# java-interfaces HighScoresCanvasNoInputProcessorFactory HighScoresCanvasInputProcessorFactoryInterface

mutable struct HighScoresCanvasNoInputProcessorFactory <: JObject
    HighScoresCanvasNoInputProcessorFactory() = new()
end


function initFieldsHighScoresCanvasNoInputProcessorFactory(this::HighScoresCanvasNoInputProcessorFactory)
    nothing
end

function initHighScoresCanvasNoInputProcessorFactory(this::HighScoresCanvasNoInputProcessorFactory)
    initFieldsHighScoresCanvasNoInputProcessorFactory(this)
end

function newHighScoresCanvasNoInputProcessorFactory()
    this = HighScoresCanvasNoInputProcessorFactory()
    initHighScoresCanvasNoInputProcessorFactory(this)
    this
end


function getInstance(this::HighScoresCanvasNoInputProcessorFactory, highScoresCanvas::jOverloadType(:HighScoresCanvas))
        return AllBinary.newHighScoresCanvasInputProcessor(highScoresCanvas)
end

