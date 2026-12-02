# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles
# java-import java.nio.Buffer
# java-import java.nio.FloatBuffer
# java-import java.nio.IntBuffer
# java-interfaces GL11 GL10

# Java interface GL11: Julia dispatches on the class so an interface is an abstract type
abstract type GL11 <: JObject end

const GL11_GL_ACTIVE_TEXTUREValue = Ref{Any}(nothing)
const GL11_GL_ACTIVE_TEXTURESet = Ref(false)
function staticGet_GL_ACTIVE_TEXTURE(::Type{GL11})
    if !GL11_GL_ACTIVE_TEXTURESet[]
        GL11_GL_ACTIVE_TEXTURESet[] = true
        GL11_GL_ACTIVE_TEXTUREValue[] = (34016 % Int32)
    end
    GL11_GL_ACTIVE_TEXTUREValue[]
end
function staticSet_GL_ACTIVE_TEXTURE(::Type{GL11}, value)
    GL11_GL_ACTIVE_TEXTURESet[] = true
    GL11_GL_ACTIVE_TEXTUREValue[] = value
end
const GL11_GL_ADD_SIGNEDValue = Ref{Any}(nothing)
const GL11_GL_ADD_SIGNEDSet = Ref(false)
function staticGet_GL_ADD_SIGNED(::Type{GL11})
    if !GL11_GL_ADD_SIGNEDSet[]
        GL11_GL_ADD_SIGNEDSet[] = true
        GL11_GL_ADD_SIGNEDValue[] = (34164 % Int32)
    end
    GL11_GL_ADD_SIGNEDValue[]
end
function staticSet_GL_ADD_SIGNED(::Type{GL11}, value)
    GL11_GL_ADD_SIGNEDSet[] = true
    GL11_GL_ADD_SIGNEDValue[] = value
end
const GL11_GL_ALPHA_SCALEValue = Ref{Any}(nothing)
const GL11_GL_ALPHA_SCALESet = Ref(false)
function staticGet_GL_ALPHA_SCALE(::Type{GL11})
    if !GL11_GL_ALPHA_SCALESet[]
        GL11_GL_ALPHA_SCALESet[] = true
        GL11_GL_ALPHA_SCALEValue[] = (3356 % Int32)
    end
    GL11_GL_ALPHA_SCALEValue[]
end
function staticSet_GL_ALPHA_SCALE(::Type{GL11}, value)
    GL11_GL_ALPHA_SCALESet[] = true
    GL11_GL_ALPHA_SCALEValue[] = value
end
const GL11_GL_ALPHA_TEST_FUNCValue = Ref{Any}(nothing)
const GL11_GL_ALPHA_TEST_FUNCSet = Ref(false)
function staticGet_GL_ALPHA_TEST_FUNC(::Type{GL11})
    if !GL11_GL_ALPHA_TEST_FUNCSet[]
        GL11_GL_ALPHA_TEST_FUNCSet[] = true
        GL11_GL_ALPHA_TEST_FUNCValue[] = (3009 % Int32)
    end
    GL11_GL_ALPHA_TEST_FUNCValue[]
end
function staticSet_GL_ALPHA_TEST_FUNC(::Type{GL11}, value)
    GL11_GL_ALPHA_TEST_FUNCSet[] = true
    GL11_GL_ALPHA_TEST_FUNCValue[] = value
end
const GL11_GL_ALPHA_TEST_REFValue = Ref{Any}(nothing)
const GL11_GL_ALPHA_TEST_REFSet = Ref(false)
function staticGet_GL_ALPHA_TEST_REF(::Type{GL11})
    if !GL11_GL_ALPHA_TEST_REFSet[]
        GL11_GL_ALPHA_TEST_REFSet[] = true
        GL11_GL_ALPHA_TEST_REFValue[] = (3010 % Int32)
    end
    GL11_GL_ALPHA_TEST_REFValue[]
end
function staticSet_GL_ALPHA_TEST_REF(::Type{GL11}, value)
    GL11_GL_ALPHA_TEST_REFSet[] = true
    GL11_GL_ALPHA_TEST_REFValue[] = value
end
const GL11_GL_ARRAY_BUFFERValue = Ref{Any}(nothing)
const GL11_GL_ARRAY_BUFFERSet = Ref(false)
function staticGet_GL_ARRAY_BUFFER(::Type{GL11})
    if !GL11_GL_ARRAY_BUFFERSet[]
        GL11_GL_ARRAY_BUFFERSet[] = true
        GL11_GL_ARRAY_BUFFERValue[] = (34962 % Int32)
    end
    GL11_GL_ARRAY_BUFFERValue[]
end
function staticSet_GL_ARRAY_BUFFER(::Type{GL11}, value)
    GL11_GL_ARRAY_BUFFERSet[] = true
    GL11_GL_ARRAY_BUFFERValue[] = value
end
const GL11_GL_ARRAY_BUFFER_BINDINGValue = Ref{Any}(nothing)
const GL11_GL_ARRAY_BUFFER_BINDINGSet = Ref(false)
function staticGet_GL_ARRAY_BUFFER_BINDING(::Type{GL11})
    if !GL11_GL_ARRAY_BUFFER_BINDINGSet[]
        GL11_GL_ARRAY_BUFFER_BINDINGSet[] = true
        GL11_GL_ARRAY_BUFFER_BINDINGValue[] = (34964 % Int32)
    end
    GL11_GL_ARRAY_BUFFER_BINDINGValue[]
end
function staticSet_GL_ARRAY_BUFFER_BINDING(::Type{GL11}, value)
    GL11_GL_ARRAY_BUFFER_BINDINGSet[] = true
    GL11_GL_ARRAY_BUFFER_BINDINGValue[] = value
end
const GL11_GL_BLEND_DSTValue = Ref{Any}(nothing)
const GL11_GL_BLEND_DSTSet = Ref(false)
function staticGet_GL_BLEND_DST(::Type{GL11})
    if !GL11_GL_BLEND_DSTSet[]
        GL11_GL_BLEND_DSTSet[] = true
        GL11_GL_BLEND_DSTValue[] = (3040 % Int32)
    end
    GL11_GL_BLEND_DSTValue[]
end
function staticSet_GL_BLEND_DST(::Type{GL11}, value)
    GL11_GL_BLEND_DSTSet[] = true
    GL11_GL_BLEND_DSTValue[] = value
end
const GL11_GL_BLEND_SRCValue = Ref{Any}(nothing)
const GL11_GL_BLEND_SRCSet = Ref(false)
function staticGet_GL_BLEND_SRC(::Type{GL11})
    if !GL11_GL_BLEND_SRCSet[]
        GL11_GL_BLEND_SRCSet[] = true
        GL11_GL_BLEND_SRCValue[] = (3041 % Int32)
    end
    GL11_GL_BLEND_SRCValue[]
end
function staticSet_GL_BLEND_SRC(::Type{GL11}, value)
    GL11_GL_BLEND_SRCSet[] = true
    GL11_GL_BLEND_SRCValue[] = value
end
const GL11_GL_BUFFER_ACCESSValue = Ref{Any}(nothing)
const GL11_GL_BUFFER_ACCESSSet = Ref(false)
function staticGet_GL_BUFFER_ACCESS(::Type{GL11})
    if !GL11_GL_BUFFER_ACCESSSet[]
        GL11_GL_BUFFER_ACCESSSet[] = true
        GL11_GL_BUFFER_ACCESSValue[] = (35003 % Int32)
    end
    GL11_GL_BUFFER_ACCESSValue[]
end
function staticSet_GL_BUFFER_ACCESS(::Type{GL11}, value)
    GL11_GL_BUFFER_ACCESSSet[] = true
    GL11_GL_BUFFER_ACCESSValue[] = value
end
const GL11_GL_BUFFER_SIZEValue = Ref{Any}(nothing)
const GL11_GL_BUFFER_SIZESet = Ref(false)
function staticGet_GL_BUFFER_SIZE(::Type{GL11})
    if !GL11_GL_BUFFER_SIZESet[]
        GL11_GL_BUFFER_SIZESet[] = true
        GL11_GL_BUFFER_SIZEValue[] = (34660 % Int32)
    end
    GL11_GL_BUFFER_SIZEValue[]
end
function staticSet_GL_BUFFER_SIZE(::Type{GL11}, value)
    GL11_GL_BUFFER_SIZESet[] = true
    GL11_GL_BUFFER_SIZEValue[] = value
end
const GL11_GL_BUFFER_USAGEValue = Ref{Any}(nothing)
const GL11_GL_BUFFER_USAGESet = Ref(false)
function staticGet_GL_BUFFER_USAGE(::Type{GL11})
    if !GL11_GL_BUFFER_USAGESet[]
        GL11_GL_BUFFER_USAGESet[] = true
        GL11_GL_BUFFER_USAGEValue[] = (34661 % Int32)
    end
    GL11_GL_BUFFER_USAGEValue[]
end
function staticSet_GL_BUFFER_USAGE(::Type{GL11}, value)
    GL11_GL_BUFFER_USAGESet[] = true
    GL11_GL_BUFFER_USAGEValue[] = value
end
const GL11_GL_CLIENT_ACTIVE_TEXTUREValue = Ref{Any}(nothing)
const GL11_GL_CLIENT_ACTIVE_TEXTURESet = Ref(false)
function staticGet_GL_CLIENT_ACTIVE_TEXTURE(::Type{GL11})
    if !GL11_GL_CLIENT_ACTIVE_TEXTURESet[]
        GL11_GL_CLIENT_ACTIVE_TEXTURESet[] = true
        GL11_GL_CLIENT_ACTIVE_TEXTUREValue[] = (34017 % Int32)
    end
    GL11_GL_CLIENT_ACTIVE_TEXTUREValue[]
end
function staticSet_GL_CLIENT_ACTIVE_TEXTURE(::Type{GL11}, value)
    GL11_GL_CLIENT_ACTIVE_TEXTURESet[] = true
    GL11_GL_CLIENT_ACTIVE_TEXTUREValue[] = value
end
const GL11_GL_CLIP_PLANE0Value = Ref{Any}(nothing)
const GL11_GL_CLIP_PLANE0Set = Ref(false)
function staticGet_GL_CLIP_PLANE0(::Type{GL11})
    if !GL11_GL_CLIP_PLANE0Set[]
        GL11_GL_CLIP_PLANE0Set[] = true
        GL11_GL_CLIP_PLANE0Value[] = (12288 % Int32)
    end
    GL11_GL_CLIP_PLANE0Value[]
end
function staticSet_GL_CLIP_PLANE0(::Type{GL11}, value)
    GL11_GL_CLIP_PLANE0Set[] = true
    GL11_GL_CLIP_PLANE0Value[] = value
end
const GL11_GL_CLIP_PLANE1Value = Ref{Any}(nothing)
const GL11_GL_CLIP_PLANE1Set = Ref(false)
function staticGet_GL_CLIP_PLANE1(::Type{GL11})
    if !GL11_GL_CLIP_PLANE1Set[]
        GL11_GL_CLIP_PLANE1Set[] = true
        GL11_GL_CLIP_PLANE1Value[] = (12289 % Int32)
    end
    GL11_GL_CLIP_PLANE1Value[]
end
function staticSet_GL_CLIP_PLANE1(::Type{GL11}, value)
    GL11_GL_CLIP_PLANE1Set[] = true
    GL11_GL_CLIP_PLANE1Value[] = value
