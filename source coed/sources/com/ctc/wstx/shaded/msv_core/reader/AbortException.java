package com.ctc.wstx.shaded.msv_core.reader;

/* JADX INFO: loaded from: classes.dex */
public class AbortException extends Exception {
    public static final AbortException theInstance = new AbortException();

    private AbortException() {
        super("aborted. Errors should have been reported");
    }
}
