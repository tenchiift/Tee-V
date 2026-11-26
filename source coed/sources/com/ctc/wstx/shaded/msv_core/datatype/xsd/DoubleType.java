package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv_core.datatype.SerializationContext;

/* JADX INFO: loaded from: classes.dex */
public class DoubleType extends FloatingNumberType {
    private static final long serialVersionUID = 1;
    public static final DoubleType theInstance = new DoubleType();

    private DoubleType() {
        super("double");
    }

    public static Double load(String str) {
        try {
            if (str.equals("NaN")) {
                return new Double(Double.NaN);
            }
            if (str.equals("INF")) {
                return new Double(Double.POSITIVE_INFINITY);
            }
            if (str.equals("-INF")) {
                return new Double(Double.NEGATIVE_INFINITY);
            }
            if (str.length() != 0 && FloatingNumberType.isDigitOrPeriodOrSign(str.charAt(0)) && FloatingNumberType.isDigitOrPeriodOrSign(str.charAt(str.length() - 1))) {
                return Double.valueOf(str);
            }
            return null;
        } catch (NumberFormatException unused) {
        }
    }

    public static String save(Double d10) {
        double dDoubleValue = d10.doubleValue();
        if (Double.isNaN(dDoubleValue)) {
            return "NaN";
        }
        if (dDoubleValue == Double.POSITIVE_INFINITY) {
            return "INF";
        }
        return dDoubleValue == Double.NEGATIVE_INFINITY ? "-INF" : d10.toString();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        return load(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public String convertToLexicalValue(Object obj, SerializationContext serializationContext) {
        if (obj instanceof Double) {
            return save((Double) obj);
        }
        throw new IllegalArgumentException();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final XSDatatype getBaseType() {
        return SimpleURType.theInstance;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public Class getJavaObjectType() {
        return Double.class;
    }
}
