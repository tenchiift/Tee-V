package com.ctc.wstx.shaded.msv.org_isorelax.verifier;

import org.xml.sax.ContentHandler;

/* JADX INFO: loaded from: classes.dex */
public interface VerifierHandler extends ContentHandler {
    boolean isValid() throws IllegalStateException;
}
