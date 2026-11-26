package com.ctc.wstx.shaded.msv.org_isorelax.jaxp;

import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Schema;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierConfigurationException;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;

/* JADX INFO: loaded from: classes.dex */
public class ValidatingDocumentBuilderFactory extends DocumentBuilderFactory {
    protected Schema _Schema;
    protected DocumentBuilderFactory _WrappedFactory;
    private boolean validation = true;

    public ValidatingDocumentBuilderFactory(DocumentBuilderFactory documentBuilderFactory, Schema schema) {
        this._WrappedFactory = documentBuilderFactory;
        this._Schema = schema;
    }

    public static ValidatingDocumentBuilderFactory newInstance(Schema schema) {
        return new ValidatingDocumentBuilderFactory(DocumentBuilderFactory.newInstance(), schema);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public Object getAttribute(String str) {
        return this._WrappedFactory.getAttribute(str);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean getFeature(String str) throws ParserConfigurationException {
        return false;
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean isCoalescing() {
        return this._WrappedFactory.isCoalescing();
    }

    public boolean isExpandEntityReference() {
        return this._WrappedFactory.isExpandEntityReferences();
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean isIgnoringComments() {
        return this._WrappedFactory.isIgnoringComments();
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean isIgnoringElementContentWhitespace() {
        return this._WrappedFactory.isIgnoringElementContentWhitespace();
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean isNamespaceAware() {
        return this._WrappedFactory.isNamespaceAware();
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public boolean isValidating() {
        return this.validation;
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public DocumentBuilder newDocumentBuilder() throws ParserConfigurationException {
        if (!isValidating()) {
            return this._WrappedFactory.newDocumentBuilder();
        }
        try {
            return new ValidatingDocumentBuilder(this._WrappedFactory.newDocumentBuilder(), this._Schema.newVerifier());
        } catch (VerifierConfigurationException e10) {
            throw new ParserConfigurationException(e10.getMessage());
        }
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setAttribute(String str, Object obj) {
        this._WrappedFactory.setAttribute(str, obj);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setCoalescing(boolean z10) {
        this._WrappedFactory.setCoalescing(z10);
    }

    public void setExpandEntityReference(boolean z10) {
        this._WrappedFactory.setExpandEntityReferences(z10);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setFeature(String str, boolean z10) throws ParserConfigurationException {
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setIgnoringComments(boolean z10) {
        this._WrappedFactory.setIgnoringComments(z10);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setIgnoringElementContentWhitespace(boolean z10) {
        this._WrappedFactory.setIgnoringElementContentWhitespace(z10);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setNamespaceAware(boolean z10) {
        this._WrappedFactory.setNamespaceAware(z10);
    }

    @Override // javax.xml.parsers.DocumentBuilderFactory
    public void setValidating(boolean z10) {
        this.validation = z10;
    }
}
