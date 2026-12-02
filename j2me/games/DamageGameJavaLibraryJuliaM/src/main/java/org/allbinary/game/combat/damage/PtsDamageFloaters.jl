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
# package org.allbinary.game.combat.damage
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.game.rand.MyRandomFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorArrayIndexer
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.color.BasicColorSetUtil
# java-import org.allbinary.layer.AllBinaryLayer
# java-import org.allbinary.logic.java.character.CharArrayFactory
# java-import org.allbinary.logic.math.PrimitiveLongUtil
# java-import org.allbinary.util.CircularIndexUtil
# java-import org.allbinary.view.ViewPosition
# java-import org.allbinary.view.ViewPositionBase

# extends DamageFloaters: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PtsDamageFloaters <: JObject
    basicSetColorUtil::Any
    layerInterface::Any
    lastDamage::Any
    lastDamageString::Any
    lastDamageStringSizeArray::Any
    circularIndexUtil::Any
    primitiveLongUtil::Any
    myRandomFactory::Any
    PtsDamageFloaters() = new(nothing, nothing, nothing, nothing, nothing, nothing, nothing, nothing)
end

const PtsDamageFloaters_basicColorArrayIndexerValue = Ref{Any}(nothing)
const PtsDamageFloaters_basicColorArrayIndexerSet = Ref(false)
function staticGet_basicColorArrayIndexer(::Type{PtsDamageFloaters})
    if !PtsDamageFloaters_basicColorArrayIndexerSet[]
        PtsDamageFloaters_basicColorArrayIndexerSet[] = true
        PtsDamageFloaters_basicColorArrayIndexerValue[] = AllBinary.newBasicColorArrayIndexer(Any[AllBinary.getInstance(BasicColorFactory).WHITE, AllBinary.getInstance(BasicColorFactory).RED, AllBinary.getInstance(BasicColorFactory).YELLOW, AllBinary.getInstance(BasicColorFactory).BLUE])
    end
    PtsDamageFloaters_basicColorArrayIndexerValue[]
end
function staticSet_basicColorArrayIndexer(::Type{PtsDamageFloaters}, value)
    PtsDamageFloaters_basicColorArrayIndexerSet[] = true
    PtsDamageFloaters_basicColorArrayIndexerValue[] = value
end

function initFieldsPtsDamageFloaters(this::PtsDamageFloaters)
    this.basicSetColorUtil = AllBinary.getInstance(BasicColorSetUtil)
    
    this.lastDamage = jNewArray(Int32, (5 % Int32), Int32(0))
    this.lastDamageString = jNewArrayOf(Vector{UInt16}, (5 % Int32), () -> jNewArray(UInt16, (0 % Int32), UInt16(0)))
    this.lastDamageStringSizeArray = jNewArray(Int32, (5 % Int32), Int32(0))
    this.circularIndexUtil = AllBinary.createInstance(CircularIndexUtil, (5 % Int32))
    
    this.myRandomFactory = AllBinary.getInstance(MyRandomFactory)
    nothing
end


function initPtsDamageFloaters(this::PtsDamageFloaters, layerInterface::jOverloadType(:AllBinaryLayer))
        jInitBase(:DamageFloaters, this)
        initFieldsPtsDamageFloaters(this)
        this.primitiveLongUtil = AllBinary.createPowerOfTen(PrimitiveLongUtil, (100000 % Int32))
        this.layerInterface = layerInterface
        local CHAR_ARRAY = AllBinary.getZeroCharArray(AllBinary.getInstance(CharArrayFactory))
        let
            local index::Int32 = jArrayLength(this.lastDamageString) - (1 % Int32)
            while index >= (0 % Int32)
            try
            this.lastDamageString[index + 1] = CHAR_ARRAY
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end

function newPtsDamageFloaters(layerInterface::jOverloadType(:AllBinaryLayer))
    initializeJavaClass(PtsDamageFloaters)
    this = PtsDamageFloaters()
    initPtsDamageFloaters(this, layerInterface)
    this
end


function add(this::PtsDamageFloaters, damage)
        local index::Int32 = AllBinary.getIndex(this.circularIndexUtil)
        this.lastDamage[index + 1] = damage
        this.lastDamageString[index + 1] = AllBinary.getCharArray(this.primitiveLongUtil, this.lastDamage[index + 1])
        this.lastDamageStringSizeArray[index + 1] = AllBinary.getCurrentTotalDigits(this.primitiveLongUtil)
        AllBinary.next(this.circularIndexUtil)
        nothing
end


function paint(this::PtsDamageFloaters, graphics::jOverloadType(:Graphics))
        local viewPosition = AllBinary.getViewPosition(this.layerInterface)
        local x::Int32 = AllBinary.getX(viewPosition)
        local y::Int32 = AllBinary.getY(viewPosition)
        let
            local index::Int32 = jArrayLength(this.lastDamage) - (1 % Int32)
            while index >= (0 % Int32)
            try
            if this.lastDamage[index + 1] != (0 % Int32)
                local delta::Int32 = (10 % Int32) * (index + (2 % Int32))
                AllBinary.setBasicColorP(this.basicSetColorUtil, graphics, AllBinary.get(staticGet_basicColorArrayIndexer(PtsDamageFloaters)))
                AllBinary.drawChars(graphics, this.lastDamageString[index + 1], (0 % Int32), this.lastDamageStringSizeArray[index + 1], x - AllBinary.getNextInt(this.myRandomFactory, delta), y - delta, (0 % Int32))
                AllBinary.next(staticGet_basicColorArrayIndexer(PtsDamageFloaters))
            end
            this.lastDamage[index + 1] = (0 % Int32)
            finally
                index -= Int32(1)
            end
            end
        end
        nothing
end

