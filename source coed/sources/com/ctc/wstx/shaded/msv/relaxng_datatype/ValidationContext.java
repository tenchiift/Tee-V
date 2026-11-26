package com.ctc.wstx.shaded.msv.relaxng_datatype;

/* JADX INFO: loaded from: classes.dex */
public interface ValidationContext {
    String getBaseUri();

    boolean isNotation(String str);

    boolean isUnparsedEntity(String str);

    String resolveNamespacePrefix(String str);
}
