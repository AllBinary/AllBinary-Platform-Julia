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
# java-import java.io.BufferedWriter
# java-import java.io.FileReader
# java-import java.io.FileWriter
# java-import org.allbinary.logic.io.file.AbFile
# java-import org.allbinary.logic.io.file.AbFileNativeUtil
# java-import org.allbinary.logic.string.StringUtil

mutable struct BufferedIOUtil <: JObject
    BufferedIOUtil() = new()
end


function initFieldsBufferedIOUtil(this::BufferedIOUtil)
    nothing
end

function initBufferedIOUtil(this::BufferedIOUtil)
    initFieldsBufferedIOUtil(this)
end

function newBufferedIOUtil()
    this = BufferedIOUtil()
    initBufferedIOUtil(this)
    this
end


function copy(::Type{BufferedIOUtil}, backupFile::jOverloadType(:AbFile), backupFileBak::jOverloadType(:AbFile))
        local line = AllBinary.getInstance(StringUtil).EMPTY_STRING
        local tmpOut = AllBinary.newBufferedWriter(AllBinary.newFileWriter(AllBinary.get(AbFileNativeUtil, backupFileBak)))
        local tmpIn = AllBinary.newBufferedReader(AllBinary.newFileReader(AllBinary.get(AbFileNativeUtil, backupFile)))
        while AllBinary.ready(tmpIn)
            line = AllBinary.readLine(tmpIn)
            AllBinary.write(tmpOut, line, (0 % Int32), jLength(line))
            AllBinary.newLine(tmpOut)
        end
        AllBinary.flush(tmpOut)
        nothing
end

