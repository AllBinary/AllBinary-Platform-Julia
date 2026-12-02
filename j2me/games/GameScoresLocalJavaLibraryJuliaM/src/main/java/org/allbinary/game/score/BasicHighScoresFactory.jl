# Generated Code Do Not Modify
# package org.allbinary.game.score
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.system.SoftwareInformation
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

# extends HighScoresBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct BasicHighScoresFactory <: JObject
    logUtil::Any
    abeClientInformation::Any
    highScoresArray::Any
    TOP::Any
    SCORES::Any
    PERSONAL_HIGH_SCORES::Any
    FETCH::Any
    BasicHighScoresFactory() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsBasicHighScoresFactory(this::BasicHighScoresFactory)
    this.logUtil = AllBinary.getInstance(LogUtil)
    
    this.highScoresArray = jNewArray(Any, (1 % Int32), nothing)
    this.TOP = "Top"
    this.SCORES = "Scores"
    this.PERSONAL_HIGH_SCORES = "Personal Top Scores"
    this.FETCH = "fetchHighScores"
    nothing
end


function initBasicHighScoresFactory(this::BasicHighScoresFactory, abeClientInformation::jOverloadType(:AbeClientInformationInterface), softwareInformation::jOverloadType(:SoftwareInformation))
        jInitBase(:HighScoresBase, this)
        initFieldsBasicHighScoresFactory(this)
        this.abeClientInformation = abeClientInformation
        nothing
end

function newBasicHighScoresFactory(abeClientInformation::jOverloadType(:AbeClientInformationInterface), softwareInformation::jOverloadType(:SoftwareInformation))
    initializeJavaClass(BasicHighScoresFactory)
    this = BasicHighScoresFactory()
    initBasicHighScoresFactory(this, abeClientInformation, softwareInformation)
    this
end


function fetchHighScores(this::BasicHighScoresFactory, gameInfo::jOverloadType(:GameInfo), highScoresResultsListener::jOverloadType(:HighScoresResultsListener))
        AllBinary.putF(this.logUtil, "Getting Local HighScores", this, this.FETCH)
        AllBinary.fetchHighScoresPreload(this, gameInfo, highScoresResultsListener, true)
        nothing
end


function fetchHighScoresPreload(this::BasicHighScoresFactory, gameInfo::jOverloadType(:GameInfo), highScoresResultsListener::jOverloadType(:HighScoresResultsListener), preload)
        try
            this.highScoresArray[(0 % Int32) + 1] = AllBinary.getInstance(RecordStoreHighScores, this.abeClientInformation, gameInfo, this.TOP, this.PERSONAL_HIGH_SCORES, this.SCORES, AllBinary.newScoreComparator(true))
            AllBinary.setHighScoresArray(highScoresResultsListener, this.highScoresArray)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.FETCH, e)
        end
        nothing
end


function createHighScoresHelper(this::BasicHighScoresFactory)
        return AllBinary.newHighScoresHelper2()
end


function loaded(::Type{BasicHighScoresFactory}, index2)
        if index2 >= (0 % Int32)
            return true
        end
        return false
end

