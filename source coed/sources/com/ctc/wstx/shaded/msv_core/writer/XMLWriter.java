package com.ctc.wstx.shaded.msv_core.writer;

import org.xml.sax.DocumentHandler;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.AttributeListImpl;

/* JADX INFO: loaded from: classes.dex */
public class XMLWriter {
    protected DocumentHandler handler;

    public void characters(String str) {
        try {
            this.handler.characters(str.toCharArray(), 0, str.length());
        } catch (SAXException e10) {
            throw new SAXRuntimeException(e10);
        }
    }

    public void element(String str) {
        element(str, new String[0]);
    }

    public void element(String str, String[] strArr) {
        start(str, strArr);
        end(str);
    }

    public void end(String str) {
        try {
            this.handler.endElement(str);
        } catch (SAXException e10) {
            throw new SAXRuntimeException(e10);
        }
    }

    public DocumentHandler getDocumentHandler() {
        return this.handler;
    }

    public void setDocumentHandler(DocumentHandler documentHandler) {
        this.handler = documentHandler;
    }

    public void start(String str) {
        start(str, new String[0]);
    }

    public void start(String str, String[] strArr) {
        AttributeListImpl attributeListImpl = new AttributeListImpl();
        for (int i10 = 0; i10 < strArr.length; i10 += 2) {
            attributeListImpl.addAttribute(strArr[i10], "", strArr[i10 + 1]);
        }
        try {
            this.handler.startElement(str, attributeListImpl);
        } catch (SAXException e10) {
            throw new SAXRuntimeException(e10);
        }
    }
}
