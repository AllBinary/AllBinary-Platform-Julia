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
# package org.allbinary.logic.system.security.crypt.jcehelper
# java-import java.security.spec.KeySpec
# java-import javax.crypto.spec.DESKeySpec
# java-import javax.crypto.spec.DESedeKeySpec
# java-import org.allbinary.TsUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.string.CommonStrings

mutable struct KeySpecFactory <: JObject
    DES::Any
    DESEDE::Any
    BLOWFISH::Any
    KeySpecFactory() = new(nothing, nothing, nothing)
end

const KeySpecFactory_instanceValue = Ref{Any}(nothing)
const KeySpecFactory_instanceSet = Ref(false)
function staticGet_instance(::Type{KeySpecFactory})
    if !KeySpecFactory_instanceSet[]
        KeySpecFactory_instanceSet[] = true
        KeySpecFactory_instanceValue[] = AllBinary.newKeySpecFactory()
    end
    KeySpecFactory_instanceValue[]
end
function staticSet_instance(::Type{KeySpecFactory}, value)
    KeySpecFactory_instanceSet[] = true
    KeySpecFactory_instanceValue[] = value
end

function initFieldsKeySpecFactory(this::KeySpecFactory)
    this.DES = "DES"
    this.DESEDE = "DESede"
    this.BLOWFISH = "Blowfish"
    nothing
end


function getInstance(::Type{KeySpecFactory})
        return staticGet_instance(KeySpecFactory)
end


function initKeySpecFactory(this::KeySpecFactory)
        initFieldsKeySpecFactory(this)
        nothing
        nothing
end

function newKeySpecFactory()
    initializeJavaClass(KeySpecFactory)
    this = KeySpecFactory()
    initKeySpecFactory(this)
    this
end


function getInstance(this::KeySpecFactory, algorithm, keyData)
        try
            local tsUtil = AllBinary.getInstance(TsUtil)
            if AllBinary.compareTo(tsUtil, algorithm, this.DES) == (0 % Int32)
                return AllBinary.newDESKeySpec(keyData)
            elseif AllBinary.compareTo(tsUtil, algorithm, this.DESEDE) == (0 % Int32)
                return AllBinary.newDESedeKeySpec(keyData)
            else
                throw(jNewException("RuntimeException", ""))
            end
        catch e
            local commonStrings = AllBinary.getInstance(CommonStrings)
            AllBinary.putOE(PreLogUtil, commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            throw(jNewException("RuntimeException", ""))
        end
end

