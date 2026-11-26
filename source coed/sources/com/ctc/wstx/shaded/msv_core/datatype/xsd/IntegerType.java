package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv_core.datatype.SerializationContext;
import java.math.BigInteger;

/* JADX INFO: loaded from: classes.dex */
public class IntegerType extends IntegerDerivedType {
    private static final long serialVersionUID = 1;
    public static final IntegerType theInstance;

    static {
        try {
            theInstance = new IntegerType("integer", new FractionDigitsFacet(null, null, NumberType.theInstance, 0, true));
        } catch (DatatypeException unused) {
            throw new InternalError();
        }
    }

    public IntegerType(String str, XSDatatypeImpl xSDatatypeImpl) {
        super(str, xSDatatypeImpl);
    }

    public static BigInteger load(String str) {
        IntegerValueType integerValueTypeCreate = IntegerValueType.create(str);
        if (integerValueTypeCreate == null) {
            return null;
        }
        return new BigInteger(integerValueTypeCreate.toString());
    }

    public static String save(BigInteger bigInteger) {
        return bigInteger.toString();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.ConcreteType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createJavaObject(String str, ValidationContext validationContext) {
        IntegerValueType integerValueType = (IntegerValueType) _createValue(str, validationContext);
        if (integerValueType == null) {
            return null;
        }
        return new BigInteger(integerValueType.toString());
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        return IntegerValueType.create(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.IntegerDerivedType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public /* bridge */ /* synthetic */ String convertToLexicalValue(Object obj, SerializationContext serializationContext) {
        return super.convertToLexicalValue(obj, serializationContext);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public XSDatatype getBaseType() {
        return NumberType.theInstance;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.IntegerDerivedType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public /* bridge */ /* synthetic */ DataTypeWithFacet getFacetObject(String str) {
        return super.getFacetObject(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public Class getJavaObjectType() {
        return BigInteger.class;
    }
}
