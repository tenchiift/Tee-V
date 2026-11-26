package com.ctc.wstx.exc;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class WstxIOException extends WstxException {
    public WstxIOException(IOException iOException) {
        super(iOException);
    }

    public WstxIOException(String str) {
        super(str);
    }
}