end
const GL11_GL_CLIP_PLANE2Value = Ref{Any}(nothing)
const GL11_GL_CLIP_PLANE2Set = Ref(false)
function staticGet_GL_CLIP_PLANE2(::Type{GL11})
    if !GL11_GL_CLIP_PLANE2Set[]
        GL11_GL_CLIP_PLANE2Set[] = true
        GL11_GL_CLIP_PLANE2Value[] = (12290 % Int32)
    end
    GL11_GL_CLIP_PLANE2Value[]
end
function staticSet_GL_CLIP_PLANE2(::Type{GL11}, value)
    GL11_GL_CLIP_PLANE2Set[] = true
    GL11_GL_CLIP_PLANE2Value[] = value
end
const GL11_GL_CLIP_PLANE3Value = Ref{Any}(nothing)
const GL11_GL_CLIP_PLANE3Set = Ref(false)
function staticGet_GL_CLIP_PLANE3(::Type{GL11})
    if !GL11_GL_CLIP_PLANE3Set[]
        GL11_GL_CLIP_PLANE3Set[] = true
        GL11_GL_CLIP_PLANE3Value[] = (12291 % Int32)
    end
    GL11_GL_CLIP_PLANE3Value[]
end
function staticSet_GL_CLIP_PLANE3(::Type{GL11}, value)
    GL11_GL_CLIP_PLANE3Set[] = true
    GL11_GL_CLIP_PLANE3Value[] = value
end
const GL11_GL_CLIP_PLANE4Value = Ref{Any}(nothing)
const GL11_GL_CLIP_PLANE4Set = Ref(false)
function staticGet_GL_CLIP_PLANE4(::Type{GL11})
    if !GL11_GL_CLIP_PLANE4Set[]
        GL11_GL_CLIP_PLANE4Set[] = true
        GL11_GL_CLIP_PLANE4Value[] = (12292 % Int32)
    end
    GL11_GL_CLIP_PLANE4Value[]
end
function staticSet_GL_CLIP_PLANE4(::Type{GL11}, value)
    GL11_GL_CLIP_PLANE4Set[] = true
    GL11_GL_CLIP_PLANE4Value[] = value
end
const GL11_GL_CLIP_PLANE5Value = Ref{Any}(nothing)
const GL11_GL_CLIP_PLANE5Set = Ref(false)
function staticGet_GL_CLIP_PLANE5(::Type{GL11})
    if !GL11_GL_CLIP_PLANE5Set[]
        GL11_GL_CLIP_PLANE5Set[] = true
        GL11_GL_CLIP_PLANE5Value[] = (12293 % Int32)
    end
    GL11_GL_CLIP_PLANE5Value[]
end
function staticSet_GL_CLIP_PLANE5(::Type{GL11}, value)
    GL11_GL_CLIP_PLANE5Set[] = true
    GL11_GL_CLIP_PLANE5Value[] = value
end
const GL11_GL_COLOR_ARRAY_BUFFER_BINDINGValue = Ref{Any}(nothing)
const GL11_GL_COLOR_ARRAY_BUFFER_BINDINGSet = Ref(false)
function staticGet_GL_COLOR_ARRAY_BUFFER_BINDING(::Type{GL11})
    if !GL11_GL_COLOR_ARRAY_BUFFER_BINDINGSet[]
        GL11_GL_COLOR_ARRAY_BUFFER_BINDINGSet[] = true
        GL11_GL_COLOR_ARRAY_BUFFER_BINDINGValue[] = (34968 % Int32)
    end
    GL11_GL_COLOR_ARRAY_BUFFER_BINDINGValue[]
end
function staticSet_GL_COLOR_ARRAY_BUFFER_BINDING(::Type{GL11}, value)
    GL11_GL_COLOR_ARRAY_BUFFER_BINDINGSet[] = true
    GL11_GL_COLOR_ARRAY_BUFFER_BINDINGValue[] = value
end
const GL11_GL_COLOR_ARRAY_POINTERValue = Ref{Any}(nothing)
const GL11_GL_COLOR_ARRAY_POINTERSet = Ref(false)
function staticGet_GL_COLOR_ARRAY_POINTER(::Type{GL11})
    if !GL11_GL_COLOR_ARRAY_POINTERSet[]
        GL11_GL_COLOR_ARRAY_POINTERSet[] = true
        GL11_GL_COLOR_ARRAY_POINTERValue[] = (32912 % Int32)
    end
    GL11_GL_COLOR_ARRAY_POINTERValue[]
end
function staticSet_GL_COLOR_ARRAY_POINTER(::Type{GL11}, value)
    GL11_GL_COLOR_ARRAY_POINTERSet[] = true
    GL11_GL_COLOR_ARRAY_POINTERValue[] = value
end
const GL11_GL_COLOR_ARRAY_SIZEValue = Ref{Any}(nothing)
const GL11_GL_COLOR_ARRAY_SIZESet = Ref(false)
function staticGet_GL_COLOR_ARRAY_SIZE(::Type{GL11})
    if !GL11_GL_COLOR_ARRAY_SIZESet[]
        GL11_GL_COLOR_ARRAY_SIZESet[] = true
        GL11_GL_COLOR_ARRAY_SIZEValue[] = (32897 % Int32)
    end
    GL11_GL_COLOR_ARRAY_SIZEValue[]
end
function staticSet_GL_COLOR_ARRAY_SIZE(::Type{GL11}, value)
    GL11_GL_COLOR_ARRAY_SIZESet[] = true
    GL11_GL_COLOR_ARRAY_SIZEValue[] = value
end
const GL11_GL_COLOR_ARRAY_STRIDEValue = Ref{Any}(nothing)
const GL11_GL_COLOR_ARRAY_STRIDESet = Ref(false)
function staticGet_GL_COLOR_ARRAY_STRIDE(::Type{GL11})
    if !GL11_GL_COLOR_ARRAY_STRIDESet[]
        GL11_GL_COLOR_ARRAY_STRIDESet[] = true
        GL11_GL_COLOR_ARRAY_STRIDEValue[] = (32899 % Int32)
    end
    GL11_GL_COLOR_ARRAY_STRIDEValue[]
end
function staticSet_GL_COLOR_ARRAY_STRIDE(::Type{GL11}, value)
    GL11_GL_COLOR_ARRAY_STRIDESet[] = true
    GL11_GL_COLOR_ARRAY_STRIDEValue[] = value
end
const GL11_GL_COLOR_ARRAY_TYPEValue = Ref{Any}(nothing)
const GL11_GL_COLOR_ARRAY_TYPESet = Ref(false)
function staticGet_GL_COLOR_ARRAY_TYPE(::Type{GL11})
    if !GL11_GL_COLOR_ARRAY_TYPESet[]
        GL11_GL_COLOR_ARRAY_TYPESet[] = true
        GL11_GL_COLOR_ARRAY_TYPEValue[] = (32898 % Int32)
    end
    GL11_GL_COLOR_ARRAY_TYPEValue[]
end
function staticSet_GL_COLOR_ARRAY_TYPE(::Type{GL11}, value)
    GL11_GL_COLOR_ARRAY_TYPESet[] = true
    GL11_GL_COLOR_ARRAY_TYPEValue[] = value
end
const GL11_GL_COLOR_CLEAR_VALUEValue = Ref{Any}(nothing)
const GL11_GL_COLOR_CLEAR_VALUESet = Ref(false)
function staticGet_GL_COLOR_CLEAR_VALUE(::Type{GL11})
    if !GL11_GL_COLOR_CLEAR_VALUESet[]
        GL11_GL_COLOR_CLEAR_VALUESet[] = true
        GL11_GL_COLOR_CLEAR_VALUEValue[] = (3106 % Int32)
    end
    GL11_GL_COLOR_CLEAR_VALUEValue[]
end
function staticSet_GL_COLOR_CLEAR_VALUE(::Type{GL11}, value)
    GL11_GL_COLOR_CLEAR_VALUESet[] = true
    GL11_GL_COLOR_CLEAR_VALUEValue[] = value
end
const GL11_GL_COLOR_WRITEMASKValue = Ref{Any}(nothing)
const GL11_GL_COLOR_WRITEMASKSet = Ref(false)
function staticGet_GL_COLOR_WRITEMASK(::Type{GL11})
    if !GL11_GL_COLOR_WRITEMASKSet[]
        GL11_GL_COLOR_WRITEMASKSet[] = true
        GL11_GL_COLOR_WRITEMASKValue[] = (3107 % Int32)
    end
    GL11_GL_COLOR_WRITEMASKValue[]
end
function staticSet_GL_COLOR_WRITEMASK(::Type{GL11}, value)
    GL11_GL_COLOR_WRITEMASKSet[] = true
    GL11_GL_COLOR_WRITEMASKValue[] = value
end
const GL11_GL_COMBINEValue = Ref{Any}(nothing)
const GL11_GL_COMBINESet = Ref(false)
function staticGet_GL_COMBINE(::Type{GL11})
    if !GL11_GL_COMBINESet[]
        GL11_GL_COMBINESet[] = true
        GL11_GL_COMBINEValue[] = (34160 % Int32)
    end
    GL11_GL_COMBINEValue[]
end
function staticSet_GL_COMBINE(::Type{GL11}, value)
    GL11_GL_COMBINESet[] = true
    GL11_GL_COMBINEValue[] = value
end
const GL11_GL_COMBINE_ALPHAValue = Ref{Any}(nothing)
const GL11_GL_COMBINE_ALPHASet = Ref(false)
function staticGet_GL_COMBINE_ALPHA(::Type{GL11})
    if !GL11_GL_COMBINE_ALPHASet[]
        GL11_GL_COMBINE_ALPHASet[] = true
        GL11_GL_COMBINE_ALPHAValue[] = (34162 % Int32)
    end
    GL11_GL_COMBINE_ALPHAValue[]
end
function staticSet_GL_COMBINE_ALPHA(::Type{GL11}, value)
    GL11_GL_COMBINE_ALPHASet[] = true
    GL11_GL_COMBINE_ALPHAValue[] = value
end
const GL11_GL_COMBINE_RGBValue = Ref{Any}(nothing)
const GL11_GL_COMBINE_RGBSet = Ref(false)
function staticGet_GL_COMBINE_RGB(::Type{GL11})
    if !GL11_GL_COMBINE_RGBSet[]
        GL11_GL_COMBINE_RGBSet[] = true
        GL11_GL_COMBINE_RGBValue[] = (34161 % Int32)
    end
    GL11_GL_COMBINE_RGBValue[]
end
function staticSet_GL_COMBINE_RGB(::Type{GL11}, value)
    GL11_GL_COMBINE_RGBSet[] = true
    GL11_GL_COMBINE_RGBValue[] = value
end
const GL11_GL_CONSTANTValue = Ref{Any}(nothing)
const GL11_GL_CONSTANTSet = Ref(false)
function staticGet_GL_CONSTANT(::Type{GL11})
    if !GL11_GL_CONSTANTSet[]
        GL11_GL_CONSTANTSet[] = true
        GL11_GL_CONSTANTValue[] = (34166 % Int32)
    end
    GL11_GL_CONSTANTValue[]
end
function staticSet_GL_CONSTANT(::Type{GL11}, value)
    GL11_GL_CONSTANTSet[] = true
    GL11_GL_CONSTANTValue[] = value
