package com.ctc.wstx.shaded.msv.relaxng_datatype;

/* JADX INFO: loaded from: classes.dex */
public interface DatatypeStreamingValidator {
    void addCharacters(char[] cArr, int i10, int i11);

    void checkValid() throws DatatypeException;

    boolean isValid();
}
