package com.ctc.wstx.shaded.msv_core.reader;

import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import org.xml.sax.Attributes;
import org.xml.sax.Locator;
import org.xml.sax.helpers.AttributesImpl;

/* JADX INFO: loaded from: classes.dex */
public abstract class SimpleState extends State {
    public abstract State createChildState(StartTagInfo startTagInfo);

    @Override // org.xml.sax.ContentHandler
    public final void endDocument() {
        endSelf();
        this.reader.popState();
    }

    @Override // org.xml.sax.ContentHandler
    public final void endElement(String str, String str2, String str3) {
        Locator locator = this.reader.getLocator();
        try {
            this.reader.setLocator(this.location);
            endSelf();
            this.reader.setLocator(locator);
            this.reader.popState();
        } catch (Throwable th2) {
            this.reader.setLocator(locator);
            throw th2;
        }
    }

    public void endSelf() {
    }

    public boolean isGrammarElement(StartTagInfo startTagInfo) {
        return this.reader.isGrammarElement(startTagInfo);
    }

    @Override // org.xml.sax.ContentHandler
    public void startElement(String str, String str2, String str3, Attributes attributes) {
        StartTagInfo startTagInfo = new StartTagInfo(str, str2, str3, new AttributesImpl(attributes));
        if (isGrammarElement(startTagInfo)) {
            State stateCreateChildState = createChildState(startTagInfo);
            if (stateCreateChildState != null) {
                this.reader.pushState(stateCreateChildState, this, startTagInfo);
                return;
            }
            this.reader.reportError(GrammarReader.ERR_MALPLACED_ELEMENT, startTagInfo.qName);
        } else if (this.parentState == null) {
            this.reader.reportError(GrammarReader.ERR_MALPLACED_ELEMENT, startTagInfo.qName);
            this.reader.reportError(GrammarReader.WRN_MAYBE_WRONG_NAMESPACE, startTagInfo.namespaceURI);
        }
        this.reader.pushState(new IgnoreState(), this, startTagInfo);
    }
}
