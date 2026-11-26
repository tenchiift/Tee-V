package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;

/* JADX INFO: loaded from: classes.dex */
public class LanguageType extends TokenType {
    private static final long serialVersionUID = 1;
    public static final LanguageType theInstance = new LanguageType();

    private LanguageType() {
        super("language", false);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.StringType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        int length = str.length();
        int i10 = 0;
        int i11 = 0;
        while (i10 < length) {
            int i12 = i10 + 1;
            char cCharAt = str.charAt(i10);
            if (('a' <= cCharAt && cCharAt <= 'z') || ('A' <= cCharAt && cCharAt <= 'Z')) {
                i11++;
                if (i11 == 9) {
                    return null;
                }
            } else {
                if (cCharAt != '-' || i11 == 0) {
                    return null;
                }
                i11 = 0;
            }
            i10 = i12;
        }
        if (i11 == 0) {
            return null;
        }
        return str.toLowerCase();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.TokenType, com.ctc.wstx.shaded.msv_core.datatype.xsd.StringType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public final XSDatatype getBaseType() {
        return TokenType.theInstance;
    }
}
