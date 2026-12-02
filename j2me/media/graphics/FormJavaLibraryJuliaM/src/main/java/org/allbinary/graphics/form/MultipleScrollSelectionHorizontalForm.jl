# Generated Code Do Not Modify
# package org.allbinary.graphics.form
# java-import javax.microedition.lcdui.Font
# java-import javax.microedition.lcdui.Graphics
# java-import org.allbinary.J2MEUtil
# java-import org.allbinary.graphics.Rectangle
# java-import org.allbinary.graphics.color.BasicColor
# java-import org.allbinary.graphics.color.BasicColorFactory
# java-import org.allbinary.graphics.font.MyFontProcessor
# java-import org.allbinary.graphics.font.UpdateMyFontInterface
# java-import org.allbinary.graphics.font.UpdateMyFontProcessor
# java-import org.allbinary.graphics.form.item.ABCustomItem
# java-import org.allbinary.graphics.paint.NullPaintable
# java-import org.allbinary.graphics.paint.Paintable
# java-import org.allbinary.logic.communication.log.PreLogUtil
# java-import org.allbinary.logic.string.StringMaker
# java-interfaces MultipleScrollSelectionHorizontalForm UpdateMyFontInterface

# extends ScrollSelectionForm: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct MultipleScrollSelectionHorizontalForm <: JObject
    rectPaintable::Any
    multipleScrollSelectionHorizontalFormTypeItemIndexPaintable::Any
    backgroundColor::Int32
    myFontProcessor::Any
    logged::Bool
    fontHeight::Int32
    MultipleScrollSelectionHorizontalForm() = new(nothing, nothing, Int32(0), nothing, false, Int32(0))
end


function initFieldsMultipleScrollSelectionHorizontalForm(this::MultipleScrollSelectionHorizontalForm)
    this.rectPaintable = AllBinary.getInstance(NullPaintable)
    this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = AllBinary.getInstance(ItemIndexPaintable)
    this.backgroundColor = AllBinary.intValue(AllBinary.getInstance(BasicColorFactory).TRANSPARENT_GREY)
    this.myFontProcessor = AllBinary.newUpdateMyFontProcessor(this)
    this.logged = false
    this.fontHeight = (0 % Int32)
    nothing
end


