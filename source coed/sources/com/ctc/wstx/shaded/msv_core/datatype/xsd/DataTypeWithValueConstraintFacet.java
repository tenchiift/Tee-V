package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
abstract class DataTypeWithValueConstraintFacet extends DataTypeWithFacet {
    private static final long serialVersionUID = 2497055158497151572L;

    public DataTypeWithValueConstraintFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, String str3, boolean z10) throws DatatypeException {
        super(str, str2, xSDatatypeImpl, str3, z10);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public final boolean checkFormat(String str, ValidationContext validationContext) {
        return _createValue(str, validationContext) != null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.DataTypeWithFacet, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public final boolean needValueCheck() {
        return true;
    }
}
