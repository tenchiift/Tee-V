package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
public class UnsignedByteType extends ShortType {
    private static final long serialVersionUID = 1;
    public static final UnsignedByteType theInstance = new UnsignedByteType();
    private static final short upperBound = 255;

    private UnsignedByteType() {
        super("unsignedByte", IntegerDerivedType.createRangeFacet(UnsignedShortType.theInstance, null, new Short(upperBound)));
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.ShortType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        try {
            Short sh2 = (Short) super._createValue(str, validationContext);
            if (sh2 != null && sh2.shortValue() >= 0 && sh2.shortValue() <= 255) {
                return sh2;
            }
            return null;
        } catch (NumberFormatException unused) {
            return null;
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.ShortType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final XSDatatype getBaseType() {
        return UnsignedShortType.theInstance;
    }
}
