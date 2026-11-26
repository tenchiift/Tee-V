package com.ctc.wstx.shaded.msv.relaxng_datatype;

/* JADX INFO: loaded from: classes.dex */
public class DatatypeException extends Exception {
    public static final int UNKNOWN = -1;
    private final int index;

    public DatatypeException() {
        this(-1, null);
    }

    public DatatypeException(int i10, String str) {
        super(str);
        this.index = i10;
    }

    public DatatypeException(String str) {
        this(-1, str);
    }

    public int getIndex() {
        return this.index;
    }
}
