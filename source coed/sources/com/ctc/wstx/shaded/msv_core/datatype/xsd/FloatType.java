package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv_core.datatype.SerializationContext;

/* JADX INFO: loaded from: classes.dex */
public class FloatType extends FloatingNumberType {
    private static final long serialVersionUID = 1;
    public static final FloatType theInstance = new FloatType();

    private FloatType() {
        super("float");
    }

    public static Float load(String str) {
        try {
            if (str.equals("NaN")) {
                return new Float(Float.NaN);
            }
            if (str.equals("INF")) {
                return new Float(Float.POSITIVE_INFINITY);
            }
            if (str.equals("-INF")) {
                return new Float(Float.NEGATIVE_INFINITY);
            }
            if (str.length() != 0 && FloatingNumberType.isDigitOrPeriodOrSign(str.charAt(0)) && FloatingNumberType.isDigitOrPeriodOrSign(str.charAt(str.length() - 1))) {
                return Float.valueOf(str);
            }
            return null;
        } catch (NumberFormatException unused) {
        }
    }

    public static String save(Float f10) {
        float fFloatValue = f10.floatValue();
        if (Float.isNaN(fFloatValue)) {
            return "NaN";
        }
        if (fFloatValue == Float.POSITIVE_INFINITY) {
            return "INF";
        }
        return fFloatValue == Float.NEGATIVE_INFINITY ? "-INF" : f10.toString();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        return load(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public String convertToLexicalValue(Object obj, SerializationContext serializationContext) {
        if (obj instanceof Float) {
            return save((Float) obj);
        }
        throw new IllegalArgumentException();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final XSDatatype getBaseType() {
        return SimpleURType.theInstance;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public Class getJavaObjectType() {
        return Float.class;
    }
}
