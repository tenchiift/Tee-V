package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
public class UnsignedLongType extends IntegerType {
    private static final long serialVersionUID = 1;
    public static final UnsignedLongType theInstance = new UnsignedLongType();
    private static final IntegerValueType upperBound = IntegerValueType.create("18446744073709551615");

    private UnsignedLongType() {
        super("unsignedLong", IntegerDerivedType.createRangeFacet(NonNegativeIntegerType.theInstance, null, IntegerValueType.create("18446744073709551615")));
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.IntegerType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        IntegerValueType integerValueTypeCreate = IntegerValueType.create(str);
        if (integerValueTypeCreate != null && integerValueTypeCreate.isNonNegative() && upperBound.compareTo(integerValueTypeCreate) >= 0) {
            return integerValueTypeCreate;
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.IntegerType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final XSDatatype getBaseType() {
        return NonNegativeIntegerType.theInstance;
    }
}
