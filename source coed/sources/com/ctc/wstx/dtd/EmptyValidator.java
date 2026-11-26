package com.ctc.wstx.dtd;

import com.ctc.wstx.util.PrefixedName;

/* JADX INFO: loaded from: classes.dex */
public class EmptyValidator extends StructValidator {
    final String mErrorMsg;
    static final EmptyValidator sPcdataInstance = new EmptyValidator("No elements allowed in pure #PCDATA content model");
    static final EmptyValidator sEmptyInstance = new EmptyValidator("No elements allowed in EMPTY content model");

    private EmptyValidator(String str) {
        this.mErrorMsg = str;
    }

    public static EmptyValidator getEmptyInstance() {
        return sPcdataInstance;
    }

    public static EmptyValidator getPcdataInstance() {
        return sPcdataInstance;
    }

    @Override // com.ctc.wstx.dtd.StructValidator
    public String fullyValid() {
        return null;
    }

    @Override // com.ctc.wstx.dtd.StructValidator
    public StructValidator newInstance() {
        return this;
    }

    @Override // com.ctc.wstx.dtd.StructValidator
    public String tryToValidate(PrefixedName prefixedName) {
        return this.mErrorMsg;
    }
}
