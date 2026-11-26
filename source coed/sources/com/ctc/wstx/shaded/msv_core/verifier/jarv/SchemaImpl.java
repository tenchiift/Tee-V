package com.ctc.wstx.shaded.msv_core.verifier.jarv;

import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Schema;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierConfigurationException;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.verifier.IVerifier;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.parsers.SAXParserFactory;
import org.xml.sax.SAXException;
import org.xml.sax.XMLReader;

/* JADX INFO: loaded from: classes.dex */
public class SchemaImpl implements Schema {
    protected final SAXParserFactory factory;
    protected final Grammar grammar;
    private boolean usePanicMode;

    public SchemaImpl(Grammar grammar) {
        this.grammar = grammar;
        SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
        this.factory = sAXParserFactoryNewInstance;
        sAXParserFactoryNewInstance.setNamespaceAware(true);
        this.usePanicMode = false;
    }

    public SchemaImpl(Grammar grammar, SAXParserFactory sAXParserFactory, boolean z10) {
        this.grammar = grammar;
        this.factory = sAXParserFactory;
        this.usePanicMode = z10;
    }

    private synchronized XMLReader createXMLReader() throws VerifierConfigurationException {
        try {
        } catch (ParserConfigurationException e10) {
            throw new VerifierConfigurationException(e10);
        } catch (SAXException e11) {
            throw new VerifierConfigurationException(e11);
        }
        return this.factory.newSAXParser().getXMLReader();
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Schema
    public Verifier newVerifier() throws VerifierConfigurationException {
        IVerifier iVerifierCreateVerifier = FactoryImpl.createVerifier(this.grammar);
        iVerifierCreateVerifier.setPanicMode(this.usePanicMode);
        return new VerifierImpl(iVerifierCreateVerifier, createXMLReader());
    }
}
