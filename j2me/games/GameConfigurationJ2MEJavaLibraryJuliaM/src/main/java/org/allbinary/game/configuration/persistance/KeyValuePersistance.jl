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
# package org.allbinary.game.configuration.persistance
# java-import java.io.ByteArrayInputStream
# java-import java.io.ByteArrayOutputStream
# java-import java.io.DataInputStream
# java-import java.io.DataOutputStream
# java-import javax.microedition.rms.RecordEnumeration
# java-import javax.microedition.rms.RecordStore
# java-import org.allbinary.TsUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.util.ABHashtable
# java-import org.allbinary.util.HashtableUtil

# extends BasicPersitance: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct KeyValuePersistance <: JObject
    tsUtil::Any
    KeyValuePersistance() = new(nothing)
end


function initFieldsKeyValuePersistance(this::KeyValuePersistance)
    this.tsUtil = AllBinary.getInstance(TsUtil)
    nothing
end


function initKeyValuePersistance(this::KeyValuePersistance, recordId)
        jInitBase(:BasicPersitance, this, recordId)
        initFieldsKeyValuePersistance(this)
        nothing
end

function newKeyValuePersistance(recordId)
    initializeJavaClass(KeyValuePersistance)
    this = KeyValuePersistance()
    initKeyValuePersistance(this, recordId)
    this
end


function loadAll(this::KeyValuePersistance, abeClientInformation::jOverloadType(:AbeClientInformationInterface))
        AllBinary.loadAllSize(this, abeClientInformation, (1 % Int32))
        nothing
end


function loadAllSize(this::KeyValuePersistance, abeClientInformation::jOverloadType(:AbeClientInformationInterface), size)
        local recordStore = staticGet_NULL_RECORD_STORE(NullRecordStore)
        try
            recordStore = AllBinary.openRecordStore(RecordStore, AllBinary.getRecordId(this, abeClientInformation), true)
            local recordEnum = AllBinary.enumerateRecords(recordStore, staticGet_NULL_RECORD_FILTER(NullRecordFilter), staticGet_NULL_RECORD_COMPARATOR(NullRecordComparator), true)
            local hashtable = nothing
            local name = nothing
            local value = nothing
            local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
            local stringBuffer = AllBinary.newStringMaker()
            local recordAsBytes = nothing
            local byteArrayInputStream = nothing
            local inputStream = nothing
            while AllBinary.hasNextElement(recordEnum)
                local id::Int32 = AllBinary.nextRecordId(recordEnum)
                AllBinary.delete(stringBuffer, (0 % Int32), AllBinary.length(stringBuffer))
                AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(stringBuffer, this.persistanceStrings.LOADING_ID), id)), this, this.persistanceStrings.LOAD_ALL)
                recordAsBytes = AllBinary.getRecord(this.tsUtil, recordStore, id)
                if recordAsBytes !== nothing
                    byteArrayInputStream = AllBinary.newByteArrayInputStream(recordAsBytes)
                    inputStream = AllBinary.newDataInputStream(byteArrayInputStream)
                    hashtable = AllBinary.newABHashtable()
                    let
                        local index::Int32 = (0 % Int32)
                        while index < size
                        try
                        name = AllBinary.readUTF(inputStream)
                        AllBinary.readUTF(inputStream)
                        value = AllBinary.readUTF(inputStream)
                        AllBinary.put(hashtable, name, value)
                        finally
                            index += Int32(1)
                        end
                        end
                    end
                    AllBinary.add(this.valueList, hashtable)
                    AllBinary.add(this.idList, AllBinary.getAt(smallIntegerSingletonFactory, id))
                end
            end
        catch e
            throw(e)
        finally
            if recordStore !== nothing
                AllBinary.put(PreLogUtil, this.persistanceStrings.CLOSING_RECORDSTORE, this, this.persistanceStrings.LOAD_ALL)
                AllBinary.closeRecordStore(recordStore)
            end
        end
        nothing
end


function save(this::KeyValuePersistance, abeClientInformation::jOverloadType(:AbeClientInformationInterface), hashtable::jOverloadType(:ABHashtable))
        local recordStore = staticGet_NULL_RECORD_STORE(NullRecordStore)
        try
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.persistanceStrings.SAVING), AllBinary.toString(AllBinary.getInstance(StringUtil), hashtable))), this, this.commonStrings.SAVE)
            recordStore = AllBinary.openRecordStore(RecordStore, AllBinary.getRecordId(this, abeClientInformation), true)
            local byteArrayOutputStream = AllBinary.newByteArrayOutputStream()
            local outputStream = AllBinary.newDataOutputStream(byteArrayOutputStream)
            local value = nothing
            local commonSeps = AllBinary.getInstance(CommonSeps)
            local objectArray = AllBinary.getKeysAsArray(AllBinary.getInstance(HashtableUtil), hashtable)
            local anyType = nothing
            local size::Int32 = jArrayLength(objectArray)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                AllBinary.writeUTF(outputStream, (objectArray[index + 1]))
                AllBinary.writeUTF(outputStream, commonSeps.EQUALS)
                anyType = (objectArray[index + 1])
                value = (AllBinary.get(hashtable, anyType))
                AllBinary.writeUTF(outputStream, value)
                finally
                    index += Int32(1)
                end
                end
            end
            local tsUtil = AllBinary.getInstance(TsUtil)
            local savedGameBytes = AllBinary.getByteArray(tsUtil, AllBinary.toString(byteArrayOutputStream))
            AllBinary.addRecord(recordStore, savedGameBytes, (0 % Int32), jArrayLength(savedGameBytes))
        catch e
            throw(e)
        finally
            if recordStore !== nothing
                AllBinary.put(PreLogUtil, this.persistanceStrings.CLOSING_RECORDSTORE, this, this.commonStrings.SAVE)
                AllBinary.closeRecordStore(recordStore)
            end
        end
        nothing
end


function get(this::KeyValuePersistance, index)
        local hashtable = (this.valueList.objectArray[index + 1])
        return hashtable
end

