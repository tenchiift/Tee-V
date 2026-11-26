package com.ctc.wstx.shaded.msv_core.util.xml;

import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.xml.sax.Attributes;
import org.xml.sax.helpers.DefaultHandler;

/* JADX INFO: loaded from: classes.dex */
public class DOMBuilder extends DefaultHandler {
    private final Document dom;
    private Node parent;

    public DOMBuilder() throws ParserConfigurationException {
        this(DocumentBuilderFactory.newInstance().newDocumentBuilder().newDocument());
    }

    public DOMBuilder(Document document) {
        this.dom = document;
        this.parent = document;
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public void characters(char[] cArr, int i10, int i11) {
        this.parent.appendChild(this.dom.createTextNode(new String(cArr, i10, i11)));
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public void endElement(String str, String str2, String str3) {
        this.parent = this.parent.getParentNode();
    }

    public Document getDocument() {
        return this.dom;
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public void ignorableWhitespace(char[] cArr, int i10, int i11) {
        this.parent.appendChild(this.dom.createTextNode(new String(cArr, i10, i11)));
    }

    @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
    public void startElement(String str, String str2, String str3, Attributes attributes) {
        Element elementCreateElementNS = this.dom.createElementNS(str, str3);
        this.parent.appendChild(elementCreateElementNS);
        this.parent = elementCreateElementNS;
        for (int i10 = 0; i10 < attributes.getLength(); i10++) {
            elementCreateElementNS.setAttributeNS(attributes.getURI(i10), attributes.getQName(i10), attributes.getValue(i10));
        }
    }
}
