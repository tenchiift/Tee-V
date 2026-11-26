package org.codehaus.stax2.evt;

import javax.xml.stream.events.DTD;

/* JADX INFO: loaded from: classes.dex */
public interface DTD2 extends DTD {
    String getInternalSubset();

    String getPublicId();

    String getRootName();

    String getSystemId();
}
