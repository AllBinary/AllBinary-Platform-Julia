#=
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
=#
# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
# java-import org.allbinary.business.advertisement.GameAdStateFactory
# java-import org.allbinary.game.GameAdState
# java-import org.allbinary.game.configuration.feature.Features
# java-import org.allbinary.graphics.opengles.CurrentDisplayableFactory
# java-import org.allbinary.graphics.opengles.OpenGLFeatureFactory
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

# extends DemoGameBehavior: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BaseGameBehavior <: JObject
    BaseGameBehavior() = new()
end

const BaseGameBehavior_instanceCValue = Ref{Any}(nothing)
const BaseGameBehavior_instanceCSet = Ref(false)
function staticGet_instanceC(::Type{BaseGameBehavior})
    if !BaseGameBehavior_instanceCSet[]
        BaseGameBehavior_instanceCSet[] = true
        BaseGameBehavior_instanceCValue[] = AllBinary.newBaseGameBehavior()
    end
    BaseGameBehavior_instanceCValue[]
end
function staticSet_instanceC(::Type{BaseGameBehavior}, value)
    BaseGameBehavior_instanceCSet[] = true
    BaseGameBehavior_instanceCValue[] = value
end

function initFieldsBaseGameBehavior(this::BaseGameBehavior)
    nothing
end

function initBaseGameBehavior(this::BaseGameBehavior)
    jInitBase(:DemoGameBehavior, this)
    initFieldsBaseGameBehavior(this)
end

function newBaseGameBehavior()
    this = BaseGameBehavior()
    initBaseGameBehavior(this)
    this
end


function getInstance(::Type{BaseGameBehavior})
        return staticGet_instanceC(BaseGameBehavior)
end


function init(this::BaseGameBehavior)
        local gameAdState = AllBinary.getCurrentInstance(AllBinary.getInstance(GameAdStateFactory))
        AllBinary.playingAdState(gameAdState)
        nothing
end


function pause(this::BaseGameBehavior, allBinaryGameCanvas::jOverloadType(:AllBinaryGameCanvas))
        local features = AllBinary.getInstance(Features)
        if AllBinary.isDefault(features, AllBinary.getInstance(OpenGLFeatureFactory).OPENGL_AS_GAME_THREAD)
            local currentDisplayableFactory = AllBinary.getInstance(CurrentDisplayableFactory)
            AllBinary.setRunnable(currentDisplayableFactory, allBinaryGameCanvas.gamePauseRunnable)
        end
        nothing
end


function unPause(this::BaseGameBehavior, allBinaryGameCanvas::jOverloadType(:AllBinaryGameCanvas))
        if AllBinary.isDefault(AllBinary.getInstance(Features), AllBinary.getInstance(OpenGLFeatureFactory).OPENGL_AS_GAME_THREAD)
            local currentDisplayableFactory = AllBinary.getInstance(CurrentDisplayableFactory)
            AllBinary.setRunnable(currentDisplayableFactory, allBinaryGameCanvas.gameRunnable)
            AllBinary.setDisplayable(currentDisplayableFactory, allBinaryGameCanvas)
        end
        nothing
end


function updateTouch(this::BaseGameBehavior, allBinaryGameCanvas::jOverloadType(:AllBinaryGameCanvas))
        AllBinary.updateTouch2(allBinaryGameCanvas)
        nothing
end


function updateScreenButtonPaintable(this::BaseGameBehavior, allBinaryGameCanvas::jOverloadType(:AllBinaryGameCanvas))
        AllBinary.updateScreenButtonPaintable2(allBinaryGameCanvas)
        nothing
end


function setGameState(this::BaseGameBehavior, allBinaryGameCanvas::jOverloadType(:AllBinaryGameCanvas))
        AllBinary.updateGameState(allBinaryGameCanvas)
        nothing
end


function removeAllGameKeyInputListeners(this::BaseGameBehavior, allBinaryGameCanvas::jOverloadType(:AllBinaryGameCanvas))
        AllBinary.removeAllGameKeyInputListeners2(allBinaryGameCanvas)
        nothing
end


function updateEndGameProcessor(this::BaseGameBehavior, allBinaryGameCanvas::jOverloadType(:AllBinaryGameCanvas))
        AllBinary.updateEndGameProcessor2(allBinaryGameCanvas)
        nothing
end


function buildGame(this::BaseGameBehavior, allBinaryGameCanvas::jOverloadType(:AllBinaryGameCanvas))
        AllBinary.buildGame2(allBinaryGameCanvas)
        nothing
end


function run(this::BaseGameBehavior, allBinaryGameCanvas::jOverloadType(:AllBinaryGameCanvas))
        AllBinary.run2(allBinaryGameCanvas)
        nothing
end


function setHighScore(this::BaseGameBehavior, abeClientInformation::jOverloadType(:AbeClientInformationInterface), allBinaryGameCanvas::jOverloadType(:AllBinaryGameCanvas), name, score, autoSubmit, isLast)
        AllBinary.setHighScore2(allBinaryGameCanvas, abeClientInformation, name, score, autoSubmit, isLast)
        nothing
end

