package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv_core.datatype.SerializationContext;
import java.math.BigDecimal;
import java.math.BigInteger;

/* JADX INFO: loaded from: classes.dex */
public class NumberType extends BuiltinAtomicType implements Comparator {
    private static final long serialVersionUID = 1;
    public static final NumberType theInstance = new NumberType();
    private static final BigInteger the10 = new BigInteger("10");

    private NumberType() {
        super("decimal");
    }

    public static BigDecimal load(String str) {
        try {
            if (str.length() == 0) {
                return null;
            }
            if (str.charAt(0) == '+') {
                str = str.substring(1);
            }
            BigDecimal bigDecimal = new BigDecimal(str);
            while (bigDecimal.scale() > 0) {
                BigInteger[] bigIntegerArrDivideAndRemainder = bigDecimal.unscaledValue().divideAndRemainder(the10);
                if (!bigIntegerArrDivideAndRemainder[1].equals(BigInteger.ZERO)) {
                    break;
                }
                bigDecimal = new BigDecimal(bigIntegerArrDivideAndRemainder[0], bigDecimal.scale() - 1);
            }
            return bigDecimal;
        } catch (NumberFormatException unused) {
            return null;
        }
    }

    public static String save(Object obj) {
        return ((BigDecimal) obj).toString();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        if (checkFormat(str, validationContext)) {
            return load(str);
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public boolean checkFormat(String str, ValidationContext validationContext) {
        int length = str.length();
        if (length == 0) {
            return false;
        }
        char cCharAt = str.charAt(0);
        int i10 = (cCharAt == '-' || cCharAt == '+') ? 1 : 0;
        boolean z10 = false;
        while (i10 < length) {
            int i11 = i10 + 1;
            char cCharAt2 = str.charAt(i10);
            if ('0' > cCharAt2 || cCharAt2 > '9') {
                if (cCharAt2 != '.') {
                    return false;
                }
                i10 = i11;
                break;
            }
            i10 = i11;
            z10 = true;
        }
        while (i10 < length) {
            int i12 = i10 + 1;
            char cCharAt3 = str.charAt(i10);
            if ('0' > cCharAt3 || cCharAt3 > '9') {
                return false;
            }
            i10 = i12;
            z10 = true;
        }
        return z10;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.Comparator
    public final int compare(Object obj, Object obj2) {
        int iCompareTo = ((Comparable) obj).compareTo(obj2);
        if (iCompareTo < 0) {
            return -1;
        }
        return iCompareTo > 0 ? 1 : 0;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public String convertToLexicalValue(Object obj, SerializationContext serializationContext) {
        if (obj instanceof BigDecimal) {
            return obj.toString();
        }
        throw new IllegalArgumentException();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final XSDatatype getBaseType() {
        return SimpleURType.theInstance;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public Class getJavaObjectType() {
        return BigDecimal.class;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final int isFacetApplicable(String str) {
        return (str.equals(XSDatatype.FACET_TOTALDIGITS) || str.equals(XSDatatype.FACET_FRACTIONDIGITS) || str.equals(XSDatatype.FACET_PATTERN) || str.equals(XSDatatype.FACET_ENUMERATION) || str.equals(XSDatatype.FACET_WHITESPACE) || str.equals(XSDatatype.FACET_MAXINCLUSIVE) || str.equals(XSDatatype.FACET_MININCLUSIVE) || str.equals(XSDatatype.FACET_MAXEXCLUSIVE) || str.equals(XSDatatype.FACET_MINEXCLUSIVE)) ? 0 : -2;
    }
}
