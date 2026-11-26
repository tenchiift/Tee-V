package com.ctc.wstx.io;

import java.io.IOException;
import java.net.URL;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public abstract class BaseInputSource extends WstxInputSource {
    protected char[] mBuffer;
    protected int mInputLast;
    transient WstxInputLocation mParentLocation;
    final String mPublicId;
    long mSavedInputProcessed;
    int mSavedInputPtr;
    int mSavedInputRow;
    int mSavedInputRowStart;
    SystemId mSystemId;

    public BaseInputSource(WstxInputSource wstxInputSource, String str, String str2, SystemId systemId) {
        super(wstxInputSource, str);
        this.mSavedInputProcessed = 0L;
        this.mSavedInputRow = 1;
        this.mSavedInputRowStart = 0;
        this.mSavedInputPtr = 0;
        this.mParentLocation = null;
        this.mSystemId = systemId;
        this.mPublicId = str2;
    }

    @Override // com.ctc.wstx.io.WstxInputSource
    public abstract void close() throws IOException;

    @Override // com.ctc.wstx.io.WstxInputSource
    public abstract void doInitInputLocation(WstxInputData wstxInputData);

    @Override // com.ctc.wstx.io.WstxInputSource
    public abstract boolean fromInternalEntity();

    @Override // com.ctc.wstx.io.WstxInputSource
    public final WstxInputLocation getLocation() {
        long j = this.mSavedInputProcessed;
        int i10 = this.mSavedInputPtr;
        return getLocation((j + ((long) i10)) - 1, this.mSavedInputRow, (i10 - this.mSavedInputRowStart) + 1);
    }

    @Override // com.ctc.wstx.io.WstxInputSource
    public final WstxInputLocation getLocation(long j, int i10, int i11) {
        WstxInputLocation location;
        WstxInputSource wstxInputSource = this.mParent;
        if (wstxInputSource == null) {
            location = null;
        } else {
            if (this.mParentLocation == null) {
                this.mParentLocation = wstxInputSource.getLocation();
            }
            location = this.mParent.getLocation();
        }
        return new WstxInputLocation(location, getPublicId(), getSystemId(), j, i10, i11);
    }

    @Override // com.ctc.wstx.io.WstxInputSource
    public String getPublicId() {
        return this.mPublicId;
    }

    @Override // com.ctc.wstx.io.WstxInputSource
    public URL getSource() throws IOException {
        SystemId systemId = this.mSystemId;
        if (systemId == null) {
            return null;
        }
        return systemId.asURL();
    }

    @Override // com.ctc.wstx.io.WstxInputSource
    public String getSystemId() {
        SystemId systemId = this.mSystemId;
        if (systemId == null) {
            return null;
        }
        return systemId.toString();
    }

    @Override // com.ctc.wstx.io.WstxInputSource
    public void overrideSource(URL url) {
        this.mSystemId = SystemId.construct(url);
    }

    @Override // com.ctc.wstx.io.WstxInputSource
    public abstract int readInto(WstxInputData wstxInputData) throws XMLStreamException, IOException;

    @Override // com.ctc.wstx.io.WstxInputSource
    public abstract boolean readMore(WstxInputData wstxInputData, int i10) throws XMLStreamException, IOException;

    @Override // com.ctc.wstx.io.WstxInputSource
    public void restoreContext(WstxInputData wstxInputData) {
        wstxInputData.mInputBuffer = this.mBuffer;
        wstxInputData.mInputEnd = this.mInputLast;
        wstxInputData.mInputPtr = this.mSavedInputPtr;
        wstxInputData.mCurrInputProcessed = this.mSavedInputProcessed;
        wstxInputData.mCurrInputRow = this.mSavedInputRow;
        wstxInputData.mCurrInputRowStart = this.mSavedInputRowStart;
    }

    @Override // com.ctc.wstx.io.WstxInputSource
    public void saveContext(WstxInputData wstxInputData) {
        this.mSavedInputPtr = wstxInputData.mInputPtr;
        this.mSavedInputProcessed = wstxInputData.mCurrInputProcessed;
        this.mSavedInputRow = wstxInputData.mCurrInputRow;
        this.mSavedInputRowStart = wstxInputData.mCurrInputRowStart;
    }
}
