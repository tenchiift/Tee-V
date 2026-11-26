package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
abstract class DataTypeWithLexicalConstraintFacet extends DataTypeWithFacet {
    private static final long serialVersionUID = 6093401348890059498L;

    public DataTypeWithLexicalConstraintFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, String str3, boolean z10) throws DatatypeException {
        super(str, str2, xSDatatypeImpl, str3, z10);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public final Object _createValue(String str, ValidationContext validationContext) {
        Object obj_createValue = this.baseType._createValue(str, validationContext);
        if (obj_createValue == null || checkLexicalConstraint(str)) {
            return obj_createValue;
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public final boolean checkFormat(String str, ValidationContext validationContext) {
        if (this.baseType.checkFormat(str, validationContext)) {
            return checkLexicalConstraint(str);
        }
        return false;
    }

    public abstract boolean checkLexicalConstraint(String str);
}
