package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
public class MinLengthFacet extends DataTypeWithValueConstraintFacet {
    private static final long serialVersionUID = 1;
    public final int minLength;

    public MinLengthFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, int i10, boolean z10) throws DatatypeException {
        super(str, str2, xSDatatypeImpl, XSDatatype.FACET_MINLENGTH, z10);
        this.minLength = i10;
        DataTypeWithFacet facetObject = xSDatatypeImpl.getFacetObject(XSDatatype.FACET_MINLENGTH);
        if (facetObject != null && ((MinLengthFacet) facetObject).minLength > i10) {
            throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_LOOSENED_FACET, XSDatatype.FACET_MINLENGTH, facetObject.displayName()));
        }
    }

    public MinLengthFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, TypeIncubator typeIncubator) throws DatatypeException {
        this(str, str2, xSDatatypeImpl, typeIncubator.getNonNegativeInteger(XSDatatype.FACET_MINLENGTH), typeIncubator.isFixed(XSDatatype.FACET_MINLENGTH));
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        Object obj_createValue = this.baseType._createValue(str, validationContext);
        if (obj_createValue == null || ((Discrete) this.concreteType).countLength(obj_createValue) < this.minLength) {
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
        if (iCountLength < this.minLength) {
            throw new DatatypeException(-1, XSDatatypeImpl.localize(XSDatatypeImpl.ERR_MINLENGTH, new Integer(iCountLength), new Integer(this.minLength)));
        }
    }
}
