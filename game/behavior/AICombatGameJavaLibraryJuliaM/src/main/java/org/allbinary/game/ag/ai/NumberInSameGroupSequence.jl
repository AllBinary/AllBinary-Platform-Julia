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
# package org.allbinary.game.ag.ai
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory

mutable struct NumberInSameGroupSequence <: JObject
    NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO::Any
    NUMBER_ON_SAME_TEAM_SEQUENCE_ONE::Any
    NUMBER_ON_SAME_TEAM_SEQUENCE_TWO::Any
    NUMBER_ON_SAME_TEAM_SEQUENCE_THREE::Any
    NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR::Any
    NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE::Any
    NUMBER_ON_SAME_TEAM_SEQUENCE_SIX::Any
    NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN::Any
    NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT::Any
    NUMBER_ON_SAME_TEAM_SEQUENCE_NINE::Any
    NUMBER_ON_SAME_TEAM_SEQUENCE::Any
    NumberInSameGroupSequence() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsNumberInSameGroupSequence(this::NumberInSameGroupSequence)
    
    
    
    
    
    
    
    
    
    
    
    nothing
end


function getInstance(::Type{NumberInSameGroupSequence})
        return AllBinary.newNumberInSameGroupSequence()
end


function initNumberInSameGroupSequence(this::NumberInSameGroupSequence)
        initFieldsNumberInSameGroupSequence(this)
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO = AllBinary.getAt(smallIntegerSingletonFactory, (100 % Int32))
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE = AllBinary.getAt(smallIntegerSingletonFactory, (101 % Int32))
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_TWO = AllBinary.getAt(smallIntegerSingletonFactory, (102 % Int32))
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE = AllBinary.getAt(smallIntegerSingletonFactory, (103 % Int32))
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR = AllBinary.getAt(smallIntegerSingletonFactory, (104 % Int32))
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE = AllBinary.getAt(smallIntegerSingletonFactory, (105 % Int32))
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX = AllBinary.getAt(smallIntegerSingletonFactory, (106 % Int32))
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN = AllBinary.getAt(smallIntegerSingletonFactory, (107 % Int32))
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT = AllBinary.getAt(smallIntegerSingletonFactory, (108 % Int32))
        this.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE = AllBinary.getAt(smallIntegerSingletonFactory, (109 % Int32))
        this.NUMBER_ON_SAME_TEAM_SEQUENCE = Int32[this.NUMBER_ON_SAME_TEAM_SEQUENCE_ZERO, this.NUMBER_ON_SAME_TEAM_SEQUENCE_ONE, this.NUMBER_ON_SAME_TEAM_SEQUENCE_THREE, this.NUMBER_ON_SAME_TEAM_SEQUENCE_FOUR, this.NUMBER_ON_SAME_TEAM_SEQUENCE_FIVE, this.NUMBER_ON_SAME_TEAM_SEQUENCE_SIX, this.NUMBER_ON_SAME_TEAM_SEQUENCE_SEVEN, this.NUMBER_ON_SAME_TEAM_SEQUENCE_EIGHT, this.NUMBER_ON_SAME_TEAM_SEQUENCE_NINE]
        nothing
end

function newNumberInSameGroupSequence()
    initializeJavaClass(NumberInSameGroupSequence)
    this = NumberInSameGroupSequence()
    initNumberInSameGroupSequence(this)
    this
end

