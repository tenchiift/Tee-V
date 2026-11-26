package com.ctc.wstx.shaded.msv_core.verifier.jaxp;

import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Schema;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierConfigurationException;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierFactory;
import com.ctc.wstx.shaded.msv_core.verifier.jarv.TheFactoryImpl;
import java.io.File;
import java.io.IOException;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.parsers.SAXParser;
import javax.xml.parsers.SAXParserFactory;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;
import org.xml.sax.SAXNotRecognizedException;
import org.xml.sax.SAXNotSupportedException;

/* JADX INFO: loaded from: classes.dex */
public class SAXParserFactoryImpl extends SAXParserFactory {
    private final SAXParserFactory core;
    private final VerifierFactory jarvFactory;
    private Schema schema;

    public SAXParserFactoryImpl() {
        this(SAXParserFactory.newInstance());
    }

    public SAXParserFactoryImpl(Schema schema) {
        this(SAXParserFactory.newInstance(), schema);
    }

    public SAXParserFactoryImpl(File file) throws VerifierConfigurationException, SAXException, IOException {
        this();
        this.schema = this.jarvFactory.compileSchema(file);
    }

    public SAXParserFactoryImpl(String str) throws VerifierConfigurationException, SAXException, IOException {
        this();
        this.schema = this.jarvFactory.compileSchema(str);
    }

    public SAXParserFactoryImpl(SAXParserFactory sAXParserFactory) {
        this(sAXParserFactory, null);
    }

    public SAXParserFactoryImpl(SAXParserFactory sAXParserFactory, Schema schema) {
        this.core = sAXParserFactory;
        sAXParserFactory.setNamespaceAware(true);
        this.jarvFactory = new TheFactoryImpl(sAXParserFactory);
        this.schema = schema;
    }

    public SAXParserFactoryImpl(InputSource inputSource) throws VerifierConfigurationException, SAXException, IOException {
        this();
        this.schema = this.jarvFactory.compileSchema(inputSource);
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public boolean getFeature(String str) throws SAXNotRecognizedException, SAXNotSupportedException, ParserConfigurationException {
        return str.equals(com.ctc.wstx.shaded.msv_core.verifier.jarv.Const.PANIC_MODE_FEATURE) ? this.jarvFactory.isFeature(str) : this.core.getFeature(str);
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public boolean isNamespaceAware() {
        return this.core.isNamespaceAware();
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public boolean isValidating() {
        return this.core.isValidating();
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public SAXParser newSAXParser() throws ParserConfigurationException, SAXException {
        try {
            SAXParser sAXParserNewSAXParser = this.core.newSAXParser();
            VerifierFactory verifierFactory = this.jarvFactory;
            Schema schema = this.schema;
            return new SAXParserImpl(sAXParserNewSAXParser, verifierFactory, schema == null ? null : schema.newVerifier());
        } catch (VerifierConfigurationException e10) {
            throw new SAXException(e10);
        }
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public void setFeature(String str, boolean z10) throws SAXNotRecognizedException, SAXNotSupportedException, ParserConfigurationException {
        if (str.equals(com.ctc.wstx.shaded.msv_core.verifier.jarv.Const.PANIC_MODE_FEATURE)) {
            this.jarvFactory.setFeature(str, z10);
        }
        this.core.setFeature(str, z10);
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public void setNamespaceAware(boolean z10) {
        this.core.setNamespaceAware(z10);
    }

    @Override // javax.xml.parsers.SAXParserFactory
    public void setValidating(boolean z10) {
        this.core.setValidating(z10);
    }
}
