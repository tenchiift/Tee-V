package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
public class MaxLengthFacet extends DataTypeWithValueConstraintFacet {
    private static final long serialVersionUID = 1;
    public final int maxLength;

    public MaxLengthFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, int i10, boolean z10) throws DatatypeException {
        super(str, str2, xSDatatypeImpl, XSDatatype.FACET_MAXLENGTH, z10);
        this.maxLength = i10;
        DataTypeWithFacet facetObject = xSDatatypeImpl.getFacetObject(XSDatatype.FACET_MAXLENGTH);
        if (facetObject != null && ((MaxLengthFacet) facetObject).maxLength < i10) {
            throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_LOOSENED_FACET, XSDatatype.FACET_MAXLENGTH, facetObject.displayName()));
        }
    }

    public MaxLengthFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, TypeIncubator typeIncubator) throws DatatypeException {
        this(str, str2, xSDatatypeImpl, typeIncubator.getNonNegativeInteger(XSDatatype.FACET_MAXLENGTH), typeIncubator.isFixed(XSDatatype.FACET_MAXLENGTH));
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        Object obj_createValue = this.baseType._createValue(str, validationContext);
        if (obj_createValue == null || ((Discrete) this.concreteType).countLength(obj_createValue) > this.maxLength) {
            return null;
        }
        return obj_createValue;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.DataTypeWithFacet
    public void diagnoseByFacet(String str, ValidationContext validationContext) throws DatatypeException {
        Object obj_createValue = this.concreteType._createValue(str, validationContext);
        if (obj_createValue == null) {
            throw new IllegalStateException();
        }
        int iCountLength = ((Discrete) this.concreteType).countLength(obj_createValue);
        if (iCountLength > this.maxLength) {
            throw new DatatypeException(-1, XSDatatypeImpl.localize(XSDatatypeImpl.ERR_MAXLENGTH, new Integer(iCountLength), new Integer(this.maxLength)));
        }
    }
}