end
const GL11_GL_COORD_REPLACE_OESValue = Ref{Any}(nothing)
const GL11_GL_COORD_REPLACE_OESSet = Ref(false)
function staticGet_GL_COORD_REPLACE_OES(::Type{GL11})
    if !GL11_GL_COORD_REPLACE_OESSet[]
        GL11_GL_COORD_REPLACE_OESSet[] = true
        GL11_GL_COORD_REPLACE_OESValue[] = (34914 % Int32)
    end
    GL11_GL_COORD_REPLACE_OESValue[]
end
function staticSet_GL_COORD_REPLACE_OES(::Type{GL11}, value)
    GL11_GL_COORD_REPLACE_OESSet[] = true
    GL11_GL_COORD_REPLACE_OESValue[] = value
end
const GL11_GL_CULL_FACE_MODEValue = Ref{Any}(nothing)
const GL11_GL_CULL_FACE_MODESet = Ref(false)
function staticGet_GL_CULL_FACE_MODE(::Type{GL11})
    if !GL11_GL_CULL_FACE_MODESet[]
        GL11_GL_CULL_FACE_MODESet[] = true
        GL11_GL_CULL_FACE_MODEValue[] = (2885 % Int32)
    end
    GL11_GL_CULL_FACE_MODEValue[]
end
function staticSet_GL_CULL_FACE_MODE(::Type{GL11}, value)
    GL11_GL_CULL_FACE_MODESet[] = true
    GL11_GL_CULL_FACE_MODEValue[] = value
end
const GL11_GL_CURRENT_COLORValue = Ref{Any}(nothing)
const GL11_GL_CURRENT_COLORSet = Ref(false)
function staticGet_GL_CURRENT_COLOR(::Type{GL11})
    if !GL11_GL_CURRENT_COLORSet[]
        GL11_GL_CURRENT_COLORSet[] = true
        GL11_GL_CURRENT_COLORValue[] = (2816 % Int32)
    end
    GL11_GL_CURRENT_COLORValue[]
end
function staticSet_GL_CURRENT_COLOR(::Type{GL11}, value)
    GL11_GL_CURRENT_COLORSet[] = true
    GL11_GL_CURRENT_COLORValue[] = value
end
const GL11_GL_CURRENT_NORMALValue = Ref{Any}(nothing)
const GL11_GL_CURRENT_NORMALSet = Ref(false)
function staticGet_GL_CURRENT_NORMAL(::Type{GL11})
    if !GL11_GL_CURRENT_NORMALSet[]
        GL11_GL_CURRENT_NORMALSet[] = true
        GL11_GL_CURRENT_NORMALValue[] = (2818 % Int32)
    end
    GL11_GL_CURRENT_NORMALValue[]
end
function staticSet_GL_CURRENT_NORMAL(::Type{GL11}, value)
    GL11_GL_CURRENT_NORMALSet[] = true
    GL11_GL_CURRENT_NORMALValue[] = value
end
const GL11_GL_CURRENT_TEXTURE_COORDSValue = Ref{Any}(nothing)
const GL11_GL_CURRENT_TEXTURE_COORDSSet = Ref(false)
function staticGet_GL_CURRENT_TEXTURE_COORDS(::Type{GL11})
    if !GL11_GL_CURRENT_TEXTURE_COORDSSet[]
        GL11_GL_CURRENT_TEXTURE_COORDSSet[] = true
        GL11_GL_CURRENT_TEXTURE_COORDSValue[] = (2819 % Int32)
    end
    GL11_GL_CURRENT_TEXTURE_COORDSValue[]
end
function staticSet_GL_CURRENT_TEXTURE_COORDS(::Type{GL11}, value)
    GL11_GL_CURRENT_TEXTURE_COORDSSet[] = true
    GL11_GL_CURRENT_TEXTURE_COORDSValue[] = value
end
const GL11_GL_DEPTH_CLEAR_VALUEValue = Ref{Any}(nothing)
const GL11_GL_DEPTH_CLEAR_VALUESet = Ref(false)
function staticGet_GL_DEPTH_CLEAR_VALUE(::Type{GL11})
    if !GL11_GL_DEPTH_CLEAR_VALUESet[]
        GL11_GL_DEPTH_CLEAR_VALUESet[] = true
        GL11_GL_DEPTH_CLEAR_VALUEValue[] = (2931 % Int32)
    end
    GL11_GL_DEPTH_CLEAR_VALUEValue[]
end
function staticSet_GL_DEPTH_CLEAR_VALUE(::Type{GL11}, value)
    GL11_GL_DEPTH_CLEAR_VALUESet[] = true
    GL11_GL_DEPTH_CLEAR_VALUEValue[] = value
end
const GL11_GL_DEPTH_FUNCValue = Ref{Any}(nothing)
const GL11_GL_DEPTH_FUNCSet = Ref(false)
function staticGet_GL_DEPTH_FUNC(::Type{GL11})
    if !GL11_GL_DEPTH_FUNCSet[]
        GL11_GL_DEPTH_FUNCSet[] = true
        GL11_GL_DEPTH_FUNCValue[] = (2932 % Int32)
    end
    GL11_GL_DEPTH_FUNCValue[]
end
function staticSet_GL_DEPTH_FUNC(::Type{GL11}, value)
    GL11_GL_DEPTH_FUNCSet[] = true
    GL11_GL_DEPTH_FUNCValue[] = value
end
const GL11_GL_DEPTH_RANGEValue = Ref{Any}(nothing)
const GL11_GL_DEPTH_RANGESet = Ref(false)
function staticGet_GL_DEPTH_RANGE(::Type{GL11})
    if !GL11_GL_DEPTH_RANGESet[]
        GL11_GL_DEPTH_RANGESet[] = true
        GL11_GL_DEPTH_RANGEValue[] = (2928 % Int32)
    end
    GL11_GL_DEPTH_RANGEValue[]
end
function staticSet_GL_DEPTH_RANGE(::Type{GL11}, value)
    GL11_GL_DEPTH_RANGESet[] = true
    GL11_GL_DEPTH_RANGEValue[] = value
end
const GL11_GL_DEPTH_WRITEMASKValue = Ref{Any}(nothing)
const GL11_GL_DEPTH_WRITEMASKSet = Ref(false)
function staticGet_GL_DEPTH_WRITEMASK(::Type{GL11})
    if !GL11_GL_DEPTH_WRITEMASKSet[]
        GL11_GL_DEPTH_WRITEMASKSet[] = true
        GL11_GL_DEPTH_WRITEMASKValue[] = (2930 % Int32)
    end
    GL11_GL_DEPTH_WRITEMASKValue[]
end
function staticSet_GL_DEPTH_WRITEMASK(::Type{GL11}, value)
    GL11_GL_DEPTH_WRITEMASKSet[] = true
    GL11_GL_DEPTH_WRITEMASKValue[] = value
end
const GL11_GL_DOT3_RGBValue = Ref{Any}(nothing)
const GL11_GL_DOT3_RGBSet = Ref(false)
function staticGet_GL_DOT3_RGB(::Type{GL11})
    if !GL11_GL_DOT3_RGBSet[]
        GL11_GL_DOT3_RGBSet[] = true
        GL11_GL_DOT3_RGBValue[] = (34478 % Int32)
    end
    GL11_GL_DOT3_RGBValue[]
end
function staticSet_GL_DOT3_RGB(::Type{GL11}, value)
    GL11_GL_DOT3_RGBSet[] = true
    GL11_GL_DOT3_RGBValue[] = value
end
const GL11_GL_DOT3_RGBAValue = Ref{Any}(nothing)
const GL11_GL_DOT3_RGBASet = Ref(false)
function staticGet_GL_DOT3_RGBA(::Type{GL11})
    if !GL11_GL_DOT3_RGBASet[]
        GL11_GL_DOT3_RGBASet[] = true
        GL11_GL_DOT3_RGBAValue[] = (34479 % Int32)
    end
    GL11_GL_DOT3_RGBAValue[]
end
function staticSet_GL_DOT3_RGBA(::Type{GL11}, value)
    GL11_GL_DOT3_RGBASet[] = true
    GL11_GL_DOT3_RGBAValue[] = value
end
const GL11_GL_DYNAMIC_DRAWValue = Ref{Any}(nothing)
const GL11_GL_DYNAMIC_DRAWSet = Ref(false)
function staticGet_GL_DYNAMIC_DRAW(::Type{GL11})
    if !GL11_GL_DYNAMIC_DRAWSet[]
        GL11_GL_DYNAMIC_DRAWSet[] = true
        GL11_GL_DYNAMIC_DRAWValue[] = (35048 % Int32)
    end
    GL11_GL_DYNAMIC_DRAWValue[]
end
function staticSet_GL_DYNAMIC_DRAW(::Type{GL11}, value)
    GL11_GL_DYNAMIC_DRAWSet[] = true
    GL11_GL_DYNAMIC_DRAWValue[] = value
end
const GL11_GL_ELEMENT_ARRAY_BUFFERValue = Ref{Any}(nothing)
const GL11_GL_ELEMENT_ARRAY_BUFFERSet = Ref(false)
function staticGet_GL_ELEMENT_ARRAY_BUFFER(::Type{GL11})
    if !GL11_GL_ELEMENT_ARRAY_BUFFERSet[]
        GL11_GL_ELEMENT_ARRAY_BUFFERSet[] = true
        GL11_GL_ELEMENT_ARRAY_BUFFERValue[] = (34963 % Int32)
    end
    GL11_GL_ELEMENT_ARRAY_BUFFERValue[]
end
function staticSet_GL_ELEMENT_ARRAY_BUFFER(::Type{GL11}, value)
    GL11_GL_ELEMENT_ARRAY_BUFFERSet[] = true
    GL11_GL_ELEMENT_ARRAY_BUFFERValue[] = value
end
const GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGValue = Ref{Any}(nothing)
const GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGSet = Ref(false)
function staticGet_GL_ELEMENT_ARRAY_BUFFER_BINDING(::Type{GL11})
    if !GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGSet[]
        GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGSet[] = true
        GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGValue[] = (34965 % Int32)
    end
    GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGValue[]
end
function staticSet_GL_ELEMENT_ARRAY_BUFFER_BINDING(::Type{GL11}, value)
    GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGSet[] = true
    GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGValue[] = value
end
const GL11_GL_FRONT_FACEValue = Ref{Any}(nothing)
const GL11_GL_FRONT_FACESet = Ref(false)
function staticGet_GL_FRONT_FACE(::Type{GL11})
    if !GL11_GL_FRONT_FACESet[]
        GL11_GL_FRONT_FACESet[] = true
        GL11_GL_FRONT_FACEValue[] = (2886 % Int32)
    end
    GL11_GL_FRONT_FACEValue[]
end
function staticSet_GL_FRONT_FACE(::Type{GL11}, value)
    GL11_GL_FRONT_FACESet[] = true
    GL11_GL_FRONT_FACEValue[] = value
end
const GL11_GL_GENERATE_MIPMAPValue = Ref{Any}(nothing)
const GL11_GL_GENERATE_MIPMAPSet = Ref(false)
function staticGet_GL_GENERATE_MIPMAP(::Type{GL11})
    if !GL11_GL_GENERATE_MIPMAPSet[]
        GL11_GL_GENERATE_MIPMAPSet[] = true
        GL11_GL_GENERATE_MIPMAPValue[] = (33169 % Int32)
    end
    GL11_GL_GENERATE_MIPMAPValue[]
