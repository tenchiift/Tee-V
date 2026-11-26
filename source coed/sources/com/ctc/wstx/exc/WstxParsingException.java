package com.ctc.wstx.exc;

import javax.xml.stream.Location;

/* JADX INFO: loaded from: classes.dex */
public class WstxParsingException extends WstxException {
    public WstxParsingException(String str) {
        super(str);
    }

    public WstxParsingException(String str, Location location) {
        super(str, location);
    }
}
