package com.ctc.wstx.shaded.msv_core.verifier;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.StringToken;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.StringTokenizer;
import org.xml.sax.Attributes;
import org.xml.sax.ContentHandler;
import org.xml.sax.DTDHandler;
import org.xml.sax.Locator;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.LocatorImpl;
import org.xml.sax.helpers.NamespaceSupport;

/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractVerifier implements ContentHandler, DTDHandler, IDContextProvider2 {
    protected static final Locator dummyLocator = new LocatorImpl();
    protected Locator locator = dummyLocator;
    protected boolean performIDcheck = true;
    protected final Map<Object, Object> ids = new HashMap();
    protected final Set<Object> idrefs = new HashSet();
    private boolean contextPushed = false;
    protected final NamespaceSupport namespaceSupport = new NamespaceSupport();
    private final Set<String> unparsedEntities = new HashSet();
    private final Set<String> notations = new HashSet();

    @Override // org.xml.sax.ContentHandler
    public void endElement(String str, String str2, String str3) throws SAXException {
        this.namespaceSupport.popContext();
    }

    @Override // org.xml.sax.ContentHandler
    public void endPrefixMapping(String str) {
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public String getBaseUri() {
        return null;
    }

    public final Locator getLocator() {
        return this.locator;
    }

    public void init() {
        this.ids.clear();
        this.idrefs.clear();
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public boolean isNotation(String str) {
        return this.notations.contains(str);
    }

    public boolean isUnparsedEntity(String str) {
        return this.unparsedEntities.contains(str);
    }

    @Override // org.xml.sax.DTDHandler
    public void notationDecl(String str, String str2, String str3) {
        this.notations.add(str);
    }

    public abstract void onDuplicateId(String str);

    @Override // com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2
    public void onID(Datatype datatype, StringToken stringToken) {
        if (this.performIDcheck) {
            int idType = datatype.getIdType();
            if (idType == 1) {
                String strTrim = stringToken.literal.trim();
                StringToken stringToken2 = (StringToken) this.ids.get(strTrim);
                if (stringToken2 == null) {
                    this.ids.put(strTrim, stringToken);
                    return;
                } else {
                    if (stringToken2 != stringToken) {
                        onDuplicateId(strTrim);
                        return;
                    }
                    return;
                }
            }
            if (idType == 2) {
                this.idrefs.add(stringToken.literal.trim());
            } else {
                if (idType != 3) {
                    throw new Error();
                }
                StringTokenizer stringTokenizer = new StringTokenizer(stringToken.literal);
                while (stringTokenizer.hasMoreTokens()) {
                    this.idrefs.add(stringTokenizer.nextToken());
                }
            }
        }
    }

    @Override // org.xml.sax.ContentHandler
    public void processingInstruction(String str, String str2) {
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public String resolveNamespacePrefix(String str) {
        String uri = this.namespaceSupport.getURI(str);
        return (uri == null && str.length() == 0) ? "" : uri;
    }

    @Override // org.xml.sax.ContentHandler
    public void setDocumentLocator(Locator locator) {
        this.locator = locator;
    }

    @Override // org.xml.sax.ContentHandler
    public void skippedEntity(String str) {
    }

    @Override // org.xml.sax.ContentHandler
    public void startElement(String str, String str2, String str3, Attributes attributes) throws SAXException {
        if (!this.contextPushed) {
            this.namespaceSupport.pushContext();
        }
        this.contextPushed = false;
    }

    @Override // org.xml.sax.ContentHandler
    public void startPrefixMapping(String str, String str2) {
        if (!this.contextPushed) {
            this.namespaceSupport.pushContext();
            this.contextPushed = true;
        }
        this.namespaceSupport.declarePrefix(str, str2);
    }

    @Override // org.xml.sax.DTDHandler
    public void unparsedEntityDecl(String str, String str2, String str3, String str4) {
        this.unparsedEntities.add(str);
    }
}
