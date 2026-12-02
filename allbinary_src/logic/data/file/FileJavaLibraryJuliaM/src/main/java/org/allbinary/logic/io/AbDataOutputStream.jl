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
# java-import java.io.DataOutputStream
# java-import java.io.OutputStream

# extends DataOutputStream: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct AbDataOutputStream <: JObject
    AbDataOutputStream() = new()
end


function initFieldsAbDataOutputStream(this::AbDataOutputStream)
    nothing
end


function initAbDataOutputStream(this::AbDataOutputStream, out::jOverloadType(:OutputStream))
        jInitBase(:DataOutputStream, this, out)
        nothing
end

function newAbDataOutputStream(out::jOverloadType(:OutputStream))
    initializeJavaClass(AbDataOutputStream)
    this = AbDataOutputStream()
    initAbDataOutputStream(this, out)
    this
end

