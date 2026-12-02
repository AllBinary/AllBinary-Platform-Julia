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
# java-import org.allbinary.util.CircularIndexUtil

# extends HighScoresHelperBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct HighScoresHelper <: JObject
    circularIndexUtil::Any
    lastIndex::Int32
    HighScoresHelper() = new(nothing, Int32(0))
end


function initFieldsHighScoresHelper(this::HighScoresHelper)
    this.circularIndexUtil = AllBinary.createInstanceAt(CircularIndexUtil, (0 % Int32), (0 % Int32))
    this.lastIndex = -(1 % Int32)
    nothing
end

function initHighScoresHelper(this::HighScoresHelper)
    jInitBase(:HighScoresHelperBase, this)
    initFieldsHighScoresHelper(this)
end

function newHighScoresHelper()
    this = HighScoresHelper()
    initHighScoresHelper(this)
    this
end


function setHighScoresArray(this::HighScoresHelper, highScoresArrayP)
        jSuperInvoke(AllBinary.setHighScoresArray, HighScoresHelperBase, this, highScoresArrayP)
        AllBinary.setSize(this.circularIndexUtil, jArrayLength(this.highScoresArrayP))
        nothing
end


function getNextHighScores(this::HighScoresHelper)
        local highScores = this.highScoresArrayP[AllBinary.getIndex(this.circularIndexUtil) + 1]
        local index::Int32 = (0 % Int32)
        while (AllBinary.getTotal(highScores) < (1 % Int32) || this.lastIndex == AllBinary.getIndex(this.circularIndexUtil)) && index < jArrayLength(this.highScoresArrayP)
            AllBinary.next(this.circularIndexUtil)
            highScores = this.highScoresArrayP[AllBinary.getIndex(this.circularIndexUtil) + 1]
            index += Int32(1)
        end
        this.lastIndex = AllBinary.getIndex(this.circularIndexUtil)
        return highScores
end


function isAnyHighScores(this::HighScoresHelper)
        if jArrayLength(this.highScoresArrayP) < (1 % Int32)
            return false
        end
        local anyScores::Bool = false
        local highScores = nothing
        let
            local index::Int32 = jArrayLength(this.highScoresArrayP) - (1 % Int32)
            while index >= (0 % Int32)
            try
            highScores = this.highScoresArrayP[index + 1]
            if AllBinary.getTotal(highScores) > (0 % Int32)
                anyScores = true
            end
            finally
                index -= Int32(1)
            end
            end
        end
        return anyScores
end

