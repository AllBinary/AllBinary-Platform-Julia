# Generated Code Do Not Modify
# package org.allbinary.layer
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.TsUtil
# java-import org.allbinary.logic.communication.log.LogUtil
# java-import org.allbinary.string.CommonStrings
# java-import org.allbinary.thread.SynchObject
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.util.BasicArrayListD
# java-import org.allbinary.logic.ABSystemWrapper

mutable struct LayerManager <: JObject
    logUtil::Any
    commonStrings::Any
    systemWrapper::Any
    tsUtil::Any
    layerManagerLogging::Any
    list::Any
    anyType::Any
    LayerManager() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end


function initFieldsLayerManager(this::LayerManager)
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.systemWrapper = AllBinary.getInstance(ABSystemWrapper)
    this.tsUtil = AllBinary.getInstance(TsUtil)
    
    this.list = AllBinary.newBasicArrayListD()
    this.anyType = AllBinary.newSynchObject()
    nothing
end


function initLayerManager(this::LayerManager, layerManagerLogging::jOverloadType(:LayerManagerLoggingBase))
        initFieldsLayerManager(this)
        AllBinary.putF(this.logUtil, this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)
        this.layerManagerLogging = layerManagerLogging
        nothing
end

function newLayerManager(layerManagerLogging::jOverloadType(:LayerManagerLoggingBase))
    initializeJavaClass(LayerManager)
    this = LayerManager()
    initLayerManager(this, layerManagerLogging)
    this
end


function contains(this::LayerManager, layerInterface::jOverloadType(:AllBinaryLayer))
        return AllBinary.contains(this.list, layerInterface)
end


function update(this::LayerManager, layerInterface::jOverloadType(:AllBinaryLayer))
        local had::Bool = AllBinary.remove(this.list, layerInterface)
        if had
            local nextLayerInterface = nothing
            local size::Int32 = AllBinary.size(this.list)
            let
                local index::Int32 = (0 % Int32)
                while index < size
                try
                nextLayerInterface = (AllBinary.get(this.list, index))
                if AllBinary.getZP(layerInterface) > AllBinary.getZP(nextLayerInterface)
                    AllBinary.addAt(this.list, index, layerInterface)
                    return
                end
                finally
                    index += Int32(1)
                end
                end
            end
            AllBinary.add(this.list, layerInterface)
        end
        nothing
end


function insert(this::LayerManager, layerInterface::jOverloadType(:AllBinaryLayer))
        local nextLayerInterface = nothing
        local size::Int32 = AllBinary.size(this.list)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            nextLayerInterface = (AllBinary.get(this.list, index))
            if AllBinary.getZP(layerInterface) > AllBinary.getZP(nextLayerInterface)
                AllBinary.appendAt(this, layerInterface, index)
                return
            end
            finally
                index += Int32(1)
            end
            end
        end
        AllBinary.append(this, layerInterface)
        nothing
end


function append(this::LayerManager, layerInterface::jOverloadType(:AllBinaryLayer))
        AllBinary.append(this.layerManagerLogging, layerInterface)
        AllBinary.add(this.list, layerInterface)
        nothing
end


function appendAt(this::LayerManager, layerInterface::jOverloadType(:AllBinaryLayer), index)
        AllBinary.appendAt(this.layerManagerLogging, layerInterface, index)
        AllBinary.addAt(this.list, index, layerInterface)
        nothing
end


function remove(this::LayerManager, layerInterface::jOverloadType(:AllBinaryLayer))
        let jMonitorLock = jMonitor(this.anyType).lock
        Base.lock(jMonitorLock)
        try
            AllBinary.remove(this.layerManagerLogging, layerInterface)
            local result::Bool = AllBinary.remove(this.list, layerInterface)
            AllBinary.removeResult(this.layerManagerLogging, this, layerInterface, result)
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function getLayerAt(this::LayerManager, index)
        return (this.list.objectArray[index + 1])
end


function getSize(this::LayerManager)
        return AllBinary.size(this.list)
end


function cleanup(this::LayerManager)
        let jMonitorLock = jMonitor(this.anyType).lock
        Base.lock(jMonitorLock)
        try
            AllBinary.clear(this.list)
            AllBinary.clear(this.layerManagerLogging)
            AllBinary.gc(this.tsUtil)
            AllBinary.gc(this.tsUtil)
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end


function paint(this::LayerManager, g::jOverloadType(:Graphics), x, y)
        let jMonitorLock = jMonitor(this.anyType).lock
        Base.lock(jMonitorLock)
        try
            local comp = nothing
            let
                local index::Int32 = AllBinary.size(this.list)
                while (index -= Int32(1)) >= (0 % Int32)
                try
                comp = (this.list.objectArray[index + 1])
                if comp !== nothing && AllBinary.isVisible(comp)
                    AllBinary.paint(comp, g)
                end
                finally
                end
                end
            end
        finally
            Base.unlock(jMonitorLock)
        end
    end
        nothing
end

