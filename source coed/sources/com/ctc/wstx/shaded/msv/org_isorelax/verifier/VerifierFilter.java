package com.ctc.wstx.shaded.msv.org_isorelax.verifier;

import org.xml.sax.XMLFilter;

/* JADX INFO: loaded from: classes.dex */
public interface VerifierFilter extends XMLFilter {
    boolean isValid() throws IllegalStateException;
}
