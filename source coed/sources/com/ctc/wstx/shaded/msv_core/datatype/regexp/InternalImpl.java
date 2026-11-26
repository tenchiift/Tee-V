package com.ctc.wstx.shaded.msv_core.datatype.regexp;

import com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.RegExp;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.RegExpFactory;

/* JADX INFO: loaded from: classes.dex */
public final class InternalImpl extends RegExpFactory {
    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.RegExpFactory
    public RegExp compile(String str) throws java.text.ParseException {
        try {
            final RegularExpression regularExpression = new RegularExpression(str, "X");
            return new RegExp() { // from class: com.ctc.wstx.shaded.msv_core.datatype.regexp.InternalImpl.1
                @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.regex.RegExp
                public boolean matches(String str2) {
                    return regularExpression.matches(str2);
                }
            };
        } catch (ParseException e10) {
            throw new java.text.ParseException(e10.getMessage(), e10.getLocation());
        }
    }
}
