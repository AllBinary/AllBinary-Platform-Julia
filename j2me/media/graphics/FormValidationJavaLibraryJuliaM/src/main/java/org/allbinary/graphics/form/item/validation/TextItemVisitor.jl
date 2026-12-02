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
# package org.allbinary.graphics.form.item.validation
# java-import org.allbinary.logic.java.bool.BooleanFactory
# java-import org.allbinary.logic.util.visitor.Visitor

# extends Visitor: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TextItemVisitor <: JObject
    TextItemVisitor() = new()
end


function initFieldsTextItemVisitor(this::TextItemVisitor)
    nothing
end


function initTextItemVisitor(this::TextItemVisitor)
        jInitBase(:Visitor, this)
        initFieldsTextItemVisitor(this)
        nothing
        nothing
end

function newTextItemVisitor()
    initializeJavaClass(TextItemVisitor)
    this = TextItemVisitor()
    initTextItemVisitor(this)
    this
end


function visit(this::TextItemVisitor, anyType)
        local value = (anyType)
        if jLength(value) < (2 % Int32)
            return AllBinary.getInstance(BooleanFactory).TRUE
        else
            return AllBinary.getInstance(BooleanFactory).FALSE
        end
end

