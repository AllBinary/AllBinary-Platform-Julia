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
# package org.allbinary.game.score
# java-import java.io.ByteArrayInputStream
# java-import java.io.ByteArrayOutputStream
# java-import java.io.DataInputStream
# java-import java.io.DataOutputStream
# java-import javax.microedition.rms.RecordEnumeration
# java-import javax.microedition.rms.RecordStore
# java-import javax.microedition.rms.RecordStoreException
# java-import org.allbinary.TsUtil
# java-import org.allbinary.game.GameInfo
# java-import org.allbinary.game.configuration.persistance.NullRecordComparator
# java-import org.allbinary.game.configuration.persistance.NullRecordFilter
# java-import org.allbinary.game.configuration.persistance.NullRecordStore
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.java.exception.ExceptionUtil
# java-import org.allbinary.logic.math.SmallIntegerSingletonFactory
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
# java-import org.allbinary.persistance.PlatformRecordIdUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD

mutable struct HighScoreNamePersistanceSingleton <: JObject
    logUtil::Any
    tsUtil::Any
    commonStrings::Any
    platformRecordIdUtil::Any
    RECORD_ID::Any
    name::Any
    nameBasicArrayList::Any
    HighScoreNamePersistanceSingleton() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const HighScoreNamePersistanceSingleton_SINGLETONValue = Ref{Any}(nothing)
const HighScoreNamePersistanceSingleton_SINGLETONSet = Ref(false)
function staticGet_SINGLETON(::Type{HighScoreNamePersistanceSingleton})
    if !HighScoreNamePersistanceSingleton_SINGLETONSet[]
        HighScoreNamePersistanceSingleton_SINGLETONSet[] = true
        HighScoreNamePersistanceSingleton_SINGLETONValue[] = AllBinary.newHighScoreNamePersistanceSingleton()
    end
    HighScoreNamePersistanceSingleton_SINGLETONValue[]
end
function staticSet_SINGLETON(::Type{HighScoreNamePersistanceSingleton}, value)
    HighScoreNamePersistanceSingleton_SINGLETONSet[] = true
    HighScoreNamePersistanceSingleton_SINGLETONValue[] = value
end

function initFieldsHighScoreNamePersistanceSingleton(this::HighScoreNamePersistanceSingleton)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.tsUtil = AllBinary.getInstance(TsUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.platformRecordIdUtil = AllBinary.getInstance(PlatformRecordIdUtil)
    this.RECORD_ID = "_SN"
    this.name = AllBinary.getInstance(StringUtil).EMPTY_STRING
    this.nameBasicArrayList = AllBinary.newBasicArrayListD()
    nothing
end

function initHighScoreNamePersistanceSingleton(this::HighScoreNamePersistanceSingleton)
    initFieldsHighScoreNamePersistanceSingleton(this)
end

function newHighScoreNamePersistanceSingleton()
    this = HighScoreNamePersistanceSingleton()
    initHighScoreNamePersistanceSingleton(this)
    this
end


function getInstance(::Type{HighScoreNamePersistanceSingleton})
        return staticGet_SINGLETON(HighScoreNamePersistanceSingleton)
end


function clear(this::HighScoreNamePersistanceSingleton)
        this.name = AllBinary.getInstance(StringUtil).EMPTY_STRING
        nothing
end


function deleteAll(this::HighScoreNamePersistanceSingleton, abeClientInformation::jOverloadType(:AbeClientInformationInterface), gameInfo::jOverloadType(:GameInfo))
        local size::Int32 = AllBinary.size(this.nameBasicArrayList)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            local integer = (this.nameBasicArrayList.objectArray[index + 1])
            AllBinary.delete(this, abeClientInformation, gameInfo, AllBinary.intValue(integer))
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.clear(this)
        nothing
end


function getRecordId(this::HighScoreNamePersistanceSingleton, abeClientInformation::jOverloadType(:AbeClientInformationInterface))
        return AllBinary.getRecordId(this.platformRecordIdUtil, abeClientInformation, this.RECORD_ID)
end


function delete(this::HighScoreNamePersistanceSingleton, abeClientInformation::jOverloadType(:AbeClientInformationInterface), gameInfo::jOverloadType(:GameInfo), deleteId)
        local recordStore = staticGet_NULL_RECORD_STORE(NullRecordStore)
        try
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), "Deleting: "), deleteId)), this, this.commonStrings.delete)
            recordStore = AllBinary.openRecordStore(RecordStore, AllBinary.getRecordId(this, abeClientInformation), true)
            AllBinary.deleteRecord(recordStore, deleteId)
        catch e
            throw(e)
        finally
            if recordStore !== nothing
                AllBinary.put(PreLogUtil, "Closing RecordStore", this, this.commonStrings.delete)
                AllBinary.closeRecordStore(recordStore)
            end
        end
        nothing
