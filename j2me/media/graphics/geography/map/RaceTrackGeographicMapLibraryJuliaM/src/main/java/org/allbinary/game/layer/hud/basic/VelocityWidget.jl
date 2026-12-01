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
# package org.allbinary.game.layer.hud.basic

# extends BasicHud: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct VelocityWidget <: JObject
    KILOMETERS_PER_HOUR_STR::Any
    totalChars::Int32
    velocity::Int32
    maxVelocity::Int32
    string::Any
    totalDigits::Int32
    powerOfTenVelocity::Int32
    primitiveLongUtil::Any
    offset::Int32
    offset2::Int32
    VelocityWidget() = new()
end


function initFieldsVelocityWidget(this::VelocityWidget)
    this.KILOMETERS_PER_HOUR_STR = nothing
    this.totalChars = Int32(0)
    this.velocity = Int32(0)
    this.maxVelocity = Int32(0)
    this.string = nothing
    this.totalDigits = Int32(0)
    this.powerOfTenVelocity = Int32(0)
    this.primitiveLongUtil = nothing
    this.offset = Int32(0)
    this.offset2 = Int32(0)
    this.KILOMETERS_PER_HOUR_STR = UInt16[UInt16(' '), UInt16('k'), UInt16('m'), UInt16('/'), UInt16('h')]
    this.totalChars = jArrayLength(this.KILOMETERS_PER_HOUR_STR)
    
    
    this.string = AllBinary.getInstance(PrimitiveLongSingleton).ZERO
    this.totalDigits = Int32(1)
    
    
    this.offset = Int32(0)
    this.offset2 = Int32(0)
    nothing
end


function initVelocityWidget(this::VelocityWidget, powerOfTenVelocity, location, direction, basicColor)
        initBasicHud(this, location, direction, Int32(2), basicColor)
        initFieldsVelocityWidget(this)
        this.powerOfTenVelocity = powerOfTenVelocity
        this.maxVelocity = powerOfTenVelocity
        this.velocity = Int32(0)
        this.primitiveLongUtil = AllBinary.createPowerOfTen(PrimitiveLongUtil, powerOfTenVelocity)
        this.updateMaxHeight = Int32(14)
        nothing
end

function newVelocityWidget(powerOfTenVelocity, location, direction, basicColor)
    this = VelocityWidget()
    initVelocityWidget(this, powerOfTenVelocity, location, direction, basicColor)
    this
end


function updateMeasurement(this::VelocityWidget, graphics)
        local font = AllBinary.getFont(graphics)
        this.updateMaxWidth = AllBinary.getSize(font) * (Int32(5) + AllBinary.getTotalDigits(AllBinary.getInstance(MathUtil), this.powerOfTenVelocity) + Int32(1))
        AllBinary.updateMeasurement(this, graphics)
        this.offset = AllBinary.defaultStringWidth(MyFontProcessor, font, AllBinary.getMaxDigits(this.primitiveLongUtil)) + AllBinary.defaultStringWidth(MyFontProcessor, font, Int32(2))
        this.offset2 = this.offset - AllBinary.defaultStringWidth(MyFontProcessor, font, this.totalDigits) - AllBinary.defaultStringWidth(MyFontProcessor, font, Int32(2))
        nothing
end


function get(this::VelocityWidget)
        return this.velocity
end


function add(this::VelocityWidget, value)
        AllBinary.set(this, this.velocity + value)
        nothing
end


function set(this::VelocityWidget, value)
        local lastVelocity::Int32 = this.velocity
        this.velocity = value
        if this.velocity > this.maxVelocity
            this.velocity = Int32(0)
        end
        if lastVelocity != this.velocity
            this.string = AllBinary.getCharArray(this.primitiveLongUtil, this.velocity * Int32(18))
            if AllBinary.isAnyThreed(AllBinary.getInstance(OpenGLFeatureUtil))
                this.totalDigits = AllBinary.getCurrentTotalDigits(this.primitiveLongUtil) + Int32(1)
            else
                this.totalDigits = AllBinary.getCurrentTotalDigits(this.primitiveLongUtil)
            end
            this.myFontProcessor = this.updateMyFontProcessor
        end
        nothing
end


function reduce(this::VelocityWidget, value)
        AllBinary.set(this, this.velocity - value)
        nothing
end


function paint(this::VelocityWidget, graphics)
        AllBinary.paintDXY(this, graphics, this.string, Int32(0), this.totalDigits, this.KILOMETERS_PER_HOUR_STR, Int32(0), this.totalChars, this.offset2, this.offset)
        nothing
end

