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
# java-import org.allbinary.game.ai.BasicAI
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.java.bool.BooleanFactory
# java-import org.allbinary.logic.util.visitor.Visitor
# java-import org.allbinary.string.CommonStrings

# extends Visitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct LastKeyAIVisitor <: JObject
    logUtil::Any
    TRUE::Any
    LastKeyAIVisitor() = new(nothing, nothing)
end


function initFieldsLastKeyAIVisitor(this::LastKeyAIVisitor)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.TRUE = AllBinary.getInstance(BooleanFactory).TRUE
    nothing
end


function initLastKeyAIVisitor(this::LastKeyAIVisitor)
        jInitBase(:Visitor, this)
        initFieldsLastKeyAIVisitor(this)
        nothing
        nothing
end

function newLastKeyAIVisitor()
    initializeJavaClass(LastKeyAIVisitor)
    this = LastKeyAIVisitor()
    initLastKeyAIVisitor(this)
    this
end


function visit(this::LastKeyAIVisitor, anyType)
        try
            local basicAI = (anyType)
            local key::Int32 = AllBinary.getLastKey(basicAI)
            if key != -(1 % Int32)
                AllBinary.processKeyAI(basicAI, key)
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.VISIT, e)
        end
        return this.TRUE
end