end


function getIds(this::HighScoreNamePersistanceSingleton)
        return this.nameBasicArrayList
end


function load(this::HighScoreNamePersistanceSingleton, abeClientInformation::jOverloadType(:AbeClientInformationInterface), gameInfo::jOverloadType(:GameInfo))
        local recordStore = staticGet_NULL_RECORD_STORE(NullRecordStore)
        try
            if this.name == AllBinary.getInstance(StringUtil).EMPTY_STRING
                local LOADING_ID = "Loading id: "
                recordStore = AllBinary.openRecordStore(RecordStore, AllBinary.getRecordId(this, abeClientInformation), true)
                local recordEnum = AllBinary.enumerateRecords(recordStore, staticGet_NULL_RECORD_FILTER(NullRecordFilter), staticGet_NULL_RECORD_COMPARATOR(NullRecordComparator), true)
                local smallIntegerSingletonFactory = AllBinary.getInstance(SmallIntegerSingletonFactory)
                local recordAsBytes = nothing
                local byteArrayInputStream = nothing
                local inputStream = nothing
                while AllBinary.hasNextElement(recordEnum)
                    local id::Int32 = AllBinary.nextRecordId(recordEnum)
                    AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), LOADING_ID), id)), this, this.commonStrings.LOAD)
                    recordAsBytes = AllBinary.getRecord(this.tsUtil, recordStore, id)
                    byteArrayInputStream = AllBinary.newByteArrayInputStream(recordAsBytes)
                    inputStream = AllBinary.newDataInputStream(byteArrayInputStream)
                    while AllBinary.available(inputStream) > (0 % Int32)
                        this.name = AllBinary.readUTF(inputStream)
                    end
                    AllBinary.add(this.nameBasicArrayList, AllBinary.getAt(smallIntegerSingletonFactory, id))
                end
            end
        catch e
            AllBinary.save(this, abeClientInformation, gameInfo, this.name)
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), this.commonStrings.EXCEPTION_LABEL), AllBinary.getStackTrace(AllBinary.getInstance(ExceptionUtil), e))), this, this.commonStrings.LOAD)
        finally
            try
                if recordStore !== nothing
                    AllBinary.put(PreLogUtil, "Closing RecordStore", this, this.commonStrings.LOAD)
                    AllBinary.closeRecordStore(recordStore)
                end
            catch e
                AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.LOAD, e)
            end
        end
        return this.name
end


function save(this::HighScoreNamePersistanceSingleton, abeClientInformation::jOverloadType(:AbeClientInformationInterface), gameInfo::jOverloadType(:GameInfo), name)
        local recordStore = staticGet_NULL_RECORD_STORE(NullRecordStore)
        try
            AllBinary.putF(this.logUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Saving: "), name)), this, this.commonStrings.SAVE)
            recordStore = AllBinary.openRecordStore(RecordStore, AllBinary.getRecordId(this, abeClientInformation), true)
            local byteArrayOutputStream = AllBinary.newByteArrayOutputStream()
            local outputStream = AllBinary.newDataOutputStream(byteArrayOutputStream)
            AllBinary.writeUTF(outputStream, name)
            local savedGameBytes = AllBinary.toByteArray(byteArrayOutputStream)
            AllBinary.addRecord(recordStore, savedGameBytes, (0 % Int32), jArrayLength(savedGameBytes))
            this.name = name
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e)
        finally
            try
                if recordStore !== nothing
                    AllBinary.put(PreLogUtil, "Closing RecordStore", this, this.commonStrings.SAVE)
                    AllBinary.closeRecordStore(recordStore)
                end
            catch e
                AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e)
            end
        end
        nothing
end

