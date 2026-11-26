package com.ctc.wstx.sr;

import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public interface NsDefaultProvider {
    void checkNsDefaults(InputElementStack inputElementStack) throws XMLStreamException;

    boolean mayHaveNsDefaults(String str, String str2);
}
