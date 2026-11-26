package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
public abstract class RangeFacet extends DataTypeWithValueConstraintFacet {
    private static final long serialVersionUID = 1;
    public final Object limitValue;

    public RangeFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, String str3, Object obj, boolean z10) throws DatatypeException {
        super(str, str2, xSDatatypeImpl, str3, z10);
        this.limitValue = obj;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public final Object _createValue(String str, ValidationContext validationContext) {
        Object obj_createValue = this.baseType._createValue(str, validationContext);
        if (obj_createValue != null && rangeCheck(((Comparator) this.concreteType).compare(this.limitValue, obj_createValue))) {
            return obj_createValue;
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.DataTypeWithFacet
    public void diagnoseByFacet(String str, ValidationContext validationContext) throws DatatypeException {
        if (_createValue(str, validationContext) == null) {
            throw new DatatypeException(-1, XSDatatypeImpl.localize(XSDatatypeImpl.ERR_OUT_OF_RANGE, this.facetName, this.limitValue));
        }
    }

    public abstract boolean rangeCheck(int i10);
}