end
function staticSet_GL_GENERATE_MIPMAP(::Type{GL11}, value)
    GL11_GL_GENERATE_MIPMAPSet[] = true
    GL11_GL_GENERATE_MIPMAPValue[] = value
end
const GL11_GL_GENERATE_MIPMAP_HINTValue = Ref{Any}(nothing)
const GL11_GL_GENERATE_MIPMAP_HINTSet = Ref(false)
function staticGet_GL_GENERATE_MIPMAP_HINT(::Type{GL11})
    if !GL11_GL_GENERATE_MIPMAP_HINTSet[]
        GL11_GL_GENERATE_MIPMAP_HINTSet[] = true
        GL11_GL_GENERATE_MIPMAP_HINTValue[] = (33170 % Int32)
    end
    GL11_GL_GENERATE_MIPMAP_HINTValue[]
end
function staticSet_GL_GENERATE_MIPMAP_HINT(::Type{GL11}, value)
    GL11_GL_GENERATE_MIPMAP_HINTSet[] = true
    GL11_GL_GENERATE_MIPMAP_HINTValue[] = value
end
const GL11_GL_INTERPOLATEValue = Ref{Any}(nothing)
const GL11_GL_INTERPOLATESet = Ref(false)
function staticGet_GL_INTERPOLATE(::Type{GL11})
    if !GL11_GL_INTERPOLATESet[]
        GL11_GL_INTERPOLATESet[] = true
        GL11_GL_INTERPOLATEValue[] = (34165 % Int32)
    end
    GL11_GL_INTERPOLATEValue[]
end
function staticSet_GL_INTERPOLATE(::Type{GL11}, value)
    GL11_GL_INTERPOLATESet[] = true
    GL11_GL_INTERPOLATEValue[] = value
end
const GL11_GL_LINE_WIDTHValue = Ref{Any}(nothing)
const GL11_GL_LINE_WIDTHSet = Ref(false)
function staticGet_GL_LINE_WIDTH(::Type{GL11})
    if !GL11_GL_LINE_WIDTHSet[]
        GL11_GL_LINE_WIDTHSet[] = true
        GL11_GL_LINE_WIDTHValue[] = (2849 % Int32)
    end
    GL11_GL_LINE_WIDTHValue[]
end
function staticSet_GL_LINE_WIDTH(::Type{GL11}, value)
    GL11_GL_LINE_WIDTHSet[] = true
    GL11_GL_LINE_WIDTHValue[] = value
end
const GL11_GL_LOGIC_OP_MODEValue = Ref{Any}(nothing)
const GL11_GL_LOGIC_OP_MODESet = Ref(false)
function staticGet_GL_LOGIC_OP_MODE(::Type{GL11})
    if !GL11_GL_LOGIC_OP_MODESet[]
        GL11_GL_LOGIC_OP_MODESet[] = true
        GL11_GL_LOGIC_OP_MODEValue[] = (3056 % Int32)
    end
    GL11_GL_LOGIC_OP_MODEValue[]
end
function staticSet_GL_LOGIC_OP_MODE(::Type{GL11}, value)
    GL11_GL_LOGIC_OP_MODESet[] = true
    GL11_GL_LOGIC_OP_MODEValue[] = value
end
const GL11_GL_MATRIX_MODEValue = Ref{Any}(nothing)
const GL11_GL_MATRIX_MODESet = Ref(false)
function staticGet_GL_MATRIX_MODE(::Type{GL11})
    if !GL11_GL_MATRIX_MODESet[]
        GL11_GL_MATRIX_MODESet[] = true
        GL11_GL_MATRIX_MODEValue[] = (2976 % Int32)
    end
    GL11_GL_MATRIX_MODEValue[]
end
function staticSet_GL_MATRIX_MODE(::Type{GL11}, value)
    GL11_GL_MATRIX_MODESet[] = true
    GL11_GL_MATRIX_MODEValue[] = value
end
const GL11_GL_MAX_CLIP_PLANESValue = Ref{Any}(nothing)
const GL11_GL_MAX_CLIP_PLANESSet = Ref(false)
function staticGet_GL_MAX_CLIP_PLANES(::Type{GL11})
    if !GL11_GL_MAX_CLIP_PLANESSet[]
        GL11_GL_MAX_CLIP_PLANESSet[] = true
        GL11_GL_MAX_CLIP_PLANESValue[] = (3378 % Int32)
    end
    GL11_GL_MAX_CLIP_PLANESValue[]
end
function staticSet_GL_MAX_CLIP_PLANES(::Type{GL11}, value)
    GL11_GL_MAX_CLIP_PLANESSet[] = true
    GL11_GL_MAX_CLIP_PLANESValue[] = value
end
const GL11_GL_MODELVIEW_MATRIXValue = Ref{Any}(nothing)
const GL11_GL_MODELVIEW_MATRIXSet = Ref(false)
function staticGet_GL_MODELVIEW_MATRIX(::Type{GL11})
    if !GL11_GL_MODELVIEW_MATRIXSet[]
        GL11_GL_MODELVIEW_MATRIXSet[] = true
        GL11_GL_MODELVIEW_MATRIXValue[] = (2982 % Int32)
    end
    GL11_GL_MODELVIEW_MATRIXValue[]
end
function staticSet_GL_MODELVIEW_MATRIX(::Type{GL11}, value)
    GL11_GL_MODELVIEW_MATRIXSet[] = true
    GL11_GL_MODELVIEW_MATRIXValue[] = value
end
const GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESValue = Ref{Any}(nothing)
const GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESSet = Ref(false)
function staticGet_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES(::Type{GL11})
    if !GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESSet[]
        GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESSet[] = true
        GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESValue[] = (35213 % Int32)
    end
    GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESValue[]
end
function staticSet_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES(::Type{GL11}, value)
    GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESSet[] = true
    GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESValue[] = value
end
const GL11_GL_MODELVIEW_STACK_DEPTHValue = Ref{Any}(nothing)
const GL11_GL_MODELVIEW_STACK_DEPTHSet = Ref(false)
function staticGet_GL_MODELVIEW_STACK_DEPTH(::Type{GL11})
    if !GL11_GL_MODELVIEW_STACK_DEPTHSet[]
        GL11_GL_MODELVIEW_STACK_DEPTHSet[] = true
        GL11_GL_MODELVIEW_STACK_DEPTHValue[] = (2979 % Int32)
    end
    GL11_GL_MODELVIEW_STACK_DEPTHValue[]
end
function staticSet_GL_MODELVIEW_STACK_DEPTH(::Type{GL11}, value)
    GL11_GL_MODELVIEW_STACK_DEPTHSet[] = true
    GL11_GL_MODELVIEW_STACK_DEPTHValue[] = value
end
const GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGValue = Ref{Any}(nothing)
const GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGSet = Ref(false)
function staticGet_GL_NORMAL_ARRAY_BUFFER_BINDING(::Type{GL11})
    if !GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGSet[]
        GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGSet[] = true
        GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGValue[] = (34967 % Int32)
    end
    GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGValue[]
end
function staticSet_GL_NORMAL_ARRAY_BUFFER_BINDING(::Type{GL11}, value)
    GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGSet[] = true
    GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGValue[] = value
end
const GL11_GL_NORMAL_ARRAY_POINTERValue = Ref{Any}(nothing)
const GL11_GL_NORMAL_ARRAY_POINTERSet = Ref(false)
function staticGet_GL_NORMAL_ARRAY_POINTER(::Type{GL11})
    if !GL11_GL_NORMAL_ARRAY_POINTERSet[]
        GL11_GL_NORMAL_ARRAY_POINTERSet[] = true
        GL11_GL_NORMAL_ARRAY_POINTERValue[] = (32911 % Int32)
    end
    GL11_GL_NORMAL_ARRAY_POINTERValue[]
end
function staticSet_GL_NORMAL_ARRAY_POINTER(::Type{GL11}, value)
    GL11_GL_NORMAL_ARRAY_POINTERSet[] = true
    GL11_GL_NORMAL_ARRAY_POINTERValue[] = value
end
const GL11_GL_NORMAL_ARRAY_STRIDEValue = Ref{Any}(nothing)
const GL11_GL_NORMAL_ARRAY_STRIDESet = Ref(false)
function staticGet_GL_NORMAL_ARRAY_STRIDE(::Type{GL11})
    if !GL11_GL_NORMAL_ARRAY_STRIDESet[]
        GL11_GL_NORMAL_ARRAY_STRIDESet[] = true
        GL11_GL_NORMAL_ARRAY_STRIDEValue[] = (32895 % Int32)
    end
    GL11_GL_NORMAL_ARRAY_STRIDEValue[]
end
function staticSet_GL_NORMAL_ARRAY_STRIDE(::Type{GL11}, value)
    GL11_GL_NORMAL_ARRAY_STRIDESet[] = true
    GL11_GL_NORMAL_ARRAY_STRIDEValue[] = value
end
const GL11_GL_NORMAL_ARRAY_TYPEValue = Ref{Any}(nothing)
const GL11_GL_NORMAL_ARRAY_TYPESet = Ref(false)
function staticGet_GL_NORMAL_ARRAY_TYPE(::Type{GL11})
    if !GL11_GL_NORMAL_ARRAY_TYPESet[]
        GL11_GL_NORMAL_ARRAY_TYPESet[] = true
        GL11_GL_NORMAL_ARRAY_TYPEValue[] = (32894 % Int32)
    end
    GL11_GL_NORMAL_ARRAY_TYPEValue[]
end
function staticSet_GL_NORMAL_ARRAY_TYPE(::Type{GL11}, value)
    GL11_GL_NORMAL_ARRAY_TYPESet[] = true
    GL11_GL_NORMAL_ARRAY_TYPEValue[] = value
end
const GL11_GL_OPERAND0_ALPHAValue = Ref{Any}(nothing)
const GL11_GL_OPERAND0_ALPHASet = Ref(false)
function staticGet_GL_OPERAND0_ALPHA(::Type{GL11})
    if !GL11_GL_OPERAND0_ALPHASet[]
        GL11_GL_OPERAND0_ALPHASet[] = true
        GL11_GL_OPERAND0_ALPHAValue[] = (34200 % Int32)
    end
    GL11_GL_OPERAND0_ALPHAValue[]
end
function staticSet_GL_OPERAND0_ALPHA(::Type{GL11}, value)
    GL11_GL_OPERAND0_ALPHASet[] = true
    GL11_GL_OPERAND0_ALPHAValue[] = value
end
const GL11_GL_OPERAND0_RGBValue = Ref{Any}(nothing)
const GL11_GL_OPERAND0_RGBSet = Ref(false)
function staticGet_GL_OPERAND0_RGB(::Type{GL11})
    if !GL11_GL_OPERAND0_RGBSet[]
        GL11_GL_OPERAND0_RGBSet[] = true
        GL11_GL_OPERAND0_RGBValue[] = (34192 % Int32)
    end
    GL11_GL_OPERAND0_RGBValue[]
end
function staticSet_GL_OPERAND0_RGB(::Type{GL11}, value)
    GL11_GL_OPERAND0_RGBSet[] = true
    GL11_GL_OPERAND0_RGBValue[] = value
