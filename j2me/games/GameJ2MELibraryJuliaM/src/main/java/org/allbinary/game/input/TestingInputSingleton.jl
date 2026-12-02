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
# java-import javax.microedition.lcdui.Canvas
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.input.event.GameKeyEvent
# java-import org.allbinary.game.layer.AllBinaryGameLayer
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.graphics.paint.NullPaintable
# java-import org.allbinary.graphics.paint.PaintableInterface
# java-import org.allbinary.layer.AllBinaryLayerManager
# java-import org.allbinary.logic.string.StringUtil
# java-import org.allbinary.util.BasicArrayList
# java-import org.allbinary.view.ViewPosition
# java-interfaces TestingInputSingleton GameInputInterface

# extends AllBinaryGameLayer: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct TestingInputSingleton <: JObject
    inputProcessorArray::Any
    testInputPaintable::Any
    TestingInputSingleton() = new(nothing, nothing)
end

const TestingInputSingleton_instanceValue = Ref{Any}(nothing)
const TestingInputSingleton_instanceSet = Ref(false)
function staticGet_instance(::Type{TestingInputSingleton})
    if !TestingInputSingleton_instanceSet[]
        TestingInputSingleton_instanceSet[] = true
        TestingInputSingleton_instanceValue[] = AllBinary.newTestingInputSingleton()
    end
    TestingInputSingleton_instanceValue[]
end
function staticSet_instance(::Type{TestingInputSingleton}, value)
    TestingInputSingleton_instanceSet[] = true
    TestingInputSingleton_instanceValue[] = value
end

function initFieldsTestingInputSingleton(this::TestingInputSingleton)
    this.inputProcessorArray = jNewArray(Any, AllBinary.getInstance(InputFactory).MAX, nothing)
    this.testInputPaintable = AllBinary.getInstance(NullPaintable)
    nothing
end


function getInstance(::Type{TestingInputSingleton})
        return staticGet_instance(TestingInputSingleton)
end


function initTestingInputSingleton(this::TestingInputSingleton)
        jInitBase(:AllBinaryGameLayer, this, AllBinary.getInstance(StringUtil).EMPTY_STRING, staticGet_SINGLETON(RectangleFactory), AllBinary.getInstanceD(ViewPosition))
        initFieldsTestingInputSingleton(this)
        AllBinary.init(GameInputProcessorUtil, this.inputProcessorArray)
        nothing
end

function newTestingInputSingleton()
    initializeJavaClass(TestingInputSingleton)
    this = TestingInputSingleton()
    initTestingInputSingleton(this)
    this
end


function initInputProcessors(this::TestingInputSingleton)
        nothing
        nothing
end


