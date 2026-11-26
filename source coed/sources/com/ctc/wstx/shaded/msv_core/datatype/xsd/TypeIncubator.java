package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import androidx.appcompat.app.q;
import androidx.appcompat.app.t;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.huawei.hms.framework.common.NetworkUtil;
import java.io.PrintStream;
import java.math.BigInteger;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class TypeIncubator {
    private static final String[][] exclusiveFacetPairs = {new String[]{XSDatatype.FACET_LENGTH, XSDatatype.FACET_MINLENGTH}, new String[]{XSDatatype.FACET_LENGTH, XSDatatype.FACET_MAXLENGTH}, new String[]{XSDatatype.FACET_MAXINCLUSIVE, XSDatatype.FACET_MAXEXCLUSIVE}, new String[]{XSDatatype.FACET_MININCLUSIVE, XSDatatype.FACET_MINEXCLUSIVE}};
    private final XSDatatypeImpl baseType;
    private final Map impl = new HashMap();

    public static class FacetInfo {
        public boolean fixed;
        public Object value;

        public FacetInfo(Object obj, boolean z10) {
            this.value = obj;
            this.fixed = z10;
        }
    }

    public TypeIncubator(XSDatatype xSDatatype) {
        this.baseType = (XSDatatypeImpl) xSDatatype;
        if (xSDatatype == null) {
            throw new IllegalArgumentException();
        }
    }

    private static void checkRangeConsistency(XSDatatypeImpl xSDatatypeImpl, String str, String str2) throws DatatypeException {
        DataTypeWithFacet facetObject = xSDatatypeImpl.getFacetObject(str);
        DataTypeWithFacet facetObject2 = xSDatatypeImpl.getFacetObject(str2);
        if (facetObject != null && facetObject2 != null && ((Comparator) facetObject.getConcreteType()).compare(((RangeFacet) facetObject).limitValue, ((RangeFacet) facetObject2).limitValue) == 1) {
            throw reportFacetInconsistency(xSDatatypeImpl.displayName(), facetObject, str, facetObject2, str2);
        }
    }

    private boolean contains(String str) {
        return this.impl.containsKey(str);
    }

    private static boolean isRepeatable(String str) {
        return str.equals(XSDatatype.FACET_ENUMERATION) || str.equals(XSDatatype.FACET_PATTERN);
    }

    private static boolean isValueFacet(String str) {
        return str.equals(XSDatatype.FACET_ENUMERATION) || str.equals(XSDatatype.FACET_MAXEXCLUSIVE) || str.equals(XSDatatype.FACET_MINEXCLUSIVE) || str.equals(XSDatatype.FACET_MAXINCLUSIVE) || str.equals(XSDatatype.FACET_MININCLUSIVE);
    }

    private static DatatypeException reportFacetInconsistency(String str, DataTypeWithFacet dataTypeWithFacet, String str2, DataTypeWithFacet dataTypeWithFacet2, String str3) {
        String name = dataTypeWithFacet.getName();
        String name2 = dataTypeWithFacet2.getName();
        if (name.equals(name2)) {
            return new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_INCONSISTENT_FACETS_1, str2, str3));
        }
        if (name.equals(str)) {
            return new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_INCONSISTENT_FACETS_2, str2, dataTypeWithFacet2.displayName(), str3));
        }
        if (name2.equals(str)) {
            return new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_INCONSISTENT_FACETS_2, str3, dataTypeWithFacet.displayName(), str2));
        }
        throw new IllegalStateException();
    }

    public void add(String str, String str2, boolean z10, ValidationContext validationContext) throws DatatypeException {
        addFacet(str, str2, z10, validationContext);
    }

    public void addFacet(String str, String str2, boolean z10, ValidationContext validationContext) throws DatatypeException {
        Object obj;
        FacetInfo facetInfo;
        XSDatatypeImpl xSDatatypeImpl = this.baseType;
        if (xSDatatypeImpl instanceof ErrorType) {
            return;
        }
        int iIsFacetApplicable = xSDatatypeImpl.isFacetApplicable(str);
        if (iIsFacetApplicable == -2) {
            throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_NOT_APPLICABLE_FACET, str));
        }
        if (iIsFacetApplicable != -1) {
            if (iIsFacetApplicable != 0) {
                throw new Error();
            }
            if (isValueFacet(str)) {
                Object objCreateValue = this.baseType.createValue(str2, validationContext);
                if (objCreateValue == null) {
                    obj = str2;
                    throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_INVALID_VALUE_FOR_THIS_TYPE, str2, this.baseType.displayName()));
                }
                obj = str2;
                obj = objCreateValue;
            }
            obj = str2;
            if (!isRepeatable(str)) {
                if (this.impl.containsKey(str)) {
                    throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_DUPLICATE_FACET, str));
                }
                this.impl.put(str, new FacetInfo(obj, z10));
                return;
            }
            if (this.impl.containsKey(str)) {
                facetInfo = (FacetInfo) this.impl.get(str);
            } else {
                Map map = this.impl;
                FacetInfo facetInfo2 = new FacetInfo(new Vector(), z10);
                map.put(str, facetInfo2);
                facetInfo = facetInfo2;
            }
            ((Vector) facetInfo.value).add(obj);
            facetInfo.fixed |= z10;
        }
    }

    public XSDatatypeImpl derive(String str) throws DatatypeException {
        return derive("", str);
    }

    public XSDatatypeImpl derive(String str, String str2) throws DatatypeException {
        String str3;
        String str4;
        XSDatatypeImpl enumerationFacet;
        XSDatatypeImpl xSDatatypeImpl = this.baseType;
        if (xSDatatypeImpl instanceof ErrorType) {
            return xSDatatypeImpl;
        }
        if (xSDatatypeImpl.isFinal(1)) {
            throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_INVALID_BASE_TYPE, this.baseType.displayName()));
        }
        if (isEmpty()) {
            return (str == null && str2 == null) ? this.baseType : new FinalComponent(str, str2, this.baseType, 0);
        }
        XSDatatypeImpl xSDatatypeImpl2 = this.baseType;
        int i10 = 0;
        while (true) {
            String[][] strArr = exclusiveFacetPairs;
            if (i10 >= strArr.length) {
                if (contains(XSDatatype.FACET_TOTALDIGITS)) {
                    TotalDigitsFacet totalDigitsFacet = new TotalDigitsFacet(str, str2, xSDatatypeImpl2, getPositiveInteger(XSDatatype.FACET_TOTALDIGITS), isFixed(XSDatatype.FACET_TOTALDIGITS));
                    str4 = str2;
                    str3 = str;
                    enumerationFacet = totalDigitsFacet;
                } else {
                    str3 = str;
                    str4 = str2;
                    enumerationFacet = xSDatatypeImpl2;
                }
                if (contains(XSDatatype.FACET_FRACTIONDIGITS)) {
                    enumerationFacet = new FractionDigitsFacet(str3, str4, enumerationFacet, getNonNegativeInteger(XSDatatype.FACET_FRACTIONDIGITS), isFixed(XSDatatype.FACET_FRACTIONDIGITS));
                }
                if (contains(XSDatatype.FACET_MININCLUSIVE)) {
                    enumerationFacet = new MinInclusiveFacet(str3, str4, enumerationFacet, getFacet(XSDatatype.FACET_MININCLUSIVE), isFixed(XSDatatype.FACET_MININCLUSIVE));
                }
                if (contains(XSDatatype.FACET_MAXINCLUSIVE)) {
                    enumerationFacet = new MaxInclusiveFacet(str3, str4, enumerationFacet, getFacet(XSDatatype.FACET_MAXINCLUSIVE), isFixed(XSDatatype.FACET_MAXINCLUSIVE));
                }
                if (contains(XSDatatype.FACET_MINEXCLUSIVE)) {
                    enumerationFacet = new MinExclusiveFacet(str3, str4, enumerationFacet, getFacet(XSDatatype.FACET_MINEXCLUSIVE), isFixed(XSDatatype.FACET_MINEXCLUSIVE));
                }
                if (contains(XSDatatype.FACET_MAXEXCLUSIVE)) {
                    enumerationFacet = new MaxExclusiveFacet(str3, str4, enumerationFacet, getFacet(XSDatatype.FACET_MAXEXCLUSIVE), isFixed(XSDatatype.FACET_MAXEXCLUSIVE));
                }
                if (contains(XSDatatype.FACET_LENGTH)) {
                    enumerationFacet = new LengthFacet(str3, str4, enumerationFacet, this);
                }
                if (contains(XSDatatype.FACET_MINLENGTH)) {
                    enumerationFacet = new MinLengthFacet(str3, str4, enumerationFacet, this);
                }
                if (contains(XSDatatype.FACET_MAXLENGTH)) {
                    enumerationFacet = new MaxLengthFacet(str3, str4, enumerationFacet, this);
                }
                if (contains(XSDatatype.FACET_WHITESPACE)) {
                    enumerationFacet = new WhiteSpaceFacet(str3, str4, enumerationFacet, this);
                }
                if (contains(XSDatatype.FACET_PATTERN)) {
                    enumerationFacet = new PatternFacet(str3, str4, enumerationFacet, this);
                }
                if (contains(XSDatatype.FACET_ENUMERATION)) {
                    enumerationFacet = new EnumerationFacet(str3, str4, enumerationFacet, getVector(XSDatatype.FACET_ENUMERATION), isFixed(XSDatatype.FACET_ENUMERATION));
                }
                DataTypeWithFacet facetObject = enumerationFacet.getFacetObject(XSDatatype.FACET_MAXLENGTH);
                DataTypeWithFacet facetObject2 = enumerationFacet.getFacetObject(XSDatatype.FACET_MINLENGTH);
                if (facetObject != null && facetObject2 != null && ((MaxLengthFacet) facetObject).maxLength < ((MinLengthFacet) facetObject2).minLength) {
                    throw reportFacetInconsistency(str4, facetObject, XSDatatype.FACET_MAXLENGTH, facetObject2, XSDatatype.FACET_MINLENGTH);
                }
                DataTypeWithFacet facetObject3 = enumerationFacet.getFacetObject(XSDatatype.FACET_FRACTIONDIGITS);
                DataTypeWithFacet facetObject4 = enumerationFacet.getFacetObject(XSDatatype.FACET_TOTALDIGITS);
                if (facetObject3 != null && facetObject4 != null && ((FractionDigitsFacet) facetObject3).scale > ((TotalDigitsFacet) facetObject4).precision) {
                    throw reportFacetInconsistency(str4, facetObject3, XSDatatype.FACET_FRACTIONDIGITS, facetObject4, XSDatatype.FACET_TOTALDIGITS);
                }
                checkRangeConsistency(enumerationFacet, XSDatatype.FACET_MININCLUSIVE, XSDatatype.FACET_MAXINCLUSIVE);
                checkRangeConsistency(enumerationFacet, XSDatatype.FACET_MINEXCLUSIVE, XSDatatype.FACET_MAXEXCLUSIVE);
                checkRangeConsistency(enumerationFacet, XSDatatype.FACET_MININCLUSIVE, XSDatatype.FACET_MAXEXCLUSIVE);
                checkRangeConsistency(enumerationFacet, XSDatatype.FACET_MINEXCLUSIVE, XSDatatype.FACET_MAXINCLUSIVE);
                return enumerationFacet;
            }
            if (contains(strArr[i10][0]) && contains(strArr[i10][1])) {
                String[] strArr2 = strArr[i10];
                throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_X_AND_Y_ARE_EXCLUSIVE, strArr2[0], strArr2[1]));
            }
            i10++;
        }
    }

    public void dump(PrintStream printStream) {
        for (String str : this.impl.keySet()) {
            FacetInfo facetInfo = (FacetInfo) this.impl.get(str);
            if (facetInfo.value instanceof Vector) {
                printStream.println(str + " :");
                Vector vector = (Vector) facetInfo.value;
                for (int i10 = 0; i10 < vector.size(); i10++) {
                    printStream.println("  " + vector.elementAt(i10));
                }
            } else {
                StringBuilder sbF = t.f(str, " : ");
                sbF.append(facetInfo.value);
                printStream.println(sbF.toString());
            }
        }
    }

    public Object getFacet(String str) {
        return ((FacetInfo) this.impl.get(str)).value;
    }

    public String getFacetNames() {
        Iterator it = this.impl.keySet().iterator();
        String string = "";
        while (it.hasNext()) {
            if (string.length() != 0) {
                string = string.concat(", ");
            }
            StringBuilder sbD = q.d(string);
            sbD.append((String) it.next());
            string = sbD.toString();
        }
        return string;
    }

    public int getNonNegativeInteger(String str) throws DatatypeException {
        try {
            int i10 = Integer.parseInt((String) getFacet(str));
            if (i10 >= 0) {
                return i10;
            }
        } catch (NumberFormatException unused) {
        }
        throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_FACET_MUST_BE_NON_NEGATIVE_INTEGER, str));
    }

    public int getPositiveInteger(String str) throws DatatypeException {
        try {
            try {
                int i10 = Integer.parseInt((String) getFacet(str));
                if (i10 > 0) {
                    return i10;
                }
            } catch (NumberFormatException unused) {
            }
        } catch (NumberFormatException unused2) {
            if (new BigInteger((String) getFacet(str)).signum() > 0) {
                return NetworkUtil.UNAVAILABLE;
            }
        }
        throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_FACET_MUST_BE_POSITIVE_INTEGER, str));
    }

    public Vector getVector(String str) {
        return (Vector) ((FacetInfo) this.impl.get(str)).value;
    }

    public boolean isEmpty() {
        return this.impl.isEmpty();
    }

    public boolean isFixed(String str) {
        return ((FacetInfo) this.impl.get(str)).fixed;
    }
}
