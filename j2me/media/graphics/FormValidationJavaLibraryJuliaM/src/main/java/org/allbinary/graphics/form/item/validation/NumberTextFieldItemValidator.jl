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
# java-import org.allbinary.graphics.form.item.ABTextFieldItem
# java-import org.allbinary.logic.control.validate.ValidatorBase
# java-import org.allbinary.logic.java.bool.BooleanFactory
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

# extends ValidatorBase: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct NumberTextFieldItemValidator <: JObject
    textFieldItem::Any
    min::Int32
    max::Int32
    maxChars::Int32
    NumberTextFieldItemValidator() = new(nothing, Int32(0), Int32(0), Int32(0))
end


function initFieldsNumberTextFieldItemValidator(this::NumberTextFieldItemValidator)
    
    
    
    
    nothing
end


function initNumberTextFieldItemValidator(this::NumberTextFieldItemValidator, textFieldItem::jOverloadType(:ABTextFieldItem), maxChars, min, max)
        jInitBase(:ValidatorBase, this)
        initFieldsNumberTextFieldItemValidator(this)
        this.textFieldItem = textFieldItem
        this.min = min
        this.max = max
        this.maxChars = maxChars
        nothing
end

function newNumberTextFieldItemValidator(textFieldItem::jOverloadType(:ABTextFieldItem), maxChars, min, max)
    initializeJavaClass(NumberTextFieldItemValidator)
    this = NumberTextFieldItemValidator()
    initNumberTextFieldItemValidator(this, textFieldItem, maxChars, min, max)
    this
end


function isNumberValid(this::NumberTextFieldItemValidator, value::jOverloadType(:Integer))
        return AllBinary.getInstance(BooleanFactory).TRUE
end


function toNumberVector(this::NumberTextFieldItemValidator, value::jOverloadType(:Integer))
        return AllBinary.newBasicArrayListD()
end


function isValid(this::NumberTextFieldItemValidator)
        local result = AllBinary.getInstance(BooleanFactory).TRUE
        local string = AllBinary.getString(this.textFieldItem)
        local textLength::Int32 = jLength(string)
        if textLength > (0 % Int32) && textLength < this.maxChars
            try
                jParseInteger(Int32, AllBinary.getString(this.textFieldItem))
            catch e
                result = AllBinary.getInstance(BooleanFactory).FALSE
            end
        else
            if textLength < (1 % Int32)
                result = AllBinary.getInstance(BooleanFactory).FALSE
            elseif textLength > this.maxChars
                result = AllBinary.getInstance(BooleanFactory).FALSE
            end
        end
        return result
end


function toList(this::NumberTextFieldItemValidator)
        local list = AllBinary.newBasicArrayListD()
        local string = AllBinary.getString(this.textFieldItem)
        local textLength::Int32 = jLength(string)
        local label = AllBinary.getLabel(this.textFieldItem)
        local name = jSubstring(label, (0 % Int32), jLength(label) - (2 % Int32))
        local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
        local stringMaker = AllBinary.newStringMaker()
        if textLength > (0 % Int32) && textLength < this.maxChars
            try
                local number = AllBinary.createInstance(smallIntegerSingletonFactory, jParseInteger(Int32, AllBinary.getString(this.textFieldItem)))
                if AllBinary.intValue(number) > this.min
                    AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
                    AllBinary.add(list, AllBinary.toString(AllBinary.append(AllBinary.append(stringMaker, name), " is to small")))
                elseif AllBinary.intValue(number) > this.max
                    AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
                    AllBinary.add(list, AllBinary.toString(AllBinary.append(AllBinary.append(stringMaker, name), " is to large")))
                end
            catch e
                AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
                AllBinary.add(list, AllBinary.toString(AllBinary.append(AllBinary.append(stringMaker, name), " is not a number")))
            end
        else
            if textLength < (1 % Int32)
                AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
                AllBinary.add(list, AllBinary.toString(AllBinary.append(AllBinary.append(stringMaker, name), " is to short")))
            elseif textLength > this.maxChars
                AllBinary.delete(stringMaker, (0 % Int32), AllBinary.length(stringMaker))
                AllBinary.add(list, AllBinary.toString(AllBinary.append(AllBinary.append(stringMaker, name), " is to long")))
            end
        end
        return list
end

