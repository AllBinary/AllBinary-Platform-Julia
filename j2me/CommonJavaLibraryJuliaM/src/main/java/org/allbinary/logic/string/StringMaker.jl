# Generated Code Do Not Modify
# package org.allbinary.logic.string
# java-import jsinterop.annotations.JsType
# java-import jsinterop.annotations.JsMethod
# java-import jsinterop.annotations.JsConstructor

mutable struct StringMaker <: JObject
    charArray::Any
    currentLength::Int32
    StringMaker() = new(nothing, Int32(0))
end


function initFieldsStringMaker(this::StringMaker)
    
    
    nothing
end


function initStringMaker(this::StringMaker)
        initFieldsStringMaker(this)
        this.charArray = jNewArray(UInt16, (20 % Int32), UInt16(0))
        nothing
end

function newStringMaker()
    initializeJavaClass(StringMaker)
    this = StringMaker()
    initStringMaker(this)
    this
end


function append(this::StringMaker, string)
        local stringLength::Int32 = jLength(string)
        AllBinary.ensureCapacity(this, this.currentLength + stringLength)
        jGetChars(string, (0 % Int32), stringLength, this.charArray, this.currentLength)
        this.currentLength += stringLength
        return this
end


function appendchar(this::StringMaker, c)
        AllBinary.ensureCapacity(this, this.currentLength + (1 % Int32))
        this.charArray[(let old = this.currentLength; this.currentLength += Int32(1); old end) + 1] = c
        return this
end


function appendCharArray(this::StringMaker, charArray, start, end_)
        AllBinary.ensureCapacity(this, this.currentLength + (end_ - start))
        let
            local index::Int32 = start
            while index < end_
            try
            this.charArray[(let old = this.currentLength; this.currentLength += Int32(1); old end) + 1] = charArray[index + 1]
            finally
                index += Int32(1)
            end
            end
        end
        return this
end


function appendbyte(this::StringMaker, b)
        AllBinary.append(this, jstr(b))
        return this
end


function appendshort(this::StringMaker, b)
        AllBinary.append(this, jstr(b))
        return this
end


function appendint(this::StringMaker, i)
        AllBinary.append(this, jstr(i))
        return this
end


function appendlong(this::StringMaker, l)
        AllBinary.append(this, jstr(l))
        return this
end


function appendfloat(this::StringMaker, f)
        AllBinary.append(this, jstr(f))
        return this
end


function appendboolean(this::StringMaker, bool)
        if bool
            AllBinary.ensureCapacity(this, this.currentLength + (4 % Int32))
            this.charArray[(let old = this.currentLength; this.currentLength += Int32(1); old end) + 1] = UInt16('t')
            this.charArray[(let old = this.currentLength; this.currentLength += Int32(1); old end) + 1] = UInt16('r')
            this.charArray[(let old = this.currentLength; this.currentLength += Int32(1); old end) + 1] = UInt16('u')
            this.charArray[(let old = this.currentLength; this.currentLength += Int32(1); old end) + 1] = UInt16('e')
        else
            AllBinary.ensureCapacity(this, this.currentLength + (5 % Int32))
            this.charArray[(let old = this.currentLength; this.currentLength += Int32(1); old end) + 1] = UInt16('f')
            this.charArray[(let old = this.currentLength; this.currentLength += Int32(1); old end) + 1] = UInt16('a')
            this.charArray[(let old = this.currentLength; this.currentLength += Int32(1); old end) + 1] = UInt16('l')
            this.charArray[(let old = this.currentLength; this.currentLength += Int32(1); old end) + 1] = UInt16('s')
            this.charArray[(let old = this.currentLength; this.currentLength += Int32(1); old end) + 1] = UInt16('e')
        end
        return this
end


function ensureCapacity(this::StringMaker, minSize)
        local oldCapacity::Int32 = jArrayLength(this.charArray)
        if minSize > oldCapacity
            local newCapacity::Int32 = oldCapacity * (3 % Int32)
            if newCapacity < minSize
                newCapacity = minSize
            end
            local copy = jNewArray(UInt16, newCapacity, UInt16(0))
            local min::Int32 = AllBinary.min(this, jArrayLength(this.charArray), newCapacity)
            jArraycopy(this.charArray, (0 % Int32), copy, (0 % Int32), min)
            this.charArray = copy
        end
        nothing
end


function min(this::StringMaker, value, value2)
        return ((value <= value2) ? value : value2)
end


function delete(this::StringMaker, start, end_)
        this.currentLength -= (end_ - start)
        return this
end


function length(this::StringMaker)
        return this.currentLength
end


function toString(this::StringMaker)
        return jFromChars(this.charArray, (0 % Int32), this.currentLength)
end

