package com.ctc.wstx.shaded.msv_core.reader;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.xml.sax.ContentHandler;
import org.xml.sax.Locator;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.LocatorImpl;

/* JADX INFO: loaded from: classes.dex */
public abstract class State implements ContentHandler {
    protected String baseURI;
    protected Locator location;
    protected State parentState;
    public GrammarReader reader;
    protected StartTagInfo startTag;

    public static void _assert(boolean z10) {
        if (!z10) {
            throw new InternalError();
        }
    }

    public final Expression callInterceptExpression(Expression expression) {
        return this.reader.interceptExpression(this, expression);
    }

    @Override // org.xml.sax.ContentHandler
    public void characters(char[] cArr, int i10, int i11) throws SAXException {
        for (int i12 = i10; i12 < i11; i12++) {
            char c10 = cArr[i12];
            if (c10 != '\t' && c10 != '\n' && c10 != '\r' && c10 != ' ') {
                this.reader.reportError(GrammarReader.ERR_CHARACTERS, new String(cArr, i10, i11).trim());
                return;
            }
        }
    }

    @Override // org.xml.sax.ContentHandler
    public void endPrefixMapping(String str) throws SAXException {
    }

    public String getBaseURI() {
        return this.baseURI;
    }

    public Locator getLocation() {
        return this.location;
    }

    public final State getParentState() {
        return this.parentState;
    }

    public StartTagInfo getStartTag() {
        return this.startTag;
    }

    @Override // org.xml.sax.ContentHandler
    public void ignorableWhitespace(char[] cArr, int i10, int i11) throws SAXException {
    }

    public final void init(GrammarReader grammarReader, State state, StartTagInfo startTagInfo) {
        this.reader = grammarReader;
        this.parentState = state;
        this.startTag = startTagInfo;
        if (grammarReader.getLocator() != null) {
            this.location = new LocatorImpl(grammarReader.getLocator());
        }
        String attribute = startTagInfo != null ? startTagInfo.getAttribute(XMLValidationSchema.SCHEMA_ID_DTD, "base") : null;
        if (state == null) {
            this.baseURI = null;
        } else {
            String str = state.baseURI;
            this.baseURI = str;
            if (str == null) {
                this.baseURI = grammarReader.getLocator().getSystemId();
            }
        }
        if (attribute != null) {
            this.baseURI = grammarReader.combineURI(this.baseURI, attribute);
        }
        startSelf();
    }

    @Override // org.xml.sax.ContentHandler
    public void processingInstruction(String str, String str2) throws SAXException {
    }

    @Override // org.xml.sax.ContentHandler
    public void setDocumentLocator(Locator locator) {
    }

    @Override // org.xml.sax.ContentHandler
    public void skippedEntity(String str) throws SAXException {
    }

    @Override // org.xml.sax.ContentHandler
    public final void startDocument() throws SAXException {
    }

    @Override // org.xml.sax.ContentHandler
    public void startPrefixMapping(String str, String str2) throws SAXException {
    }

    public void startSelf() {
    }
}