end
const GL11_GL_OPERAND1_ALPHAValue = Ref{Any}(nothing)
const GL11_GL_OPERAND1_ALPHASet = Ref(false)
function staticGet_GL_OPERAND1_ALPHA(::Type{GL11})
    if !GL11_GL_OPERAND1_ALPHASet[]
        GL11_GL_OPERAND1_ALPHASet[] = true
        GL11_GL_OPERAND1_ALPHAValue[] = (34201 % Int32)
    end
    GL11_GL_OPERAND1_ALPHAValue[]
end
function staticSet_GL_OPERAND1_ALPHA(::Type{GL11}, value)
    GL11_GL_OPERAND1_ALPHASet[] = true
    GL11_GL_OPERAND1_ALPHAValue[] = value
end
const GL11_GL_OPERAND1_RGBValue = Ref{Any}(nothing)
const GL11_GL_OPERAND1_RGBSet = Ref(false)
function staticGet_GL_OPERAND1_RGB(::Type{GL11})
    if !GL11_GL_OPERAND1_RGBSet[]
        GL11_GL_OPERAND1_RGBSet[] = true
        GL11_GL_OPERAND1_RGBValue[] = (34193 % Int32)
    end
    GL11_GL_OPERAND1_RGBValue[]
end
function staticSet_GL_OPERAND1_RGB(::Type{GL11}, value)
    GL11_GL_OPERAND1_RGBSet[] = true
    GL11_GL_OPERAND1_RGBValue[] = value
end
const GL11_GL_OPERAND2_ALPHAValue = Ref{Any}(nothing)
const GL11_GL_OPERAND2_ALPHASet = Ref(false)
function staticGet_GL_OPERAND2_ALPHA(::Type{GL11})
    if !GL11_GL_OPERAND2_ALPHASet[]
        GL11_GL_OPERAND2_ALPHASet[] = true
        GL11_GL_OPERAND2_ALPHAValue[] = (34202 % Int32)
    end
    GL11_GL_OPERAND2_ALPHAValue[]
end
function staticSet_GL_OPERAND2_ALPHA(::Type{GL11}, value)
    GL11_GL_OPERAND2_ALPHASet[] = true
    GL11_GL_OPERAND2_ALPHAValue[] = value
end
const GL11_GL_OPERAND2_RGBValue = Ref{Any}(nothing)
const GL11_GL_OPERAND2_RGBSet = Ref(false)
function staticGet_GL_OPERAND2_RGB(::Type{GL11})
    if !GL11_GL_OPERAND2_RGBSet[]
        GL11_GL_OPERAND2_RGBSet[] = true
        GL11_GL_OPERAND2_RGBValue[] = (34194 % Int32)
    end
    GL11_GL_OPERAND2_RGBValue[]
end
function staticSet_GL_OPERAND2_RGB(::Type{GL11}, value)
    GL11_GL_OPERAND2_RGBSet[] = true
    GL11_GL_OPERAND2_RGBValue[] = value
end
const GL11_GL_POINT_DISTANCE_ATTENUATIONValue = Ref{Any}(nothing)
const GL11_GL_POINT_DISTANCE_ATTENUATIONSet = Ref(false)
function staticGet_GL_POINT_DISTANCE_ATTENUATION(::Type{GL11})
    if !GL11_GL_POINT_DISTANCE_ATTENUATIONSet[]
        GL11_GL_POINT_DISTANCE_ATTENUATIONSet[] = true
        GL11_GL_POINT_DISTANCE_ATTENUATIONValue[] = (33065 % Int32)
    end
    GL11_GL_POINT_DISTANCE_ATTENUATIONValue[]
end
function staticSet_GL_POINT_DISTANCE_ATTENUATION(::Type{GL11}, value)
    GL11_GL_POINT_DISTANCE_ATTENUATIONSet[] = true
    GL11_GL_POINT_DISTANCE_ATTENUATIONValue[] = value
end
const GL11_GL_POINT_FADE_THRESHOLD_SIZEValue = Ref{Any}(nothing)
const GL11_GL_POINT_FADE_THRESHOLD_SIZESet = Ref(false)
function staticGet_GL_POINT_FADE_THRESHOLD_SIZE(::Type{GL11})
    if !GL11_GL_POINT_FADE_THRESHOLD_SIZESet[]
        GL11_GL_POINT_FADE_THRESHOLD_SIZESet[] = true
        GL11_GL_POINT_FADE_THRESHOLD_SIZEValue[] = (33064 % Int32)
    end
    GL11_GL_POINT_FADE_THRESHOLD_SIZEValue[]
end
function staticSet_GL_POINT_FADE_THRESHOLD_SIZE(::Type{GL11}, value)
    GL11_GL_POINT_FADE_THRESHOLD_SIZESet[] = true
    GL11_GL_POINT_FADE_THRESHOLD_SIZEValue[] = value
end
const GL11_GL_POINT_SIZEValue = Ref{Any}(nothing)
const GL11_GL_POINT_SIZESet = Ref(false)
function staticGet_GL_POINT_SIZE(::Type{GL11})
    if !GL11_GL_POINT_SIZESet[]
        GL11_GL_POINT_SIZESet[] = true
        GL11_GL_POINT_SIZEValue[] = (2833 % Int32)
    end
    GL11_GL_POINT_SIZEValue[]
end
function staticSet_GL_POINT_SIZE(::Type{GL11}, value)
    GL11_GL_POINT_SIZESet[] = true
    GL11_GL_POINT_SIZEValue[] = value
end
const GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESValue = Ref{Any}(nothing)
const GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESSet = Ref(false)
function staticGet_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES(::Type{GL11})
    if !GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESSet[]
        GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESSet[] = true
        GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESValue[] = (35743 % Int32)
    end
    GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESValue[]
end
function staticSet_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES(::Type{GL11}, value)
    GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESSet[] = true
    GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESValue[] = value
end
const GL11_GL_POINT_SIZE_ARRAY_OESValue = Ref{Any}(nothing)
const GL11_GL_POINT_SIZE_ARRAY_OESSet = Ref(false)
function staticGet_GL_POINT_SIZE_ARRAY_OES(::Type{GL11})
    if !GL11_GL_POINT_SIZE_ARRAY_OESSet[]
        GL11_GL_POINT_SIZE_ARRAY_OESSet[] = true
        GL11_GL_POINT_SIZE_ARRAY_OESValue[] = (35740 % Int32)
    end
    GL11_GL_POINT_SIZE_ARRAY_OESValue[]
end
function staticSet_GL_POINT_SIZE_ARRAY_OES(::Type{GL11}, value)
    GL11_GL_POINT_SIZE_ARRAY_OESSet[] = true
    GL11_GL_POINT_SIZE_ARRAY_OESValue[] = value
end
const GL11_GL_POINT_SIZE_ARRAY_POINTER_OESValue = Ref{Any}(nothing)
const GL11_GL_POINT_SIZE_ARRAY_POINTER_OESSet = Ref(false)
function staticGet_GL_POINT_SIZE_ARRAY_POINTER_OES(::Type{GL11})
    if !GL11_GL_POINT_SIZE_ARRAY_POINTER_OESSet[]
        GL11_GL_POINT_SIZE_ARRAY_POINTER_OESSet[] = true
        GL11_GL_POINT_SIZE_ARRAY_POINTER_OESValue[] = (35212 % Int32)
    end
    GL11_GL_POINT_SIZE_ARRAY_POINTER_OESValue[]
end
function staticSet_GL_POINT_SIZE_ARRAY_POINTER_OES(::Type{GL11}, value)
    GL11_GL_POINT_SIZE_ARRAY_POINTER_OESSet[] = true
    GL11_GL_POINT_SIZE_ARRAY_POINTER_OESValue[] = value
end
const GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESValue = Ref{Any}(nothing)
const GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESSet = Ref(false)
function staticGet_GL_POINT_SIZE_ARRAY_STRIDE_OES(::Type{GL11})
    if !GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESSet[]
        GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESSet[] = true
        GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESValue[] = (35211 % Int32)
    end
    GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESValue[]
end
function staticSet_GL_POINT_SIZE_ARRAY_STRIDE_OES(::Type{GL11}, value)
    GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESSet[] = true
    GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESValue[] = value
end
const GL11_GL_POINT_SIZE_ARRAY_TYPE_OESValue = Ref{Any}(nothing)
const GL11_GL_POINT_SIZE_ARRAY_TYPE_OESSet = Ref(false)
function staticGet_GL_POINT_SIZE_ARRAY_TYPE_OES(::Type{GL11})
    if !GL11_GL_POINT_SIZE_ARRAY_TYPE_OESSet[]
        GL11_GL_POINT_SIZE_ARRAY_TYPE_OESSet[] = true
        GL11_GL_POINT_SIZE_ARRAY_TYPE_OESValue[] = (35210 % Int32)
    end
    GL11_GL_POINT_SIZE_ARRAY_TYPE_OESValue[]
end
function staticSet_GL_POINT_SIZE_ARRAY_TYPE_OES(::Type{GL11}, value)
    GL11_GL_POINT_SIZE_ARRAY_TYPE_OESSet[] = true
    GL11_GL_POINT_SIZE_ARRAY_TYPE_OESValue[] = value
end
const GL11_GL_POINT_SIZE_MAXValue = Ref{Any}(nothing)
const GL11_GL_POINT_SIZE_MAXSet = Ref(false)
function staticGet_GL_POINT_SIZE_MAX(::Type{GL11})
    if !GL11_GL_POINT_SIZE_MAXSet[]
        GL11_GL_POINT_SIZE_MAXSet[] = true
        GL11_GL_POINT_SIZE_MAXValue[] = (33063 % Int32)
    end
    GL11_GL_POINT_SIZE_MAXValue[]
end
function staticSet_GL_POINT_SIZE_MAX(::Type{GL11}, value)
    GL11_GL_POINT_SIZE_MAXSet[] = true
    GL11_GL_POINT_SIZE_MAXValue[] = value
end
const GL11_GL_POINT_SIZE_MINValue = Ref{Any}(nothing)
const GL11_GL_POINT_SIZE_MINSet = Ref(false)
function staticGet_GL_POINT_SIZE_MIN(::Type{GL11})
    if !GL11_GL_POINT_SIZE_MINSet[]
        GL11_GL_POINT_SIZE_MINSet[] = true
        GL11_GL_POINT_SIZE_MINValue[] = (33062 % Int32)
    end
    GL11_GL_POINT_SIZE_MINValue[]
end
function staticSet_GL_POINT_SIZE_MIN(::Type{GL11}, value)
    GL11_GL_POINT_SIZE_MINSet[] = true
    GL11_GL_POINT_SIZE_MINValue[] = value
end
const GL11_GL_POINT_SPRITE_OESValue = Ref{Any}(nothing)
const GL11_GL_POINT_SPRITE_OESSet = Ref(false)
function staticGet_GL_POINT_SPRITE_OES(::Type{GL11})
    if !GL11_GL_POINT_SPRITE_OESSet[]
        GL11_GL_POINT_SPRITE_OESSet[] = true
        GL11_GL_POINT_SPRITE_OESValue[] = (34913 % Int32)
    end
    GL11_GL_POINT_SPRITE_OESValue[]
end
function staticSet_GL_POINT_SPRITE_OES(::Type{GL11}, value)
    GL11_GL_POINT_SPRITE_OESSet[] = true
    GL11_GL_POINT_SPRITE_OESValue[] = value
