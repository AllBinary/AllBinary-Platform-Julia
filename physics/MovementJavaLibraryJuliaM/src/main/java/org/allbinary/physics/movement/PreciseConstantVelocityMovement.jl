# Generated Code Do Not Modify
# package org.allbinary.physics.movement
# java-import org.allbinary.game.layer.AllBinaryGameLayer
# java-import org.allbinary.game.physics.velocity.BasicVelocityProperties
# java-import org.allbinary.logic.math.BasicDecimal
# java-import org.allbinary.logic.math.MathUtil
# java-import org.allbinary.logic.math.ScaleFactorFactory

# extends BasicConstantVelocityMovement: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PreciseConstantVelocityMovement <: JObject
    accumulatedX::Int32
    accumulatedY::Int32
    accumulatedZ::Int32
    factorValue::Int32
    PreciseConstantVelocityMovement() = new(Int32(0), Int32(0), Int32(0), Int32(0))
end


function initFieldsPreciseConstantVelocityMovement(this::PreciseConstantVelocityMovement)
    
    
    
    this.factorValue = AllBinary.getInstance(ScaleFactorFactory).DEFAULT_SCALE_VALUE
    nothing
end


function initPreciseConstantVelocityMovement(this::PreciseConstantVelocityMovement, basicDecimal::jOverloadType(:BasicDecimal), velocityProperties::jOverloadType(:BasicVelocityProperties))
        jInitBase(:BasicConstantVelocityMovement, this, basicDecimal, velocityProperties)
        initFieldsPreciseConstantVelocityMovement(this)
        nothing
end

function newPreciseConstantVelocityMovement(basicDecimal::jOverloadType(:BasicDecimal), velocityProperties::jOverloadType(:BasicVelocityProperties))
    initializeJavaClass(PreciseConstantVelocityMovement)
    this = PreciseConstantVelocityMovement()
    initPreciseConstantVelocityMovement(this, basicDecimal, velocityProperties)
    this
end


function init(this::PreciseConstantVelocityMovement, speedBasicDecimal::jOverloadType(:BasicDecimal), angle, otherAngle)
        nothing
        nothing
end


function process(this::PreciseConstantVelocityMovement, layer::jOverloadType(:AllBinaryGameLayer))
        local mathUtil = AllBinary.getInstance(MathUtil)
        local velocityProperties = AllBinary.getVelocityProperties(this)
        this.accumulatedX = jNarrow(Int32, (jAdd(this.accumulatedX, AllBinary.getUnscaled(AllBinary.getVelocityXBasicDecimalP(velocityProperties)))))
        this.accumulatedY = jNarrow(Int32, (jAdd(this.accumulatedY, AllBinary.getUnscaled(AllBinary.getVelocityYBasicDecimalP(velocityProperties)))))
        this.accumulatedZ = jNarrow(Int32, (jAdd(this.accumulatedZ, AllBinary.getUnscaled(AllBinary.getVelocityZBasicDecimalP(velocityProperties)))))
        AllBinary.moveDXYZ(layer, jDivide(this.accumulatedX, this.factorValue), jDivide(this.accumulatedY, this.factorValue), jDivide(this.accumulatedZ, this.factorValue))
        if AllBinary.abs(mathUtil, this.accumulatedX) > this.factorValue
            this.accumulatedX = (0 % Int32)
        end
        if AllBinary.abs(mathUtil, this.accumulatedY) > this.factorValue
            this.accumulatedY = (0 % Int32)
        end
        if AllBinary.abs(mathUtil, this.accumulatedZ) > this.factorValue
            this.accumulatedZ = (0 % Int32)
        end
        nothing
end

