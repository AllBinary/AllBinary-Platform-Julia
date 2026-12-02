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
# package org.allbinary.logic.io
# java-import java.io.BufferedReader
# java-import java.io.FileReader
# java-import org.allbinary.logic.io.file.AbFile
# java-import org.allbinary.logic.io.file.AbFileNativeUtil

mutable struct BufferedLineReader <: JObject
    tmpIn::Any
    BufferedLineReader() = new(nothing)
end


function initFieldsBufferedLineReader(this::BufferedLineReader)
    
    nothing
end


function initBufferedLineReader(this::BufferedLineReader, file::jOverloadType(:AbFile))
        initFieldsBufferedLineReader(this)
        this.tmpIn = AllBinary.newBufferedReader(AllBinary.newFileReader(AllBinary.get(AbFileNativeUtil, file)))
        nothing
end

function newBufferedLineReader(file::jOverloadType(:AbFile))
    initializeJavaClass(BufferedLineReader)
    this = BufferedLineReader()
    initBufferedLineReader(this, file)
    this
end


function readUpToLines(this::BufferedLineReader, readAheadIndex)
        nothing
        nothing
end


function readLine(this::BufferedLineReader)
        return AllBinary.readLine(this.tmpIn)
end


function ready(this::BufferedLineReader)
        return AllBinary.ready(this.tmpIn)
end


function getSize(this::BufferedLineReader)
        return Int64(0)
end


function getCurrent(this::BufferedLineReader)
        return (0 % Int32)
end