function initInputProcessorsForTestInput(this::TestingInputSingleton, aTestInputInterface::jOverloadType(:TestInputInterface))
        local testInputInterface = aTestInputInterface
        this.testInputPaintable = testInputInterface
        this.inputProcessorArray[staticGet_UP(Canvas) + 1] = (let jObject = JAnonymous_org_allbinary_game_input_TestingInputSingleton_1()
    jObject.jmethod1 = function (jAnonThis, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
                AllBinary.up(testInputInterface)
        nothing
    end
    jAnonymousInit(jObject, :GameInputProcessor)
    jObject
end)
        this.inputProcessorArray[staticGet_DOWN(Canvas) + 1] = (let jObject = JAnonymous_org_allbinary_game_input_TestingInputSingleton_2()
    jObject.jmethod1 = function (jAnonThis, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
                AllBinary.down(testInputInterface)
        nothing
    end
    jAnonymousInit(jObject, :GameInputProcessor)
    jObject
end)
        this.inputProcessorArray[staticGet_LEFT(Canvas) + 1] = (let jObject = JAnonymous_org_allbinary_game_input_TestingInputSingleton_3()
    jObject.jmethod1 = function (jAnonThis, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
                AllBinary.left(testInputInterface)
        nothing
    end
    jAnonymousInit(jObject, :GameInputProcessor)
    jObject
end)
        this.inputProcessorArray[staticGet_RIGHT(Canvas) + 1] = (let jObject = JAnonymous_org_allbinary_game_input_TestingInputSingleton_4()
    jObject.jmethod1 = function (jAnonThis, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
                AllBinary.right(testInputInterface)
        nothing
    end
    jAnonymousInit(jObject, :GameInputProcessor)
    jObject
end)
        this.inputProcessorArray[staticGet_KEY_NUM7(Canvas) + 1] = (let jObject = JAnonymous_org_allbinary_game_input_TestingInputSingleton_5()
    jObject.jmethod1 = function (jAnonThis, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
                AllBinary.strafeLeft(testInputInterface)
        nothing
    end
    jAnonymousInit(jObject, :GameInputProcessor)
    jObject
end)
        this.inputProcessorArray[staticGet_KEY_NUM9(Canvas) + 1] = (let jObject = JAnonymous_org_allbinary_game_input_TestingInputSingleton_6()
    jObject.jmethod1 = function (jAnonThis, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
                AllBinary.strafeRight(testInputInterface)
        nothing
    end
    jAnonymousInit(jObject, :GameInputProcessor)
    jObject
end)
        AllBinary.init(GameInputProcessorUtil, this.inputProcessorArray)
        nothing
end


function processInputList(this::TestingInputSingleton, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), list::jOverloadType(:BasicArrayList))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        local key::Int32 = (0 % Int32)
        local gameKeyEvent = nothing
        local size::Int32 = AllBinary.size(list)
        let
            local index::Int32 = (0 % Int32)
            while index < size
            try
            gameKeyEvent = ((list.objectArray[index + 1]))
            key = AllBinary.getKey(gameKeyEvent)
            AllBinary.processEvent(this.inputProcessorArray[key + 1], allbinaryLayerManager, staticGet_NONE(GameKeyEvent))
            finally
                index += Int32(1)
            end
            end
        end
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function processInput(this::TestingInputSingleton, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager))
    let jLock = jMonitor(this).lock
        Base.lock(jLock)
        try
        AllBinary.processInputList(this, allbinaryLayerManager, AllBinary.getGameKeyEventList(this))
        AllBinary.clear(AllBinary.getGameKeyEventList(this))
        nothing
        finally
            Base.unlock(jLock)
        end
    end
end


function paint(this::TestingInputSingleton, graphics::jOverloadType(:Graphics))
        AllBinary.paint(this.testInputPaintable, graphics)
        nothing
end


function implmentsGameInputInterface(this::TestingInputSingleton)
        return true
end

# extends GameInputProcessor: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_input_TestingInputSingleton_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_input_TestingInputSingleton_1() = new()
end
function processEvent(this::JAnonymous_org_allbinary_game_input_TestingInputSingleton_1, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
    this.jmethod1(this, allbinaryLayerManager, gameKeyEvent)
end

# extends GameInputProcessor: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_input_TestingInputSingleton_2 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_input_TestingInputSingleton_2() = new()
end
function processEvent(this::JAnonymous_org_allbinary_game_input_TestingInputSingleton_2, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
    this.jmethod1(this, allbinaryLayerManager, gameKeyEvent)
end

# extends GameInputProcessor: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_input_TestingInputSingleton_3 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_input_TestingInputSingleton_3() = new()
end
function processEvent(this::JAnonymous_org_allbinary_game_input_TestingInputSingleton_3, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
    this.jmethod1(this, allbinaryLayerManager, gameKeyEvent)
end

# extends GameInputProcessor: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_input_TestingInputSingleton_4 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_input_TestingInputSingleton_4() = new()
end
function processEvent(this::JAnonymous_org_allbinary_game_input_TestingInputSingleton_4, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
    this.jmethod1(this, allbinaryLayerManager, gameKeyEvent)
end

# extends GameInputProcessor: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_input_TestingInputSingleton_5 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_input_TestingInputSingleton_5() = new()
end
function processEvent(this::JAnonymous_org_allbinary_game_input_TestingInputSingleton_5, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
    this.jmethod1(this, allbinaryLayerManager, gameKeyEvent)
end

# extends GameInputProcessor: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_input_TestingInputSingleton_6 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_input_TestingInputSingleton_6() = new()
end
function processEvent(this::JAnonymous_org_allbinary_game_input_TestingInputSingleton_6, allbinaryLayerManager::jOverloadType(:AllBinaryLayerManager), gameKeyEvent::jOverloadType(:GameKeyEvent))
    this.jmethod1(this, allbinaryLayerManager, gameKeyEvent)
end

