# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

mutable struct OpenGLUtil <: JObject
    logUtil::Any
    commonStrings::Any
    renderStrings::Any
    canvasStrings::Any
    displayInfoSingleton::Any
    preResourceImageUtil::Any
    lockObject::Any
    anyType::Any
    list::Any
    runnableList::Any
    created::Bool
    surfaceCreatedAndInitialized::Bool
    OpenGLUtil() = new()
end

const OpenGLUtil_instanceValue = Ref{Any}(nothing)
const OpenGLUtil_instanceSet = Ref(false)
function staticGet_instance(::Type{OpenGLUtil})
    if !OpenGLUtil_instanceSet[]
        OpenGLUtil_instanceSet[] = true
        OpenGLUtil_instanceValue[] = newOpenGLUtil()
    end
    OpenGLUtil_instanceValue[]
end
function staticSet_instance(::Type{OpenGLUtil}, value)
    OpenGLUtil_instanceSet[] = true
    OpenGLUtil_instanceValue[] = value
end

function initFieldsOpenGLUtil(this::OpenGLUtil)
    this.logUtil = nothing
    this.commonStrings = nothing
    this.renderStrings = nothing
    this.canvasStrings = nothing
    this.displayInfoSingleton = nothing
    this.preResourceImageUtil = nothing
    this.lockObject = nothing
    this.anyType = nothing
    this.list = nothing
    this.runnableList = nothing
    this.created = false
    this.surfaceCreatedAndInitialized = false
    this.logUtil = AllBinary.getInstance(LogUtil)
    this.commonStrings = AllBinary.getInstance(CommonStrings)
    this.renderStrings = AllBinary.getInstance(RendererStrings)
    this.canvasStrings = AllBinary.getInstance(CanvasStrings)
    this.displayInfoSingleton = AllBinary.getInstance(DisplayInfoSingleton)
    this.preResourceImageUtil = AllBinary.getInstance(PreResourceImageUtil)
    this.lockObject = newSynchObject()
    this.anyType = newSynchObject()
    this.list = newBasicArrayListD()
    this.runnableList = newBasicArrayListD()
    this.created = false
    this.surfaceCreatedAndInitialized = false
    nothing
end

function initOpenGLUtil(this::OpenGLUtil)
    initFieldsOpenGLUtil(this)
end

function newOpenGLUtil()
    this = OpenGLUtil()
    initOpenGLUtil(this)
    this
end


function getInstance(::Type{OpenGLUtil})
        return staticGet_instance(OpenGLUtil)
end


function onSurfaceCreated(this::OpenGLUtil, gl)
        try
            if !this.created
                this.created = true
                AllBinary.put(PreLogUtil, jstr(AllBinary.getInstance(CommonLabels).START_LABEL) * jstr(AllBinary.toString(AllBinary.getInstance(OpenGLCapabilities))), this, this.renderStrings.ON_SURFACE_CREATED)
            end
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e)
        end
        nothing
end


function onSurfaceCreated(this::OpenGLUtil, gl, loadTextures)
        try
            AllBinary.load(loadTextures, gl)
            AllBinary.logError(AllBinary.getInstance(OpenGLLogUtil), gl)
        catch e
            AllBinary.put(this.logUtil, this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e)
        end
        nothing
end


function onSurfaceChanged(this::OpenGLUtil, gl, graphics)
        if !this.surfaceCreatedAndInitialized
            AllBinary.init(graphics)
            this.surfaceCreatedAndInitialized = true
        end
        AllBinary.update(graphics)
        local progressCanvas = AllBinary.getInstance(ProgressCanvasFactory)
        AllBinary.update(progressCanvas, graphics)
        AllBinary.update(((AllBinary.getInstance(OpenGLImageCacheFactory))), gl)
        AllBinary.processRunnables(this)
        AllBinary.set(this, gl)
        nothing
end


function addImage(this::OpenGLUtil, image)
        local encapsulateImage = AllBinary.encapsulate(this.preResourceImageUtil, image)
        if encapsulateImage !== image
            begin
                AllBinary.add(this.list, encapsulateImage)
            end
            return encapsulateImage
        end
        return image
end


function clear(this::OpenGLUtil)
        begin
            AllBinary.clear(this.list)
        end
        nothing
end


function addRunnable(this::OpenGLUtil, runnable)
        begin
            if !AllBinary.contains(this.runnableList, runnable)
                AllBinary.add(this.runnableList, runnable)
                AllBinary.add(this.displayInfoSingleton, this.canvasStrings.SCALED_IMAGES)
            end
        end
        nothing
end


function processRunnables(this::OpenGLUtil)
        begin
            local runnable = nothing
            local size::Int32 = AllBinary.size(this.runnableList)
            let
                local index::Int32 = Int32(0)
                while index < size
                try
                runnable = (AllBinary.get(this.runnableList, index))
                AllBinary.run(runnable)
                finally
                    index += Int32(1)
                end
                end
            end
            AllBinary.clear(this.runnableList)
        end
        nothing
end


function set(this::OpenGLUtil, gl)
        local size::Int32 = AllBinary.size(this.list)
        local image = nothing
        let
            local index2::Int32 = Int32(0)
            while index2 < size
            try
            image = (AllBinary.get(this.list, index2))
            AllBinary.set(image, gl)
            finally
                index2 += Int32(1)
            end
            end
        end
        nothing
end

