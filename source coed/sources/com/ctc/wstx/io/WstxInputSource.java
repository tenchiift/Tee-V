package com.ctc.wstx.io;

import java.io.IOException;
import java.net.URL;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public abstract class WstxInputSource {
    protected int mEntityDepth;
    protected final String mFromEntity;
    protected final WstxInputSource mParent;
    protected int mScopeId = 0;

    public WstxInputSource(WstxInputSource wstxInputSource, String str) {
        this.mParent = wstxInputSource;
        this.mFromEntity = str;
    }

    public abstract void close() throws IOException;

    public abstract void closeCompletely() throws IOException;

    public abstract void doInitInputLocation(WstxInputData wstxInputData);

    public abstract boolean fromInternalEntity();

    public int getEntityDepth() {
        return this.mEntityDepth;
    }

    public String getEntityId() {
        return this.mFromEntity;
    }

    public abstract WstxInputLocation getLocation();

    public abstract WstxInputLocation getLocation(long j, int i10, int i11);

    public final WstxInputSource getParent() {
        return this.mParent;
    }

    public abstract String getPublicId();

    public int getScopeId() {
        return this.mScopeId;
    }

    public abstract URL getSource() throws IOException;

    public abstract String getSystemId();

    public final void initInputLocation(WstxInputData wstxInputData, int i10, int i11) {
        this.mScopeId = i10;
        this.mEntityDepth = i11;
        doInitInputLocation(wstxInputData);
    }

    public boolean isOrIsExpandedFrom(String str) {
        if (str == null) {
            return false;
        }
        for (WstxInputSource wstxInputSource = this; wstxInputSource != null; wstxInputSource = wstxInputSource.mParent) {
            if (str == wstxInputSource.mFromEntity) {
                return true;
            }
        }
        return false;
    }

    public abstract void overrideSource(URL url);

    public abstract int readInto(WstxInputData wstxInputData) throws XMLStreamException, IOException;

    public abstract boolean readMore(WstxInputData wstxInputData, int i10) throws XMLStreamException, IOException;

    public abstract void restoreContext(WstxInputData wstxInputData);

    public abstract void saveContext(WstxInputData wstxInputData);

    public String toString() {
        StringBuilder sb2 = new StringBuilder(80);
        sb2.append("<WstxInputSource [class ");
        sb2.append(getClass().toString());
        sb2.append("]; systemId: ");
        sb2.append(getSystemId());
        sb2.append(", source: ");
        try {
            sb2.append(getSource().toString());
        } catch (IOException e10) {
            sb2.append("[ERROR: " + e10.getMessage() + "]");
        }
        sb2.append('>');
        return sb2.toString();
    }
}
