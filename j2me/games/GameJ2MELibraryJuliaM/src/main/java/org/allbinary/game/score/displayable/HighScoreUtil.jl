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
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.game.score.HighScore
# java-import org.allbinary.game.score.HighScoreNamePersistanceSingleton
# java-import org.allbinary.game.score.HighScores
# java-import org.allbinary.game.score.HighScoresFactoryInterface
# java-import org.allbinary.game.score.HighScoresHelperBaseInterface
# java-import org.allbinary.game.score.HighScoresResultsListener
# java-import org.allbinary.graphics.displayable.MyCanvas
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.allbinary.string.CommonStrings
# java-interfaces HighScoreUtil HighScoresResultsListener

mutable struct HighScoreUtil <: JObject
    logUtil::Any
    commonStrings::Any
    highScoresFactoryInterface::Any
    highScoresArray::Any
    highScore::Any
    abeClientInformation::Any
    gameInfo::Any
    highScoresHelper::Any
    firstTime::Bool
    HighScoreUtil() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, false)
end

const HighScoreUtil_SUBMIT_TEXTBOX_COMMANDValue = Ref{Any}(nothing)
const HighScoreUtil_SUBMIT_TEXTBOX_COMMANDSet = Ref(false)
function staticGet_SUBMIT_TEXTBOX_COMMAND(::Type{HighScoreUtil})
    if !HighScoreUtil_SUBMIT_TEXTBOX_COMMANDSet[]
        HighScoreUtil_SUBMIT_TEXTBOX_COMMANDSet[] = true
        HighScoreUtil_SUBMIT_TEXTBOX_COMMANDValue[] = AllBinary.newCommand("Submit", AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SCREEN(Command), (1 % Int32))
    end
    HighScoreUtil_SUBMIT_TEXTBOX_COMMANDValue[]
end
function staticSet_SUBMIT_TEXTBOX_COMMAND(::Type{HighScoreUtil}, value)
    HighScoreUtil_SUBMIT_TEXTBOX_COMMANDSet[] = true
    HighScoreUtil_SUBMIT_TEXTBOX_COMMANDValue[] = value
end

function initFieldsHighScoreUtil(this::HighScoreUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    
    
    
    
    
    
    this.firstTime = true
    nothing
end


function initHighScoreUtil(this::HighScoreUtil, highScoresFactoryInterface::jOverloadType(:HighScoresFactoryInterface), highScoresHelper::jOverloadType(:HighScoresHelperBaseInterface), abeClientInformation::jOverloadType(:AbeClientInformationInterface), gameInfo::jOverloadType(:GameInfo), cmdListener::jOverloadType(:CommandListener), name, highScore::jOverloadType(:HighScore))
        initFieldsHighScoreUtil(this)
        this.highScoresFactoryInterface = highScoresFactoryInterface
        this.highScoresHelper = highScoresHelper
        this.highScoresArray = AllBinary.getHighScoresArray(this.highScoresHelper)
        this.highScore = highScore
        this.abeClientInformation = abeClientInformation
        this.gameInfo = gameInfo
        nothing
end

function newHighScoreUtil(highScoresFactoryInterface::jOverloadType(:HighScoresFactoryInterface), highScoresHelper::jOverloadType(:HighScoresHelperBaseInterface), abeClientInformation::jOverloadType(:AbeClientInformationInterface), gameInfo::jOverloadType(:GameInfo), cmdListener::jOverloadType(:CommandListener), name, highScore::jOverloadType(:HighScore))
    initializeJavaClass(HighScoreUtil)
    this = HighScoreUtil()
    initHighScoreUtil(this, highScoresFactoryInterface, highScoresHelper, abeClientInformation, gameInfo, cmdListener, name, highScore)
    this
end


function setHighScoresArray(this::HighScoreUtil, highScoresArray)
        this.highScoresArray = highScoresArray
        this.firstTime = false
        AllBinary.saveHighScore(this)
        nothing
end


function update(this::HighScoreUtil, name)
        AllBinary.save(AllBinary.getInstance(HighScoreNamePersistanceSingleton), this.abeClientInformation, this.gameInfo, name)
        AllBinary.setName(this.highScore, name)
        nothing
end


function saveHighScore(this::HighScoreUtil)
        AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.commonStrings.START), AllBinary.toString(AllBinary.getInstance(StringUtil), this.highScore))), this, "saveHighScore")
        local size::Int32 = jArrayLength(this.highScoresArray)
        if this.firstTime && size == (0 % Int32)
            AllBinary.putF(this.logUtil, "Games canvas did not give us any HighScores", this, "saveHighScore")
            AllBinary.fetchHighScores(this.highScoresFactoryInterface, this.gameInfo, this)
            return
        end
        local highScores = nothing
        local highScoresAsString = nothing
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            highScores = this.highScoresArray[index + 1]
            AllBinary.addHighScore(highScores, this.highScore)
            highScoresAsString = AllBinary.toString(highScores)
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Added/Adding Score: "), highScoresAsString)), this, "saveHighScore")
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.setHighScoresArray(this.highScoresHelper, this.highScoresArray)
        nothing
end


function submit(this::HighScoreUtil, myCanvas::jOverloadType(:MyCanvas))
        local commandListener = AllBinary.getCustomCommandListener(myCanvas)
        AllBinary.commandAction(commandListener, staticGet_SUBMIT_TEXTBOX_COMMAND(HighScoreUtil), myCanvas)
        nothing
end

