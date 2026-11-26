package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv_core.datatype.SerializationContext;

/* JADX INFO: loaded from: classes.dex */
public abstract class DataTypeWithFacet extends XSDatatypeImpl {
    private static final long serialVersionUID = 1;
    public final XSDatatypeImpl baseType;
    protected final ConcreteType concreteType;
    public final String facetName;
    public final boolean isFacetFixed;
    private final boolean needValueCheckFlag;

    public DataTypeWithFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, String str3, boolean z10) throws DatatypeException {
        this(str, str2, xSDatatypeImpl, str3, z10, xSDatatypeImpl.whiteSpace);
    }

    public DataTypeWithFacet(String str, String str2, XSDatatypeImpl xSDatatypeImpl, String str3, boolean z10, WhiteSpaceProcessor whiteSpaceProcessor) throws DatatypeException {
        super(str, str2, whiteSpaceProcessor);
        this.baseType = xSDatatypeImpl;
        this.facetName = str3;
        this.isFacetFixed = z10;
        this.concreteType = xSDatatypeImpl.getConcreteType();
        this.needValueCheckFlag = xSDatatypeImpl.needValueCheck();
        int iIsFacetApplicable = xSDatatypeImpl.isFacetApplicable(str3);
        if (iIsFacetApplicable == -2) {
            throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_NOT_APPLICABLE_FACET, str3));
        }
        if (iIsFacetApplicable == -1) {
            throw new DatatypeException(XSDatatypeImpl.localize(XSDatatypeImpl.ERR_OVERRIDING_FIXED_FACET, str3));
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public final void _checkValid(String str, ValidationContext validationContext) throws DatatypeException {
        this.baseType._checkValid(str, validationContext);
        diagnoseByFacet(str, validationContext);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public final Object _createJavaObject(String str, ValidationContext validationContext) {
        if (isValid(str, validationContext)) {
            return this.baseType.createJavaObject(str, validationContext);
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final String convertToLexicalValue(Object obj, SerializationContext serializationContext) {
        return this.concreteType.convertToLexicalValue(obj, serializationContext);
    }

    public abstract void diagnoseByFacet(String str, ValidationContext validationContext) throws DatatypeException;

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final String displayName() {
        if (getName() != null) {
            return getName();
        }
        return this.concreteType.getName() + "-derived";
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final XSDatatype getBaseType() {
        return this.baseType;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public final ConcreteType getConcreteType() {
        return this.concreteType;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final DataTypeWithFacet getFacetObject(String str) {
        return this.facetName.equals(str) ? this : this.baseType.getFacetObject(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl, com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype
    public int getIdType() {
        return this.concreteType.getIdType();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public final Class getJavaObjectType() {
        return this.concreteType.getJavaObjectType();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final int getVariety() {
        return this.concreteType.getVariety();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl, com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype
    public boolean isContextDependent() {
        return this.concreteType.isContextDependent();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final int isFacetApplicable(String str) {
        if (this.facetName.equals(str)) {
            return this.isFacetFixed ? -1 : 0;
        }
        return this.baseType.isFacetApplicable(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final boolean isFinal(int i10) {
        return this.baseType.isFinal(i10);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public boolean needValueCheck() {
        return this.needValueCheckFlag;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public String serializeJavaObject(Object obj, SerializationContext serializationContext) {
        return this.baseType.serializeJavaObject(obj, serializationContext);
    }
}