end
const GL11_GL_POLYGON_OFFSET_FACTORValue = Ref{Any}(nothing)
const GL11_GL_POLYGON_OFFSET_FACTORSet = Ref(false)
function staticGet_GL_POLYGON_OFFSET_FACTOR(::Type{GL11})
    if !GL11_GL_POLYGON_OFFSET_FACTORSet[]
        GL11_GL_POLYGON_OFFSET_FACTORSet[] = true
        GL11_GL_POLYGON_OFFSET_FACTORValue[] = (32824 % Int32)
    end
    GL11_GL_POLYGON_OFFSET_FACTORValue[]
end
function staticSet_GL_POLYGON_OFFSET_FACTOR(::Type{GL11}, value)
    GL11_GL_POLYGON_OFFSET_FACTORSet[] = true
    GL11_GL_POLYGON_OFFSET_FACTORValue[] = value
end
const GL11_GL_POLYGON_OFFSET_UNITSValue = Ref{Any}(nothing)
const GL11_GL_POLYGON_OFFSET_UNITSSet = Ref(false)
function staticGet_GL_POLYGON_OFFSET_UNITS(::Type{GL11})
    if !GL11_GL_POLYGON_OFFSET_UNITSSet[]
        GL11_GL_POLYGON_OFFSET_UNITSSet[] = true
        GL11_GL_POLYGON_OFFSET_UNITSValue[] = (10752 % Int32)
    end
    GL11_GL_POLYGON_OFFSET_UNITSValue[]
end
function staticSet_GL_POLYGON_OFFSET_UNITS(::Type{GL11}, value)
    GL11_GL_POLYGON_OFFSET_UNITSSet[] = true
    GL11_GL_POLYGON_OFFSET_UNITSValue[] = value
end
const GL11_GL_PREVIOUSValue = Ref{Any}(nothing)
const GL11_GL_PREVIOUSSet = Ref(false)
function staticGet_GL_PREVIOUS(::Type{GL11})
    if !GL11_GL_PREVIOUSSet[]
        GL11_GL_PREVIOUSSet[] = true
        GL11_GL_PREVIOUSValue[] = (34168 % Int32)
    end
    GL11_GL_PREVIOUSValue[]
end
function staticSet_GL_PREVIOUS(::Type{GL11}, value)
    GL11_GL_PREVIOUSSet[] = true
    GL11_GL_PREVIOUSValue[] = value
end
const GL11_GL_PRIMARY_COLORValue = Ref{Any}(nothing)
const GL11_GL_PRIMARY_COLORSet = Ref(false)
function staticGet_GL_PRIMARY_COLOR(::Type{GL11})
    if !GL11_GL_PRIMARY_COLORSet[]
        GL11_GL_PRIMARY_COLORSet[] = true
        GL11_GL_PRIMARY_COLORValue[] = (34167 % Int32)
    end
    GL11_GL_PRIMARY_COLORValue[]
end
function staticSet_GL_PRIMARY_COLOR(::Type{GL11}, value)
    GL11_GL_PRIMARY_COLORSet[] = true
    GL11_GL_PRIMARY_COLORValue[] = value
end
const GL11_GL_PROJECTION_MATRIXValue = Ref{Any}(nothing)
const GL11_GL_PROJECTION_MATRIXSet = Ref(false)
function staticGet_GL_PROJECTION_MATRIX(::Type{GL11})
    if !GL11_GL_PROJECTION_MATRIXSet[]
        GL11_GL_PROJECTION_MATRIXSet[] = true
        GL11_GL_PROJECTION_MATRIXValue[] = (2983 % Int32)
    end
    GL11_GL_PROJECTION_MATRIXValue[]
end
function staticSet_GL_PROJECTION_MATRIX(::Type{GL11}, value)
    GL11_GL_PROJECTION_MATRIXSet[] = true
    GL11_GL_PROJECTION_MATRIXValue[] = value
end
const GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESValue = Ref{Any}(nothing)
const GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESSet = Ref(false)
function staticGet_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES(::Type{GL11})
    if !GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESSet[]
        GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESSet[] = true
        GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESValue[] = (35214 % Int32)
    end
    GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESValue[]
end
function staticSet_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES(::Type{GL11}, value)
    GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESSet[] = true
    GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESValue[] = value
end
const GL11_GL_PROJECTION_STACK_DEPTHValue = Ref{Any}(nothing)
const GL11_GL_PROJECTION_STACK_DEPTHSet = Ref(false)
function staticGet_GL_PROJECTION_STACK_DEPTH(::Type{GL11})
    if !GL11_GL_PROJECTION_STACK_DEPTHSet[]
        GL11_GL_PROJECTION_STACK_DEPTHSet[] = true
        GL11_GL_PROJECTION_STACK_DEPTHValue[] = (2980 % Int32)
    end
    GL11_GL_PROJECTION_STACK_DEPTHValue[]
end
function staticSet_GL_PROJECTION_STACK_DEPTH(::Type{GL11}, value)
    GL11_GL_PROJECTION_STACK_DEPTHSet[] = true
    GL11_GL_PROJECTION_STACK_DEPTHValue[] = value
end
const GL11_GL_RGB_SCALEValue = Ref{Any}(nothing)
const GL11_GL_RGB_SCALESet = Ref(false)
function staticGet_GL_RGB_SCALE(::Type{GL11})
    if !GL11_GL_RGB_SCALESet[]
        GL11_GL_RGB_SCALESet[] = true
        GL11_GL_RGB_SCALEValue[] = (34163 % Int32)
    end
    GL11_GL_RGB_SCALEValue[]
end
function staticSet_GL_RGB_SCALE(::Type{GL11}, value)
    GL11_GL_RGB_SCALESet[] = true
    GL11_GL_RGB_SCALEValue[] = value
end
const GL11_GL_SAMPLE_BUFFERSValue = Ref{Any}(nothing)
const GL11_GL_SAMPLE_BUFFERSSet = Ref(false)
function staticGet_GL_SAMPLE_BUFFERS(::Type{GL11})
    if !GL11_GL_SAMPLE_BUFFERSSet[]
        GL11_GL_SAMPLE_BUFFERSSet[] = true
        GL11_GL_SAMPLE_BUFFERSValue[] = (32936 % Int32)
    end
    GL11_GL_SAMPLE_BUFFERSValue[]
end
function staticSet_GL_SAMPLE_BUFFERS(::Type{GL11}, value)
    GL11_GL_SAMPLE_BUFFERSSet[] = true
    GL11_GL_SAMPLE_BUFFERSValue[] = value
end
const GL11_GL_SAMPLE_COVERAGE_INVERTValue = Ref{Any}(nothing)
const GL11_GL_SAMPLE_COVERAGE_INVERTSet = Ref(false)
function staticGet_GL_SAMPLE_COVERAGE_INVERT(::Type{GL11})
    if !GL11_GL_SAMPLE_COVERAGE_INVERTSet[]
        GL11_GL_SAMPLE_COVERAGE_INVERTSet[] = true
        GL11_GL_SAMPLE_COVERAGE_INVERTValue[] = (32939 % Int32)
    end
    GL11_GL_SAMPLE_COVERAGE_INVERTValue[]
end
function staticSet_GL_SAMPLE_COVERAGE_INVERT(::Type{GL11}, value)
    GL11_GL_SAMPLE_COVERAGE_INVERTSet[] = true
    GL11_GL_SAMPLE_COVERAGE_INVERTValue[] = value
end
const GL11_GL_SAMPLE_COVERAGE_VALUEValue = Ref{Any}(nothing)
const GL11_GL_SAMPLE_COVERAGE_VALUESet = Ref(false)
function staticGet_GL_SAMPLE_COVERAGE_VALUE(::Type{GL11})
    if !GL11_GL_SAMPLE_COVERAGE_VALUESet[]
        GL11_GL_SAMPLE_COVERAGE_VALUESet[] = true
        GL11_GL_SAMPLE_COVERAGE_VALUEValue[] = (32938 % Int32)
    end
    GL11_GL_SAMPLE_COVERAGE_VALUEValue[]
end
function staticSet_GL_SAMPLE_COVERAGE_VALUE(::Type{GL11}, value)
    GL11_GL_SAMPLE_COVERAGE_VALUESet[] = true
    GL11_GL_SAMPLE_COVERAGE_VALUEValue[] = value
end
const GL11_GL_SAMPLESValue = Ref{Any}(nothing)
const GL11_GL_SAMPLESSet = Ref(false)
function staticGet_GL_SAMPLES(::Type{GL11})
    if !GL11_GL_SAMPLESSet[]
        GL11_GL_SAMPLESSet[] = true
        GL11_GL_SAMPLESValue[] = (32937 % Int32)
    end
    GL11_GL_SAMPLESValue[]
end
function staticSet_GL_SAMPLES(::Type{GL11}, value)
    GL11_GL_SAMPLESSet[] = true
    GL11_GL_SAMPLESValue[] = value
end
const GL11_GL_SCISSOR_BOXValue = Ref{Any}(nothing)
const GL11_GL_SCISSOR_BOXSet = Ref(false)
function staticGet_GL_SCISSOR_BOX(::Type{GL11})
    if !GL11_GL_SCISSOR_BOXSet[]
        GL11_GL_SCISSOR_BOXSet[] = true
        GL11_GL_SCISSOR_BOXValue[] = (3088 % Int32)
    end
    GL11_GL_SCISSOR_BOXValue[]
end
function staticSet_GL_SCISSOR_BOX(::Type{GL11}, value)
    GL11_GL_SCISSOR_BOXSet[] = true
    GL11_GL_SCISSOR_BOXValue[] = value
end
const GL11_GL_SHADE_MODELValue = Ref{Any}(nothing)
const GL11_GL_SHADE_MODELSet = Ref(false)
function staticGet_GL_SHADE_MODEL(::Type{GL11})
    if !GL11_GL_SHADE_MODELSet[]
        GL11_GL_SHADE_MODELSet[] = true
        GL11_GL_SHADE_MODELValue[] = (2900 % Int32)
    end
    GL11_GL_SHADE_MODELValue[]
end
function staticSet_GL_SHADE_MODEL(::Type{GL11}, value)
    GL11_GL_SHADE_MODELSet[] = true
    GL11_GL_SHADE_MODELValue[] = value
end
const GL11_GL_SRC0_ALPHAValue = Ref{Any}(nothing)
const GL11_GL_SRC0_ALPHASet = Ref(false)
function staticGet_GL_SRC0_ALPHA(::Type{GL11})
    if !GL11_GL_SRC0_ALPHASet[]
        GL11_GL_SRC0_ALPHASet[] = true
        GL11_GL_SRC0_ALPHAValue[] = (34184 % Int32)
    end
    GL11_GL_SRC0_ALPHAValue[]
end
function staticSet_GL_SRC0_ALPHA(::Type{GL11}, value)
    GL11_GL_SRC0_ALPHASet[] = true
    GL11_GL_SRC0_ALPHAValue[] = value
end
const GL11_GL_SRC0_RGBValue = Ref{Any}(nothing)
const GL11_GL_SRC0_RGBSet = Ref(false)
function staticGet_GL_SRC0_RGB(::Type{GL11})
    if !GL11_GL_SRC0_RGBSet[]
        GL11_GL_SRC0_RGBSet[] = true
        GL11_GL_SRC0_RGBValue[] = (34176 % Int32)
    end
    GL11_GL_SRC0_RGBValue[]
end
function staticSet_GL_SRC0_RGB(::Type{GL11}, value)
    GL11_GL_SRC0_RGBSet[] = true
    GL11_GL_SRC0_RGBValue[] = value
