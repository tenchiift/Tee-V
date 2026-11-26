package com.ctc.wstx.shaded.msv_core.verifier.jaxp;

import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Schema;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier;
import com.ctc.wstx.shaded.msv_core.verifier.util.ErrorHandlerImpl;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.ParserConfigurationException;
import org.w3c.dom.DOMImplementation;
import org.w3c.dom.Document;
import org.xml.sax.EntityResolver;
import org.xml.sax.ErrorHandler;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes.dex */
class DocumentBuilderImpl extends DocumentBuilder {
    private final DocumentBuilder core;
    private final Verifier verifier;

    public DocumentBuilderImpl(DocumentBuilder documentBuilder, Schema schema) throws ParserConfigurationException {
        this.core = documentBuilder;
        try {
            Verifier verifierNewVerifier = schema.newVerifier();
            this.verifier = verifierNewVerifier;
            verifierNewVerifier.setErrorHandler(ErrorHandlerImpl.theInstance);
        } catch (Exception e10) {
            throw new ParserConfigurationException(e10.toString());
        }
    }

    private Document verify(Document document) throws SAXException, IOException {
        if (this.verifier.verify(document)) {
            return document;
        }
        throw new SAXException("the document is invalid");
    }

    @Override // javax.xml.parsers.DocumentBuilder
    public DOMImplementation getDOMImplementation() {
        return this.core.getDOMImplementation();
    }

    @Override // javax.xml.parsers.DocumentBuilder
    public boolean isNamespaceAware() {
        return this.core.isNamespaceAware();
    }

    @Override // javax.xml.parsers.DocumentBuilder
    public boolean isValidating() {
        return true;
    }

    @Override // javax.xml.parsers.DocumentBuilder
    public Document newDocument() {
        return this.core.newDocument();
    }

    @Override // javax.xml.parsers.DocumentBuilder
    public Document parse(File file) throws SAXException, IOException {
        return verify(this.core.parse(file));
    }

    @Override // javax.xml.parsers.DocumentBuilder
    public Document parse(InputStream inputStream) throws SAXException, IOException {
        return verify(this.core.parse(inputStream));
    }

    @Override // javax.xml.parsers.DocumentBuilder
    public Document parse(InputStream inputStream, String str) throws SAXException, IOException {
        return verify(this.core.parse(inputStream, str));
    }

    @Override // javax.xml.parsers.DocumentBuilder
    public Document parse(String str) throws SAXException, IOException {
        return verify(this.core.parse(str));
    }

    @Override // javax.xml.parsers.DocumentBuilder
    public Document parse(InputSource inputSource) throws SAXException, IOException {
        return verify(this.core.parse(inputSource));
    }

    @Override // javax.xml.parsers.DocumentBuilder
    public void setEntityResolver(EntityResolver entityResolver) {
        this.verifier.setEntityResolver(entityResolver);
        this.core.setEntityResolver(entityResolver);
    }

    @Override // javax.xml.parsers.DocumentBuilder
    public void setErrorHandler(ErrorHandler errorHandler) {
        this.verifier.setErrorHandler(errorHandler);
        this.core.setErrorHandler(errorHandler);
    }
}
