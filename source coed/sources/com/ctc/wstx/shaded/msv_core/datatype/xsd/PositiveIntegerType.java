package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
public class PositiveIntegerType extends IntegerType {
    private static final long serialVersionUID = 1;
    public static final PositiveIntegerType theInstance = new PositiveIntegerType();

    private PositiveIntegerType() {
        super("positiveInteger", IntegerDerivedType.createRangeFacet(NonNegativeIntegerType.theInstance, IntegerValueType.create("1"), null));
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.IntegerType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        Object obj_createValue = super._createValue(str, validationContext);
        if (obj_createValue == null) {
            return null;
        }
        IntegerValueType integerValueType = (IntegerValueType) obj_createValue;
        if (integerValueType.isPositive()) {
            return integerValueType;
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.IntegerType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final XSDatatype getBaseType() {
        return NonNegativeIntegerType.theInstance;
    }
}
