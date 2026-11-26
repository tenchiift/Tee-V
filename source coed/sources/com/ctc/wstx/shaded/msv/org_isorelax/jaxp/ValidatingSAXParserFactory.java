package com.ctc.wstx.shaded.msv.org_isorelax.jaxp;

import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Schema;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierConfigurationException;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.parsers.SAXParser;
import javax.xml.parsers.SAXParserFactory;
import org.xml.sax.SAXException;
import org.xml.sax.SAXNotRecognizedException;
import org.xml.sax.SAXNotSupportedException;

/* JADX INFO: loaded from: classes.dex */
public class ValidatingSAXParserFactory extends SAXParserFactory {
    protected Schema _Schema;
    protected SAXParserFactory _WrappedFactory;
    private boolean validation = true;

    public ValidatingSAXParserFactory(SAXParserFactory sAXParserFactory, Schema schema) {
        this._WrappedFactory = sAXParserFactory;
        this._Schema = schema;
    }

    public static ValidatingSAXParserFactory newInstance(Schema schema) {
        return new ValidatingSAXParserFactory(SAXParserFactory.newInstance(), schema);
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public boolean getFeature(String str) throws SAXNotRecognizedException, SAXNotSupportedException, ParserConfigurationException {
        return this._WrappedFactory.getFeature(str);
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public boolean isNamespaceAware() {
        return this._WrappedFactory.isNamespaceAware();
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public boolean isValidating() {
        return this.validation;
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public SAXParser newSAXParser() throws ParserConfigurationException, SAXException {
        if (!this._WrappedFactory.isValidating()) {
            return this._WrappedFactory.newSAXParser();
        }
        try {
            return new ValidatingSAXParser(this._WrappedFactory.newSAXParser(), this._Schema.newVerifier());
        } catch (VerifierConfigurationException e10) {
            throw new ParserConfigurationException(e10.getMessage());
        }
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public void setFeature(String str, boolean z10) throws SAXNotRecognizedException, SAXNotSupportedException, ParserConfigurationException {
        this._WrappedFactory.setFeature(str, z10);
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public void setNamespaceAware(boolean z10) {
        this._WrappedFactory.setNamespaceAware(z10);
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public void setValidating(boolean z10) {
        this.validation = z10;
    }
}
