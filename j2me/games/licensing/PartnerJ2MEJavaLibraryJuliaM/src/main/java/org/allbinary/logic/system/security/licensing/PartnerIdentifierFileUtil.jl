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
# package org.allbinary.logic.system.security.licensing
# java-import java.io.InputStream
# java-import java.io.InputStreamReader
# java-import org.allbinary.data.resource.ResourceUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.string.CommonStrings

mutable struct PartnerIdentifierFileUtil <: JObject
    logUtil::Any
    FILE_NAME::Any
    PartnerIdentifierFileUtil() = new(nothing, nothing)
end

const PartnerIdentifierFileUtil_instanceValue = Ref{Any}(nothing)
const PartnerIdentifierFileUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{PartnerIdentifierFileUtil})
    if !PartnerIdentifierFileUtil_instanceSet[]
        PartnerIdentifierFileUtil_instanceSet[] = true
        PartnerIdentifierFileUtil_instanceValue[] = AllBinary.newPartnerIdentifierFileUtil()
    end
    PartnerIdentifierFileUtil_instanceValue[]
end
function staticSet_instance(::Type{PartnerIdentifierFileUtil}, value)
    PartnerIdentifierFileUtil_instanceSet[] = true
    PartnerIdentifierFileUtil_instanceValue[] = value
end

function initFieldsPartnerIdentifierFileUtil(this::PartnerIdentifierFileUtil)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.FILE_NAME = "partner.txt"
    nothing
end

function initPartnerIdentifierFileUtil(this::PartnerIdentifierFileUtil)
    initFieldsPartnerIdentifierFileUtil(this)
end

function newPartnerIdentifierFileUtil()
    this = PartnerIdentifierFileUtil()
    initPartnerIdentifierFileUtil(this)
    this
end


function getInstance(::Type{PartnerIdentifierFileUtil})
        return staticGet_instance(PartnerIdentifierFileUtil)
end


function get(this::PartnerIdentifierFileUtil)
        try
            local resourceUtil = AllBinary.getInstance(ResourceUtil)
            local inputStream = AllBinary.getResourceAsStream(resourceUtil, this.FILE_NAME)
            local inputStreamReader = AllBinary.newInputStreamReader(inputStream)
            local chars = jNewArray(UInt16, (30 % Int32), UInt16(0))
            local size::Int32 = AllBinary.read(inputStreamReader, chars)
            local partnerString = AllBinary.getInstance(StringUtil).EMPTY_STRING
            if size > (0 % Int32)
                partnerString = jFromChars(chars, (0 % Int32), size)
            end
            AllBinary.close(inputStreamReader)
            return partnerString
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.put(this.logUtil, commonStrings.EXCEPTION, this, commonStrings.GET, e)
            return AllBinary.getInstance(StringUtil).NULL_STRING
        end
end

