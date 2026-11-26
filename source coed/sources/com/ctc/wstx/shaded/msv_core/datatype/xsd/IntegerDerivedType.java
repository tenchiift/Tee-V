package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv_core.datatype.SerializationContext;

/* JADX INFO: loaded from: classes.dex */
abstract class IntegerDerivedType extends BuiltinAtomicType implements Comparator {
    private static final long serialVersionUID = -7353993842821534786L;
    private final XSDatatypeImpl baseFacets;

    public IntegerDerivedType(String str, XSDatatypeImpl xSDatatypeImpl) {
        super(str);
        this.baseFacets = xSDatatypeImpl;
    }

    public static XSDatatypeImpl createRangeFacet(XSDatatypeImpl xSDatatypeImpl, Number number, Number number2) {
        XSDatatypeImpl minInclusiveFacet;
        if (number != null) {
            try {
                minInclusiveFacet = new MinInclusiveFacet(null, null, xSDatatypeImpl, number, false);
            } catch (DatatypeException unused) {
                throw new InternalError();
            }
        } else {
            minInclusiveFacet = xSDatatypeImpl;
        }
        return number2 != null ? new MaxInclusiveFacet(null, null, minInclusiveFacet, number2, false) : minInclusiveFacet;
    }

    public static String removeOptionalPlus(String str) {
        if (str.length() <= 1 || str.charAt(0) != '+') {
            return str;
        }
        String strSubstring = str.substring(1);
        char cCharAt = strSubstring.charAt(0);
        if (('0' > cCharAt || cCharAt > '9') && '.' != cCharAt) {
            throw new NumberFormatException();
        }
        return strSubstring;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public final boolean checkFormat(String str, ValidationContext validationContext) {
        return _createValue(str, validationContext) != null;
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
        if ((obj instanceof Number) || (obj instanceof IntegerValueType)) {
            return obj.toString();
        }
        throw new IllegalArgumentException("invalid value type:" + obj.getClass().toString());
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public DataTypeWithFacet getFacetObject(String str) {
        return this.baseFacets.getFacetObject(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final int isFacetApplicable(String str) {
        if (str.equals(XSDatatype.FACET_TOTALDIGITS) || str.equals(XSDatatype.FACET_PATTERN) || str.equals(XSDatatype.FACET_WHITESPACE) || str.equals(XSDatatype.FACET_ENUMERATION) || str.equals(XSDatatype.FACET_MAXINCLUSIVE) || str.equals(XSDatatype.FACET_MININCLUSIVE) || str.equals(XSDatatype.FACET_MAXEXCLUSIVE) || str.equals(XSDatatype.FACET_MINEXCLUSIVE)) {
            return 0;
        }
        return str.equals(XSDatatype.FACET_FRACTIONDIGITS) ? -1 : -2;
    }
}