function createForm(::Type{MultipleScrollSelectionHorizontalForm}, title, items, rectangle::jOverloadType(:Rectangle), formType::jOverloadType(:FormType), border, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        local scrollSelectionForm = AllBinary.newMultipleScrollSelectionHorizontalForm(title, items, AllBinary.getInstance(ItemPaintableFactory), border, backgroundBasicColor, foregroundBasicColor)
        AllBinary.init(scrollSelectionForm, rectangle, formType)
        return scrollSelectionForm
end


function initMultipleScrollSelectionHorizontalForm(this::MultipleScrollSelectionHorizontalForm, title, items, formPaintableFactory::jOverloadType(:ItemPaintableFactory), border, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
        jInitBase(:ScrollSelectionForm, this, title, items, formPaintableFactory, border, (3 % Int32), backgroundBasicColor, foregroundBasicColor)
        initFieldsMultipleScrollSelectionHorizontalForm(this)
        if AllBinary.isJ2ME(J2MEUtil) || AllBinary.isHTML(J2MEUtil)
            nothing
        else
            this.rectPaintable = AllBinary.newMultipleScrollSelectionFormRectPaintable(this)
        end
        nothing
end

function newMultipleScrollSelectionHorizontalForm(title, items, formPaintableFactory::jOverloadType(:ItemPaintableFactory), border, backgroundBasicColor::jOverloadType(:BasicColor), foregroundBasicColor::jOverloadType(:BasicColor))
    initializeJavaClass(MultipleScrollSelectionHorizontalForm)
    this = MultipleScrollSelectionHorizontalForm()
    initMultipleScrollSelectionHorizontalForm(this, title, items, formPaintableFactory, border, backgroundBasicColor, foregroundBasicColor)
    this
end


function fillRect(this::MultipleScrollSelectionHorizontalForm, graphics::jOverloadType(:Graphics))
        AllBinary.setColor(graphics, this.backgroundColor)
        AllBinary.fillRect(graphics, this.x, this.y, AllBinary.getWidth(this.rectangle), AllBinary.getHeight(this.rectangle))
        nothing
end


function init(this::MultipleScrollSelectionHorizontalForm, rectangle::jOverloadType(:Rectangle), formType::jOverloadType(:FormType))
        jSuperInvoke(AllBinary.init, ScrollSelectionForm, this, rectangle, formType)
        local formTypeFactory = AllBinary.getInstance(FormTypeFactory)
        if formType === formTypeFactory.HORIZONTAL_FORM
            this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = AllBinary.newMultipleScrollSelectionFormHorizontalPaintable(this)
        elseif formType === formTypeFactory.VERTICAL_CENTER_FORM
            this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable = AllBinary.newMultipleScrollSelectionFormVerticalPaintable(this)
        elseif formType === formTypeFactory.NULL_FORM_TYPE
            nothing
        else
            throw(jNewException("Exception", formTypeFactory.UNK))
        end
        nothing
end


function updateMeasurement(this::MultipleScrollSelectionHorizontalForm, graphics::jOverloadType(:Graphics))
        local font = AllBinary.getFont(graphics)
        this.fontHeight = AllBinary.getHeight(font)
        this.myFontProcessor = AllBinary.getInstance(MyFontProcessor)
        nothing
end


function paintHorizontal(this::MultipleScrollSelectionHorizontalForm, graphics::jOverloadType(:Graphics), index, item::jOverloadType(:ABCustomItem), dx, dy)
        local dx2::Int32 = jAdd(AllBinary.paintItem(this, graphics, index, item, dx, dy), this.border)
        AllBinary.paint(this.paintable, graphics, index, dx, dy)
        dx = dx2
        return dx
end


function paintVertical(this::MultipleScrollSelectionHorizontalForm, graphics::jOverloadType(:Graphics), index, item::jOverloadType(:ABCustomItem), dx, dy)
        AllBinary.paintItem(this, graphics, index, item, dx, dy)
        AllBinary.paint(this.paintable, graphics, index, dx, dy)
        return dx
end


function getStartIndex(this::MultipleScrollSelectionHorizontalForm)
        return AllBinary.getSelectedIndex(this)
end


function paint(this::MultipleScrollSelectionHorizontalForm, graphics::jOverloadType(:Graphics))
        try
            AllBinary.process(this.myFontProcessor, graphics)
            local start::Int32 = AllBinary.getStartIndex(this)
            local size::Int32 = AllBinary.size(this)
            local dx::Int32 = this.x
            local dy::Int32 = this.y
            AllBinary.paint(this.rectPaintable, graphics)
            AllBinary.drawString(graphics, AllBinary.getTitle(this), this.x, this.y - this.fontHeight, (0 % Int32))
            local item = nothing
            let
                local index::Int32 = start
                while index < size
                try
                item = AllBinary.get(this, index)
                if dx >= AllBinary.getMaxX(this.rectangle)
                    if this.logged
                        nothing
                    else
                        this.logged = true
                        AllBinary.put(PreLogUtil, AllBinary.toString(AllBinary.appendint(AllBinary.append(AllBinary.newStringMaker(), "painting beyond maxx: "), jNarrow(Int32, AllBinary.getMaxX(this.rectangle)))), this, this.canvasStrings.PAINT)
                    end
                end
                dx = AllBinary.paint(this.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable, graphics, index, item, dx, dy)
                finally
                    index += Int32(1)
                end
                end
            end
        catch e
            AllBinary.put(PreLogUtil, this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT)
        end
        nothing
end

