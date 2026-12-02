# Generated Code Do Not Modify
# package org.allbinary.time
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.logic.util.visitor.Visitor
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.thread.ThreadObjectUtil

mutable struct StupidTimer <: JObject
    logUtil::Any
    commonStrings::Any
    nullUtil::Any
    threadObjectUtil::Any
    StupidTimer() = new(nothing, nothing, nothing, nothing)
end


function initFieldsStupidTimer(this::StupidTimer)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.nullUtil = AllBinary.getInstance(NullUtil)
    this.threadObjectUtil = AllBinary.getInstance(ThreadObjectUtil)
    nothing
end

function initStupidTimer(this::StupidTimer)
    initFieldsStupidTimer(this)
end

function newStupidTimer()
    this = StupidTimer()
    initStupidTimer(this)
    this
end


function visitBool(this::StupidTimer, visitorInterface::jOverloadType(:Visitor))
        local result = (AllBinary.visit(visitorInterface, this.nullUtil.NULL_OBJECT))
        local result2::Bool = AllBinary.booleanValue(result)
        return result2
end


function visit(this::StupidTimer, visitorInterface::jOverloadType(:Visitor), timeDelayHelper::jOverloadType(:TimeDelayHelper))
        local tookTooLong::Bool = false
        local WAITING_FOR = "Waiting for: "
        AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), WAITING_FOR), AllBinary.toString(AllBinary.getInstance(StringUtil), visitorInterface))), this, this.commonStrings.VISIT)
        local index::Int32 = (0 % Int32)
        while AllBinary.visitBool(this, visitorInterface)
            if index % (10 % Int32) == (0 % Int32)
                AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), WAITING_FOR), index)), this, this.commonStrings.VISIT)
            end
            index += Int32(1)
            let jMonitorLock = jMonitor(this).lock
        Base.lock(jMonitorLock)
        try
                AllBinary.waitObjectFor(this.threadObjectUtil, this, (1800 % Int32))
            finally
            Base.unlock(jMonitorLock)
        end
    end
            if AllBinary.isTimeTNT(timeDelayHelper)
                tookTooLong = true
                break
            end
        end
        if tookTooLong
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.commonStrings.VISIT, jNewException("Exception", AllBinary.toString(AllBinary.append(AllBinary.append(AllBinary.newStringMaker(), "Took Too Long: "), AllBinary.toString(AllBinary.getInstance(StringUtil), visitorInterface)))))
        else
            AllBinary.put(PreLogUtil, AllBinary.toString(timeDelayHelper), this, this.commonStrings.VISIT)
        end
        nothing
end


function stopWaiting(this::StupidTimer)
        let jMonitorLock = jMonitor(this).lock
        Base.lock(jMonitorLock)
        try
            AllBinary.notifyObject(this.threadObjectUtil, this)
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end

