package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
public class TotalDigitsFacet extends DataTypeWithLexicalConstraintFacet {
    private static final long serialVersionUID = 1;
    public final int precision;

    public TotalDigitsFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, int i10, boolean z10) throws DatatypeException {
        super(str, str2, xSDatatypeImpl, XSDatatype.FACET_TOTALDIGITS, z10);
        this.precision = i10;
        DataTypeWithFacet facetObject = xSDatatypeImpl.getFacetObject(XSDatatype.FACET_TOTALDIGITS);
        if (facetObject != null && ((TotalDigitsFacet) facetObject).precision < i10) {
            throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_LOOSENED_FACET, XSDatatype.FACET_TOTALDIGITS, facetObject.displayName()));
        }
    }

    public static int countPrecision(String str) {
        int length = str.length();
        int i10 = 0;
        int i11 = 0;
        boolean z10 = true;
        boolean z11 = false;
        for (int i12 = 0; i12 < length; i12++) {
            char cCharAt = str.charAt(i12);
            if (cCharAt == '.') {
                z10 = false;
                z11 = true;
            }
            if (!z10) {
                i11 = (z11 && cCharAt == '0') ? i11 + 1 : 0;
                if ('0' <= cCharAt && cCharAt <= '9') {
                    i10++;
                }
            } else if ('1' <= cCharAt && cCharAt <= '9') {
                i10++;
                z10 = false;
            }
        }
        return i10 - i11;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.DataTypeWithLexicalConstraintFacet
    public boolean checkLexicalConstraint(String str) {
        return countPrecision(str) <= this.precision;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.DataTypeWithFacet
    public void diagnoseByFacet(String str, ValidationContext validationContext) throws DatatypeException {
        int iCountPrecision = countPrecision(str);
        if (iCountPrecision > this.precision) {
            throw new DatatypeException(-1, XSDatatypeImpl.localize(XSDatatypeImpl.ERR_TOO_MUCH_PRECISION, new Integer(iCountPrecision), new Integer(this.precision)));
        }
    }
}
