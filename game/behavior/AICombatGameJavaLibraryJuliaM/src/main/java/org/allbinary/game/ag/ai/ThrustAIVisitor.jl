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
# java-import javax.microedition.lcdui.Canvas
# java-import org.allbinary.game.ai.BasicAI
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.java.bool.BooleanFactory
# java-import org.allbinary.logic.util.visitor.Visitor
# java-import org.allbinary.string.CommonStrings

# extends Visitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct ThrustAIVisitor <: JObject
    logUtil::Any
    TRUE::Any
    ThrustAIVisitor() = new(nothing, nothing)
end


function initFieldsThrustAIVisitor(this::ThrustAIVisitor)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.TRUE = AllBinary.getInstance(BooleanFactory).TRUE
    nothing
end


function initThrustAIVisitor(this::ThrustAIVisitor)
        jInitBase(:Visitor, this)
        initFieldsThrustAIVisitor(this)
        nothing
        nothing
end

function newThrustAIVisitor()
    initializeJavaClass(ThrustAIVisitor)
    this = ThrustAIVisitor()
    initThrustAIVisitor(this)
    this
end


function visit(this::ThrustAIVisitor, anyType)
        try
            local basicAI = (anyType)
            AllBinary.processKeyAI(basicAI, staticGet_UP(Canvas))
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.VISIT, e)
        end
        return this.TRUE
end

