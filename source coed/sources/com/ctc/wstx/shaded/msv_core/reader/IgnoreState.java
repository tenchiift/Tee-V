package com.ctc.wstx.shaded.msv_core.reader;

import org.xml.sax.Attributes;

/* JADX INFO: loaded from: classes.dex */
public class IgnoreState extends State {
    private int depth = 1;

    @Override // com.ctc.wstx.shaded.msv_core.reader.State, org.xml.sax.ContentHandler
    public void characters(char[] cArr, int i10, int i11) {
    }

    @Override // org.xml.sax.ContentHandler
    public final void endDocument() {
        this.reader.popState();
    }

    @Override // org.xml.sax.ContentHandler
    public final void endElement(String str, String str2, String str3) {
        int i10 = this.depth - 1;
        this.depth = i10;
        if (i10 == 0) {
            this.reader.popState();
        }
    }

    @Override // org.xml.sax.ContentHandler
    public final void startElement(String str, String str2, String str3, Attributes attributes) {
        this.depth++;
    }
}
