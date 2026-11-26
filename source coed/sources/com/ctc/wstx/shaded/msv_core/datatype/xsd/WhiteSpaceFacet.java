package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
public class WhiteSpaceFacet extends DataTypeWithFacet {
    private static final long serialVersionUID = 1;

    public WhiteSpaceFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, TypeIncubator typeIncubator) throws DatatypeException {
        this(str, str2, xSDatatypeImpl, WhiteSpaceProcessor.get((String) typeIncubator.getFacet(XSDatatype.FACET_WHITESPACE)), typeIncubator.isFixed(XSDatatype.FACET_WHITESPACE));
    }

    public WhiteSpaceFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, WhiteSpaceProcessor whiteSpaceProcessor, boolean z10) throws DatatypeException {
        super(str, str2, xSDatatypeImpl, XSDatatype.FACET_WHITESPACE, z10, whiteSpaceProcessor);
        if (xSDatatypeImpl.whiteSpace.tightness() > this.whiteSpace.tightness()) {
            XSDatatype facetObject = xSDatatypeImpl.getFacetObject(XSDatatype.FACET_WHITESPACE);
            throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_LOOSENED_FACET, XSDatatype.FACET_WHITESPACE, (facetObject == null ? getConcreteType() : facetObject).displayName()));
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        return this.baseType._createValue(str, validationContext);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public boolean checkFormat(String str, ValidationContext validationContext) {
        return this.baseType.checkFormat(str, validationContext);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.DataTypeWithFacet
    public void diagnoseByFacet(String str, ValidationContext validationContext) {
    }
}