end
const GL11_GL_SRC1_ALPHAValue = Ref{Any}(nothing)
const GL11_GL_SRC1_ALPHASet = Ref(false)
function staticGet_GL_SRC1_ALPHA(::Type{GL11})
    if !GL11_GL_SRC1_ALPHASet[]
        GL11_GL_SRC1_ALPHASet[] = true
        GL11_GL_SRC1_ALPHAValue[] = (34185 % Int32)
    end
    GL11_GL_SRC1_ALPHAValue[]
end
function staticSet_GL_SRC1_ALPHA(::Type{GL11}, value)
    GL11_GL_SRC1_ALPHASet[] = true
    GL11_GL_SRC1_ALPHAValue[] = value
end
const GL11_GL_SRC1_RGBValue = Ref{Any}(nothing)
const GL11_GL_SRC1_RGBSet = Ref(false)
function staticGet_GL_SRC1_RGB(::Type{GL11})
    if !GL11_GL_SRC1_RGBSet[]
        GL11_GL_SRC1_RGBSet[] = true
        GL11_GL_SRC1_RGBValue[] = (34177 % Int32)
    end
    GL11_GL_SRC1_RGBValue[]
end
function staticSet_GL_SRC1_RGB(::Type{GL11}, value)
    GL11_GL_SRC1_RGBSet[] = true
    GL11_GL_SRC1_RGBValue[] = value
end
const GL11_GL_SRC2_ALPHAValue = Ref{Any}(nothing)
const GL11_GL_SRC2_ALPHASet = Ref(false)
function staticGet_GL_SRC2_ALPHA(::Type{GL11})
    if !GL11_GL_SRC2_ALPHASet[]
        GL11_GL_SRC2_ALPHASet[] = true
        GL11_GL_SRC2_ALPHAValue[] = (34186 % Int32)
    end
    GL11_GL_SRC2_ALPHAValue[]
end
function staticSet_GL_SRC2_ALPHA(::Type{GL11}, value)
    GL11_GL_SRC2_ALPHASet[] = true
    GL11_GL_SRC2_ALPHAValue[] = value
end
const GL11_GL_SRC2_RGBValue = Ref{Any}(nothing)
const GL11_GL_SRC2_RGBSet = Ref(false)
function staticGet_GL_SRC2_RGB(::Type{GL11})
    if !GL11_GL_SRC2_RGBSet[]
        GL11_GL_SRC2_RGBSet[] = true
        GL11_GL_SRC2_RGBValue[] = (34178 % Int32)
    end
    GL11_GL_SRC2_RGBValue[]
end
function staticSet_GL_SRC2_RGB(::Type{GL11}, value)
    GL11_GL_SRC2_RGBSet[] = true
    GL11_GL_SRC2_RGBValue[] = value
end
const GL11_GL_STATIC_DRAWValue = Ref{Any}(nothing)
const GL11_GL_STATIC_DRAWSet = Ref(false)
function staticGet_GL_STATIC_DRAW(::Type{GL11})
    if !GL11_GL_STATIC_DRAWSet[]
        GL11_GL_STATIC_DRAWSet[] = true
        GL11_GL_STATIC_DRAWValue[] = (35044 % Int32)
    end
    GL11_GL_STATIC_DRAWValue[]
end
function staticSet_GL_STATIC_DRAW(::Type{GL11}, value)
    GL11_GL_STATIC_DRAWSet[] = true
    GL11_GL_STATIC_DRAWValue[] = value
end
const GL11_GL_STENCIL_CLEAR_VALUEValue = Ref{Any}(nothing)
const GL11_GL_STENCIL_CLEAR_VALUESet = Ref(false)
function staticGet_GL_STENCIL_CLEAR_VALUE(::Type{GL11})
    if !GL11_GL_STENCIL_CLEAR_VALUESet[]
        GL11_GL_STENCIL_CLEAR_VALUESet[] = true
        GL11_GL_STENCIL_CLEAR_VALUEValue[] = (2961 % Int32)
    end
    GL11_GL_STENCIL_CLEAR_VALUEValue[]
end
function staticSet_GL_STENCIL_CLEAR_VALUE(::Type{GL11}, value)
    GL11_GL_STENCIL_CLEAR_VALUESet[] = true
    GL11_GL_STENCIL_CLEAR_VALUEValue[] = value
end
const GL11_GL_STENCIL_FAILValue = Ref{Any}(nothing)
const GL11_GL_STENCIL_FAILSet = Ref(false)
function staticGet_GL_STENCIL_FAIL(::Type{GL11})
    if !GL11_GL_STENCIL_FAILSet[]
        GL11_GL_STENCIL_FAILSet[] = true
        GL11_GL_STENCIL_FAILValue[] = (2964 % Int32)
    end
    GL11_GL_STENCIL_FAILValue[]
end
function staticSet_GL_STENCIL_FAIL(::Type{GL11}, value)
    GL11_GL_STENCIL_FAILSet[] = true
    GL11_GL_STENCIL_FAILValue[] = value
end
const GL11_GL_STENCIL_FUNCValue = Ref{Any}(nothing)
const GL11_GL_STENCIL_FUNCSet = Ref(false)
function staticGet_GL_STENCIL_FUNC(::Type{GL11})
    if !GL11_GL_STENCIL_FUNCSet[]
        GL11_GL_STENCIL_FUNCSet[] = true
        GL11_GL_STENCIL_FUNCValue[] = (2962 % Int32)
    end
    GL11_GL_STENCIL_FUNCValue[]
end
function staticSet_GL_STENCIL_FUNC(::Type{GL11}, value)
    GL11_GL_STENCIL_FUNCSet[] = true
    GL11_GL_STENCIL_FUNCValue[] = value
end
const GL11_GL_STENCIL_PASS_DEPTH_FAILValue = Ref{Any}(nothing)
const GL11_GL_STENCIL_PASS_DEPTH_FAILSet = Ref(false)
function staticGet_GL_STENCIL_PASS_DEPTH_FAIL(::Type{GL11})
    if !GL11_GL_STENCIL_PASS_DEPTH_FAILSet[]
        GL11_GL_STENCIL_PASS_DEPTH_FAILSet[] = true
        GL11_GL_STENCIL_PASS_DEPTH_FAILValue[] = (2965 % Int32)
    end
    GL11_GL_STENCIL_PASS_DEPTH_FAILValue[]
end
function staticSet_GL_STENCIL_PASS_DEPTH_FAIL(::Type{GL11}, value)
    GL11_GL_STENCIL_PASS_DEPTH_FAILSet[] = true
    GL11_GL_STENCIL_PASS_DEPTH_FAILValue[] = value
end
const GL11_GL_STENCIL_PASS_DEPTH_PASSValue = Ref{Any}(nothing)
const GL11_GL_STENCIL_PASS_DEPTH_PASSSet = Ref(false)
function staticGet_GL_STENCIL_PASS_DEPTH_PASS(::Type{GL11})
    if !GL11_GL_STENCIL_PASS_DEPTH_PASSSet[]
        GL11_GL_STENCIL_PASS_DEPTH_PASSSet[] = true
        GL11_GL_STENCIL_PASS_DEPTH_PASSValue[] = (2966 % Int32)
    end
    GL11_GL_STENCIL_PASS_DEPTH_PASSValue[]
end
function staticSet_GL_STENCIL_PASS_DEPTH_PASS(::Type{GL11}, value)
    GL11_GL_STENCIL_PASS_DEPTH_PASSSet[] = true
    GL11_GL_STENCIL_PASS_DEPTH_PASSValue[] = value
end
const GL11_GL_STENCIL_REFValue = Ref{Any}(nothing)
const GL11_GL_STENCIL_REFSet = Ref(false)
function staticGet_GL_STENCIL_REF(::Type{GL11})
    if !GL11_GL_STENCIL_REFSet[]
        GL11_GL_STENCIL_REFSet[] = true
        GL11_GL_STENCIL_REFValue[] = (2967 % Int32)
    end
    GL11_GL_STENCIL_REFValue[]
end
function staticSet_GL_STENCIL_REF(::Type{GL11}, value)
    GL11_GL_STENCIL_REFSet[] = true
    GL11_GL_STENCIL_REFValue[] = value
end
const GL11_GL_STENCIL_VALUE_MASKValue = Ref{Any}(nothing)
const GL11_GL_STENCIL_VALUE_MASKSet = Ref(false)
function staticGet_GL_STENCIL_VALUE_MASK(::Type{GL11})
    if !GL11_GL_STENCIL_VALUE_MASKSet[]
        GL11_GL_STENCIL_VALUE_MASKSet[] = true
        GL11_GL_STENCIL_VALUE_MASKValue[] = (2963 % Int32)
    end
    GL11_GL_STENCIL_VALUE_MASKValue[]
end
function staticSet_GL_STENCIL_VALUE_MASK(::Type{GL11}, value)
    GL11_GL_STENCIL_VALUE_MASKSet[] = true
    GL11_GL_STENCIL_VALUE_MASKValue[] = value
end
const GL11_GL_STENCIL_WRITEMASKValue = Ref{Any}(nothing)
const GL11_GL_STENCIL_WRITEMASKSet = Ref(false)
function staticGet_GL_STENCIL_WRITEMASK(::Type{GL11})
    if !GL11_GL_STENCIL_WRITEMASKSet[]
        GL11_GL_STENCIL_WRITEMASKSet[] = true
        GL11_GL_STENCIL_WRITEMASKValue[] = (2968 % Int32)
    end
    GL11_GL_STENCIL_WRITEMASKValue[]
end
function staticSet_GL_STENCIL_WRITEMASK(::Type{GL11}, value)
    GL11_GL_STENCIL_WRITEMASKSet[] = true
    GL11_GL_STENCIL_WRITEMASKValue[] = value
end
const GL11_GL_SUBTRACTValue = Ref{Any}(nothing)
const GL11_GL_SUBTRACTSet = Ref(false)
function staticGet_GL_SUBTRACT(::Type{GL11})
    if !GL11_GL_SUBTRACTSet[]
        GL11_GL_SUBTRACTSet[] = true
        GL11_GL_SUBTRACTValue[] = (34023 % Int32)
    end
    GL11_GL_SUBTRACTValue[]
end
function staticSet_GL_SUBTRACT(::Type{GL11}, value)
    GL11_GL_SUBTRACTSet[] = true
    GL11_GL_SUBTRACTValue[] = value
end
const GL11_GL_TEXTURE_BINDING_2DValue = Ref{Any}(nothing)
const GL11_GL_TEXTURE_BINDING_2DSet = Ref(false)
function staticGet_GL_TEXTURE_BINDING_2D(::Type{GL11})
    if !GL11_GL_TEXTURE_BINDING_2DSet[]
        GL11_GL_TEXTURE_BINDING_2DSet[] = true
        GL11_GL_TEXTURE_BINDING_2DValue[] = (32873 % Int32)
    end
    GL11_GL_TEXTURE_BINDING_2DValue[]
end
function staticSet_GL_TEXTURE_BINDING_2D(::Type{GL11}, value)
    GL11_GL_TEXTURE_BINDING_2DSet[] = true
    GL11_GL_TEXTURE_BINDING_2DValue[] = value
end
const GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGValue = Ref{Any}(nothing)
const GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGSet = Ref(false)
function staticGet_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING(::Type{GL11})
    if !GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGSet[]
        GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGSet[] = true
        GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGValue[] = (34970 % Int32)
    end
    GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGValue[]
