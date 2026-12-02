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
# package org.allbinary.game.input
# java-import java.io.ByteArrayInputStream
# java-import java.io.ByteArrayOutputStream
# java-import java.io.DataInputStream
# java-import java.io.DataOutputStream
# java-import javax.microedition.rms.RecordEnumeration
# java-import javax.microedition.rms.RecordStore
# java-import org.allbinary.TsUtil
# java-import org.allbinary.game.configuration.persistance.BasicPersitance
# java-import org.allbinary.game.configuration.persistance.NullRecordComparator
# java-import org.allbinary.game.configuration.persistance.NullRecordFilter
# java-import org.allbinary.game.configuration.persistance.NullRecordStore
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.allbinary.string.CommonSeps
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.HashtableUtil
# java-import org.allbinary.logic.StdUtil
# java-import org.allbinary.util.ABHashtable

#GameInputPersistanceLibrary
# extends BasicPersitance: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct InputPersistance <: JObject
    tsUtil::Any
    hashtableUtil::Any
    InputPersistance() = new(nothing, nothing)
end


function initFieldsInputPersistance(this::InputPersistance)
    this.tsUtil = AllBinary.getInstance(TsUtil)
    this.hashtableUtil = AllBinary.getInstance(HashtableUtil)
    nothing
end


function initInputPersistance(this::InputPersistance, name)
        jInitBase(:BasicPersitance, this, name)
        initFieldsInputPersistance(this)
        nothing
end

function newInputPersistance(name)
    initializeJavaClass(InputPersistance)
    this = InputPersistance()
    initInputPersistance(this, name)
    this
end


function loadAll(this::InputPersistance, abeClientInformation::jOverloadType(:AbeClientInformationInterface))
        local recordStore = staticGet_NULL_RECORD_STORE(NullRecordStore)
        try
            recordStore = AllBinary.openRecordStore(RecordStore, AllBinary.getRecordId(this, abeClientInformation), true)
            local recordEnum = AllBinary.enumerateRecords(recordStore, staticGet_NULL_RECORD_FILTER(NullRecordFilter), staticGet_NULL_RECORD_COMPARATOR(NullRecordComparator), true)
            local gameActionInputId::Int64 = Int64(0)
            local inputId::Int64 = Int64(0)
            local gameActionInput = nothing
            local input = nothing
            local hashtable = nothing
            local gameKeyFactory = AllBinary.getInstance(GameKeyMappingFactory)
            local stringBuffer = AllBinary.newStringMaker()
            local inputFactory = AllBinary.getInstance(InputFactory)
            local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
            local stdUtil = AllBinary.getInstance(StdUtil)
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
                    hashtable = AllBinary.createHashtable(stdUtil)
                    local value::Int32 = Int32(0)
                    while AllBinary.available(inputStream) > (0 % Int32)
                        local gameActionInputIdAsString = AllBinary.readUTF(inputStream)
                        value = jParseInteger(Int32, gameActionInputIdAsString)
                        gameActionInputId = jNarrow(Int64, value)
                        AllBinary.readUTF(inputStream)
                        value = jParseInteger(Int32, AllBinary.readUTF(inputStream))
                        inputId = jNarrow(Int64, value)
                        gameActionInput = AllBinary.getGameKey(gameKeyFactory, jNarrow(Int32, gameActionInputId))
                        input = AllBinary.getInstanceById(inputFactory, jNarrow(Int32, inputId))
                        if input === inputFactory.NO_INPUT || gameActionInput === nothing
                            AllBinary.delete(stringBuffer, (0 % Int32), AllBinary.length(stringBuffer))
                            if input === inputFactory.NO_INPUT
                                AllBinary.append(stringBuffer, this.persistanceStrings.ERROR_LOADING_ID)
                                AllBinary.appendlong(stringBuffer, inputId)
                                AllBinary.append(stringBuffer, this.persistanceStrings.GAME_ACTION_INPUT)
                                AllBinary.appendlong(stringBuffer, gameActionInputId)
                                AllBinary.put(PreLogUtil, AllBinary.toString(stringBuffer), this, this.persistanceStrings.LOAD_ALL)
                            end
                            if gameActionInput === nothing
                                AllBinary.delete(stringBuffer, (0 % Int32), AllBinary.length(stringBuffer))
                                AllBinary.append(stringBuffer, this.persistanceStrings.ERROR_LOADING)
                                AllBinary.appendlong(stringBuffer, gameActionInputId)
                                AllBinary.append(stringBuffer, this.persistanceStrings.ID)
                                AllBinary.appendlong(stringBuffer, inputId)
                                AllBinary.put(PreLogUtil, AllBinary.toString(stringBuffer), this, this.persistanceStrings.LOAD_ALL)
                            end
                        else
                            nothing
                        end
                        AllBinary.put(hashtable, input, gameActionInput)
                    end
                    AllBinary.add(this.valueList, hashtable)
                    AllBinary.add(this.idList, AllBinary.getAt(smallIntegerSingletonFactory, id))
                else
                    nothing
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


function save(this::InputPersistance, abeClientInformation::jOverloadType(:AbeClientInformationInterface), hashtable::jOverloadType(:ABHashtable))
        local recordStore = staticGet_NULL_RECORD_STORE(NullRecordStore)
        try
            local stringBuffer = AllBinary.newStringMaker()
            AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.append(AllBinary.append(stringBuffer, this.persistanceStrings.SAVING), AllBinary.toString(AllBinary.getInstance(StringUtil), hashtable))), this, this.commonStrings.SAVE)
            recordStore = AllBinary.openRecordStore(RecordStore, AllBinary.getRecordId(this, abeClientInformation), true)
            local byteArrayOutputStream = AllBinary.newByteArrayOutputStream()
            local outputStream = AllBinary.newDataOutputStream(byteArrayOutputStream)
            local gameActionInput = nothing
            local list = nothing
            local input = nothing
            local savedGameBytes = nothing
            local commonSeps = AllBinary.getInstance(CommonSeps)
            local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
            local inputObjectArray = AllBinary.getKeysAsArray(this.hashtableUtil, hashtable)
            local size::Int32 = jArrayLength(inputObjectArray)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                gameActionInput = (inputObjectArray[index + 1])
                list = (AllBinary.get(hashtable, (inputObjectArray[index + 1])))
                let
                    local index2::Int32 = (0 % Int32)
                    while index2 < AllBinary.size(list)
                    try
                    local gameActionInputIdAsString = AllBinary.toString(AllBinary.getAt(smallIntegerSingletonFactory, AllBinary.getId(gameActionInput)))
                    AllBinary.writeUTF(outputStream, gameActionInputIdAsString)
                    AllBinary.writeUTF(outputStream, commonSeps.EQUALS)
                    input = (list.objectArray[index2 + 1])
                    local inputIdAsString = AllBinary.toString(AllBinary.getAt(smallIntegerSingletonFactory, AllBinary.getId(input)))
                    AllBinary.writeUTF(outputStream, inputIdAsString)
                    finally
                        index2 += Int32(1)
                    end
                    end
                end
                finally
                    index += Int32(1)
                end
                end
            end
            savedGameBytes = AllBinary.toByteArray(byteArrayOutputStream)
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

