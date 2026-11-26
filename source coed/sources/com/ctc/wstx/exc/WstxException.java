package com.ctc.wstx.exc;

import com.ctc.wstx.util.StringUtil;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public class WstxException extends XMLStreamException {
    protected final String mMsg;

    public WstxException(String str) {
        super(str);
        this.mMsg = str;
    }

    public WstxException(String str, Location location) {
        super(str, location);
        this.mMsg = str;
    }

    public WstxException(String str, Location location, Throwable th2) {
        super(str, location, th2);
        this.mMsg = str;
    }

    public WstxException(Throwable th2) {
        super(th2.getMessage(), th2);
        this.mMsg = th2.getMessage();
    }

    public String getLocationDesc() {
        Location location = getLocation();
        if (location == null) {
            return null;
        }
        return location.toString();
    }

    @Override // java.lang.Throwable
    public String getMessage() {
        String locationDesc = getLocationDesc();
        if (locationDesc == null) {
            return super.getMessage();
        }
        StringBuilder sb2 = new StringBuilder(locationDesc.length() + this.mMsg.length() + 20);
        sb2.append(this.mMsg);
        StringUtil.appendLF(sb2);
        sb2.append(" at ");
        sb2.append(locationDesc);
        return sb2.toString();
    }

    @Override // java.lang.Throwable
    public String toString() {
        return getClass().getName() + ": " + getMessage();
    }
}
