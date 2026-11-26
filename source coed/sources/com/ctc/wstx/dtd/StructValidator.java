package com.ctc.wstx.dtd;

import com.ctc.wstx.util.PrefixedName;

/* JADX INFO: loaded from: classes.dex */
public abstract class StructValidator {
    public abstract String fullyValid();

    public abstract StructValidator newInstance();

    public abstract String tryToValidate(PrefixedName prefixedName);
}