end
function staticSet_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING(::Type{GL11}, value)
    GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGSet[] = true
    GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGValue[] = value
end
const GL11_GL_TEXTURE_COORD_ARRAY_POINTERValue = Ref{Any}(nothing)
const GL11_GL_TEXTURE_COORD_ARRAY_POINTERSet = Ref(false)
function staticGet_GL_TEXTURE_COORD_ARRAY_POINTER(::Type{GL11})
    if !GL11_GL_TEXTURE_COORD_ARRAY_POINTERSet[]
        GL11_GL_TEXTURE_COORD_ARRAY_POINTERSet[] = true
        GL11_GL_TEXTURE_COORD_ARRAY_POINTERValue[] = (32914 % Int32)
    end
    GL11_GL_TEXTURE_COORD_ARRAY_POINTERValue[]
end
function staticSet_GL_TEXTURE_COORD_ARRAY_POINTER(::Type{GL11}, value)
    GL11_GL_TEXTURE_COORD_ARRAY_POINTERSet[] = true
    GL11_GL_TEXTURE_COORD_ARRAY_POINTERValue[] = value
end
const GL11_GL_TEXTURE_COORD_ARRAY_SIZEValue = Ref{Any}(nothing)
const GL11_GL_TEXTURE_COORD_ARRAY_SIZESet = Ref(false)
function staticGet_GL_TEXTURE_COORD_ARRAY_SIZE(::Type{GL11})
    if !GL11_GL_TEXTURE_COORD_ARRAY_SIZESet[]
        GL11_GL_TEXTURE_COORD_ARRAY_SIZESet[] = true
        GL11_GL_TEXTURE_COORD_ARRAY_SIZEValue[] = (32904 % Int32)
    end
    GL11_GL_TEXTURE_COORD_ARRAY_SIZEValue[]
end
function staticSet_GL_TEXTURE_COORD_ARRAY_SIZE(::Type{GL11}, value)
    GL11_GL_TEXTURE_COORD_ARRAY_SIZESet[] = true
    GL11_GL_TEXTURE_COORD_ARRAY_SIZEValue[] = value
end
const GL11_GL_TEXTURE_COORD_ARRAY_STRIDEValue = Ref{Any}(nothing)
const GL11_GL_TEXTURE_COORD_ARRAY_STRIDESet = Ref(false)
function staticGet_GL_TEXTURE_COORD_ARRAY_STRIDE(::Type{GL11})
    if !GL11_GL_TEXTURE_COORD_ARRAY_STRIDESet[]
        GL11_GL_TEXTURE_COORD_ARRAY_STRIDESet[] = true
        GL11_GL_TEXTURE_COORD_ARRAY_STRIDEValue[] = (32906 % Int32)
    end
    GL11_GL_TEXTURE_COORD_ARRAY_STRIDEValue[]
end
function staticSet_GL_TEXTURE_COORD_ARRAY_STRIDE(::Type{GL11}, value)
    GL11_GL_TEXTURE_COORD_ARRAY_STRIDESet[] = true
    GL11_GL_TEXTURE_COORD_ARRAY_STRIDEValue[] = value
end
const GL11_GL_TEXTURE_COORD_ARRAY_TYPEValue = Ref{Any}(nothing)
const GL11_GL_TEXTURE_COORD_ARRAY_TYPESet = Ref(false)
function staticGet_GL_TEXTURE_COORD_ARRAY_TYPE(::Type{GL11})
    if !GL11_GL_TEXTURE_COORD_ARRAY_TYPESet[]
        GL11_GL_TEXTURE_COORD_ARRAY_TYPESet[] = true
        GL11_GL_TEXTURE_COORD_ARRAY_TYPEValue[] = (32905 % Int32)
    end
    GL11_GL_TEXTURE_COORD_ARRAY_TYPEValue[]
end
function staticSet_GL_TEXTURE_COORD_ARRAY_TYPE(::Type{GL11}, value)
    GL11_GL_TEXTURE_COORD_ARRAY_TYPESet[] = true
    GL11_GL_TEXTURE_COORD_ARRAY_TYPEValue[] = value
end
const GL11_GL_TEXTURE_MATRIXValue = Ref{Any}(nothing)
const GL11_GL_TEXTURE_MATRIXSet = Ref(false)
function staticGet_GL_TEXTURE_MATRIX(::Type{GL11})
    if !GL11_GL_TEXTURE_MATRIXSet[]
        GL11_GL_TEXTURE_MATRIXSet[] = true
        GL11_GL_TEXTURE_MATRIXValue[] = (2984 % Int32)
    end
    GL11_GL_TEXTURE_MATRIXValue[]
end
function staticSet_GL_TEXTURE_MATRIX(::Type{GL11}, value)
    GL11_GL_TEXTURE_MATRIXSet[] = true
    GL11_GL_TEXTURE_MATRIXValue[] = value
end
const GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESValue = Ref{Any}(nothing)
const GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESSet = Ref(false)
function staticGet_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES(::Type{GL11})
    if !GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESSet[]
        GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESSet[] = true
        GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESValue[] = (35215 % Int32)
    end
    GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESValue[]
end
function staticSet_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES(::Type{GL11}, value)
    GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESSet[] = true
    GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESValue[] = value
end
const GL11_GL_TEXTURE_STACK_DEPTHValue = Ref{Any}(nothing)
const GL11_GL_TEXTURE_STACK_DEPTHSet = Ref(false)
function staticGet_GL_TEXTURE_STACK_DEPTH(::Type{GL11})
    if !GL11_GL_TEXTURE_STACK_DEPTHSet[]
        GL11_GL_TEXTURE_STACK_DEPTHSet[] = true
        GL11_GL_TEXTURE_STACK_DEPTHValue[] = (2981 % Int32)
    end
    GL11_GL_TEXTURE_STACK_DEPTHValue[]
end
function staticSet_GL_TEXTURE_STACK_DEPTH(::Type{GL11}, value)
    GL11_GL_TEXTURE_STACK_DEPTHSet[] = true
    GL11_GL_TEXTURE_STACK_DEPTHValue[] = value
end
const GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGValue = Ref{Any}(nothing)
const GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGSet = Ref(false)
function staticGet_GL_VERTEX_ARRAY_BUFFER_BINDING(::Type{GL11})
    if !GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGSet[]
        GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGSet[] = true
        GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGValue[] = (34966 % Int32)
    end
    GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGValue[]
end
function staticSet_GL_VERTEX_ARRAY_BUFFER_BINDING(::Type{GL11}, value)
    GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGSet[] = true
    GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGValue[] = value
end
const GL11_GL_VERTEX_ARRAY_POINTERValue = Ref{Any}(nothing)
const GL11_GL_VERTEX_ARRAY_POINTERSet = Ref(false)
function staticGet_GL_VERTEX_ARRAY_POINTER(::Type{GL11})
    if !GL11_GL_VERTEX_ARRAY_POINTERSet[]
        GL11_GL_VERTEX_ARRAY_POINTERSet[] = true
        GL11_GL_VERTEX_ARRAY_POINTERValue[] = (32910 % Int32)
    end
    GL11_GL_VERTEX_ARRAY_POINTERValue[]
end
function staticSet_GL_VERTEX_ARRAY_POINTER(::Type{GL11}, value)
    GL11_GL_VERTEX_ARRAY_POINTERSet[] = true
    GL11_GL_VERTEX_ARRAY_POINTERValue[] = value
end
const GL11_GL_VERTEX_ARRAY_SIZEValue = Ref{Any}(nothing)
const GL11_GL_VERTEX_ARRAY_SIZESet = Ref(false)
function staticGet_GL_VERTEX_ARRAY_SIZE(::Type{GL11})
    if !GL11_GL_VERTEX_ARRAY_SIZESet[]
        GL11_GL_VERTEX_ARRAY_SIZESet[] = true
        GL11_GL_VERTEX_ARRAY_SIZEValue[] = (32890 % Int32)
    end
    GL11_GL_VERTEX_ARRAY_SIZEValue[]
end
function staticSet_GL_VERTEX_ARRAY_SIZE(::Type{GL11}, value)
    GL11_GL_VERTEX_ARRAY_SIZESet[] = true
    GL11_GL_VERTEX_ARRAY_SIZEValue[] = value
end
const GL11_GL_VERTEX_ARRAY_STRIDEValue = Ref{Any}(nothing)
const GL11_GL_VERTEX_ARRAY_STRIDESet = Ref(false)
function staticGet_GL_VERTEX_ARRAY_STRIDE(::Type{GL11})
    if !GL11_GL_VERTEX_ARRAY_STRIDESet[]
        GL11_GL_VERTEX_ARRAY_STRIDESet[] = true
        GL11_GL_VERTEX_ARRAY_STRIDEValue[] = (32892 % Int32)
    end
    GL11_GL_VERTEX_ARRAY_STRIDEValue[]
end
function staticSet_GL_VERTEX_ARRAY_STRIDE(::Type{GL11}, value)
    GL11_GL_VERTEX_ARRAY_STRIDESet[] = true
    GL11_GL_VERTEX_ARRAY_STRIDEValue[] = value
end
const GL11_GL_VERTEX_ARRAY_TYPEValue = Ref{Any}(nothing)
const GL11_GL_VERTEX_ARRAY_TYPESet = Ref(false)
function staticGet_GL_VERTEX_ARRAY_TYPE(::Type{GL11})
    if !GL11_GL_VERTEX_ARRAY_TYPESet[]
        GL11_GL_VERTEX_ARRAY_TYPESet[] = true
        GL11_GL_VERTEX_ARRAY_TYPEValue[] = (32891 % Int32)
    end
    GL11_GL_VERTEX_ARRAY_TYPEValue[]
end
function staticSet_GL_VERTEX_ARRAY_TYPE(::Type{GL11}, value)
    GL11_GL_VERTEX_ARRAY_TYPESet[] = true
    GL11_GL_VERTEX_ARRAY_TYPEValue[] = value
end
const GL11_GL_VIEWPORTValue = Ref{Any}(nothing)
const GL11_GL_VIEWPORTSet = Ref(false)
function staticGet_GL_VIEWPORT(::Type{GL11})
    if !GL11_GL_VIEWPORTSet[]
        GL11_GL_VIEWPORTSet[] = true
        GL11_GL_VIEWPORTValue[] = (2978 % Int32)
    end
    GL11_GL_VIEWPORTValue[]
end
function staticSet_GL_VIEWPORT(::Type{GL11}, value)
    GL11_GL_VIEWPORTSet[] = true
    GL11_GL_VIEWPORTValue[] = value
end
const GL11_GL_WRITE_ONLYValue = Ref{Any}(nothing)
const GL11_GL_WRITE_ONLYSet = Ref(false)
function staticGet_GL_WRITE_ONLY(::Type{GL11})
    if !GL11_GL_WRITE_ONLYSet[]
        GL11_GL_WRITE_ONLYSet[] = true
        GL11_GL_WRITE_ONLYValue[] = (35001 % Int32)
    end
    GL11_GL_WRITE_ONLYValue[]
end
function staticSet_GL_WRITE_ONLY(::Type{GL11}, value)
    GL11_GL_WRITE_ONLYSet[] = true
    GL11_GL_WRITE_ONLYValue[] = value
end

