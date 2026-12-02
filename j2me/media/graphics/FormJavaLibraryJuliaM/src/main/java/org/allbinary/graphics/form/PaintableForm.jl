# Generated Code Do Not Modify
# package org.allbinary.graphics.form
# java-import org.allbinary.graphics.GPoint
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.RectangleFactory
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.displayable.CanvasStrings
# java-import org.allbinary.graphics.form.item.ABCustomItem
# java-import org.allbinary.logic.NullUtil
# java-import org.allbinary.logic.string.StringUtil

# extends ABCustomForm: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct PaintableForm <: JObject
    canvasStrings::Any
    rectangle::Any
    x::Int32
    y::Int32
    formType::Any
    PaintableForm() = new(nothing, nothing, Int32(0), Int32(0), nothing)
end

const PaintableForm_NULL_PAINTABLE_FORMValue = Ref{Any}(nothing)
const PaintableForm_NULL_PAINTABLE_FORMSet = Ref(false)
function staticGet_NULL_PAINTABLE_FORM(::Type{PaintableForm})
    if !PaintableForm_NULL_PAINTABLE_FORMSet[]
        PaintableForm_NULL_PAINTABLE_FORMSet[] = true
        PaintableForm_NULL_PAINTABLE_FORMValue[] = AllBinary.getInstance(NullUtil).NULL_OBJECT
    end
    PaintableForm_NULL_PAINTABLE_FORMValue[]
end
function staticSet_NULL_PAINTABLE_FORM(::Type{PaintableForm}, value)
    PaintableForm_NULL_PAINTABLE_FORMSet[] = true
    PaintableForm_NULL_PAINTABLE_FORMValue[] = value
end

function initFieldsPaintableForm(this::PaintableForm)
    this.canvasStrings = AllBinary.getInstance(CanvasStrings)
    this.rectangle = staticGet_SINGLETON(RectangleFactory)
    
    
    this.formType = AllBinary.getInstance(FormTypeFactory).NULL_FORM_TYPE
    nothing
end


function getNullPaintableForm(::Type{PaintableForm})
        if staticGet_NULL_PAINTABLE_FORM(PaintableForm) === AllBinary.getInstance(NullUtil).NULL_OBJECT
            staticSet_NULL_PAINTABLE_FORM(PaintableForm, AllBinary.newPaintableForm(AllBinary.getInstance(StringUtil).EMPTY_STRING, jNewArray(Any, (0 % Int32), nothing), AllBinary.getInstance(BasicColorFactory).BLACK, AllBinary.getInstance(BasicColorFactory).WHITE))
        end
        return (staticGet_NULL_PAINTABLE_FORM(PaintableForm))
end


function initPaintableForm(this::PaintableForm, title, items, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:ABCustomForm, this, title, items, backgroundBasicColor, foregroundBasicColor)
        initFieldsPaintableForm(this)
        AllBinary.setSelectedIndex(this, (0 % Int32))
        nothing
end

function newPaintableForm(title, items, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(PaintableForm)
    this = PaintableForm()
    initPaintableForm(this, title, items, backgroundBasicColor, foregroundBasicColor)
    this
end


function init(this::PaintableForm, rectangle::jOverloadType(:Rectangle), formType::jOverloadType(:FormType))
        this.rectangle = rectangle
        local point = AllBinary.getPoint(this.rectangle)
        this.x = AllBinary.getX(point)
        this.y = AllBinary.getY(point)
        this.formType = formType
        nothing
end


function getWidth(this::PaintableForm)
        return AllBinary.getWidth(this.rectangle)
end

