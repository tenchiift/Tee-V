package com.ctc.wstx.shaded.msv_core.reader.util;

import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Schema;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierConfigurationException;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierFilter;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaGrammar;
import com.ctc.wstx.shaded.msv_core.reader.Controller;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController;
import com.ctc.wstx.shaded.msv_core.reader.dtd.DTDReader;
import com.ctc.wstx.shaded.msv_core.reader.relax.core.RELAXCoreReader;
import com.ctc.wstx.shaded.msv_core.reader.trex.classic.TREXGrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader;
import com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.RELAXNGCompReader;
import com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader;
import com.ctc.wstx.shaded.msv_core.relaxns.reader.RELAXNSReader;
import com.ctc.wstx.shaded.msv_core.util.Util;
import com.ctc.wstx.shaded.msv_core.verifier.jaxp.SAXParserFactoryImpl;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.REDocumentDeclaration;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.xmlschema.XSREDocDecl;
import java.io.IOException;
import java.util.Vector;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.parsers.SAXParserFactory;
import org.xml.sax.Attributes;
import org.xml.sax.ContentHandler;
import org.xml.sax.InputSource;
import org.xml.sax.Locator;
import org.xml.sax.SAXException;
import org.xml.sax.SAXParseException;
import org.xml.sax.XMLReader;
import org.xml.sax.helpers.DefaultHandler;

/* JADX INFO: loaded from: classes.dex */
public class GrammarLoader {
    private Controller controller;
    private SAXParserFactory factory;
    private ExpressionPool pool;
    private boolean strictCheck = false;

    public static class GrammarLoaderException extends RuntimeException {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final SAXException f9373e;

        public GrammarLoaderException(SAXException sAXException) {
            super(sAXException.getMessage());
            this.f9373e = sAXException;
        }
    }

    public static class ThrowController implements GrammarReaderController {
        private ThrowController() {
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController
        public void error(Locator[] locatorArr, String str, Exception exc) {
            for (int i10 = 0; i10 < locatorArr.length; i10++) {
                if (locatorArr[i10] != null) {
                    throw new GrammarLoaderException(new SAXParseException(str, locatorArr[i10], exc));
                }
            }
            throw new GrammarLoaderException(new SAXException(str, exc));
        }

        @Override // org.xml.sax.EntityResolver
        public InputSource resolveEntity(String str, String str2) {
            return null;
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController
        public void warning(Locator[] locatorArr, String str) {
        }
    }

    private Grammar _loadSchema(Object obj) throws ParserConfigurationException, SAXException, IOException {
        boolean z10 = obj instanceof String;
        boolean z11 = z10 && hasDTDextension((String) obj);
        if ((obj instanceof InputSource) && hasDTDextension(((InputSource) obj).getSystemId())) {
            z11 = true;
        }
        if (z11) {
            if (z10) {
                obj = Util.getInputSource((String) obj);
            }
            return DTDReader.parse((InputSource) obj, getController());
        }
        final GrammarReader[] grammarReaderArr = new GrammarReader[1];
        final XMLReader xMLReader = getSAXParserFactory().newSAXParser().getXMLReader();
        xMLReader.setContentHandler(new DefaultHandler() { // from class: com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader.2
            private Locator locator;
            private Vector<String[]> prefixes = new Vector<>();

            private ContentHandler setupPipeline(Schema schema) throws SAXException {
                try {
                    Verifier verifierNewVerifier = schema.newVerifier();
                    verifierNewVerifier.setErrorHandler(GrammarLoader.this.getController());
                    verifierNewVerifier.setEntityResolver(GrammarLoader.this.getController());
                    VerifierFilter verifierFilter = verifierNewVerifier.getVerifierFilter();
                    verifierFilter.setContentHandler(grammarReaderArr[0]);
                    return (ContentHandler) verifierFilter;
                } catch (VerifierConfigurationException e10) {
                    throw new SAXException(e10);
                }
            }

            @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
            public void setDocumentLocator(Locator locator) {
                this.locator = locator;
            }

            @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
            public void startElement(String str, String str2, String str3, Attributes attributes) throws SAXException {
                GrammarReader tREXGrammarReader;
                ContentHandler contentHandler;
                if (str2.equals("module")) {
                    if (GrammarLoader.this.strictCheck) {
                        Schema rELAXCoreSchema4Schema = RELAXCoreReader.getRELAXCoreSchema4Schema();
                        grammarReaderArr[0] = new RELAXCoreReader(GrammarLoader.this.getController(), new SAXParserFactoryImpl(GrammarLoader.this.getSAXParserFactory(), rELAXCoreSchema4Schema), GrammarLoader.this.getPool());
                        contentHandler = setupPipeline(rELAXCoreSchema4Schema);
                    } else {
                        GrammarReader[] grammarReaderArr2 = grammarReaderArr;
                        tREXGrammarReader = new RELAXCoreReader(GrammarLoader.this.getController(), GrammarLoader.this.getSAXParserFactory(), GrammarLoader.this.getPool());
                        grammarReaderArr2[0] = tREXGrammarReader;
                        contentHandler = tREXGrammarReader;
                    }
                } else if (!str2.equals("schema")) {
                    if (RELAXNSReader.RELAXNamespaceNamespace.equals(str)) {
                        GrammarReader[] grammarReaderArr3 = grammarReaderArr;
                        tREXGrammarReader = new RELAXNSReader(GrammarLoader.this.getController(), GrammarLoader.this.getSAXParserFactory(), GrammarLoader.this.getPool());
                        grammarReaderArr3[0] = tREXGrammarReader;
                    } else if ("http://www.thaiopensource.com/trex".equals(str) || str.equals("")) {
                        GrammarReader[] grammarReaderArr4 = grammarReaderArr;
                        tREXGrammarReader = new TREXGrammarReader(GrammarLoader.this.getController(), GrammarLoader.this.getSAXParserFactory(), GrammarLoader.this.getPool());
                        grammarReaderArr4[0] = tREXGrammarReader;
                    } else if (GrammarLoader.this.strictCheck) {
                        Schema rELAXNGSchema4Schema = RELAXNGReader.getRELAXNGSchema4Schema();
                        grammarReaderArr[0] = new RELAXNGCompReader(GrammarLoader.this.getController(), new SAXParserFactoryImpl(GrammarLoader.this.getSAXParserFactory(), rELAXNGSchema4Schema), GrammarLoader.this.getPool());
                        contentHandler = setupPipeline(rELAXNGSchema4Schema);
                    } else {
                        GrammarReader[] grammarReaderArr5 = grammarReaderArr;
                        tREXGrammarReader = new RELAXNGCompReader(GrammarLoader.this.getController(), GrammarLoader.this.getSAXParserFactory(), GrammarLoader.this.getPool());
                        grammarReaderArr5[0] = tREXGrammarReader;
                    }
                    contentHandler = tREXGrammarReader;
                } else if (GrammarLoader.this.strictCheck) {
                    Schema xmlSchemaForXmlSchema = XMLSchemaReader.getXmlSchemaForXmlSchema();
                    grammarReaderArr[0] = new XMLSchemaReader(GrammarLoader.this.getController(), new SAXParserFactoryImpl(GrammarLoader.this.getSAXParserFactory(), xmlSchemaForXmlSchema), GrammarLoader.this.getPool());
                    contentHandler = setupPipeline(xmlSchemaForXmlSchema);
                } else {
                    GrammarReader[] grammarReaderArr6 = grammarReaderArr;
                    tREXGrammarReader = new XMLSchemaReader(GrammarLoader.this.getController(), GrammarLoader.this.getSAXParserFactory(), GrammarLoader.this.getPool());
                    grammarReaderArr6[0] = tREXGrammarReader;
                    contentHandler = tREXGrammarReader;
                }
                contentHandler.setDocumentLocator(this.locator);
                contentHandler.startDocument();
                for (int i10 = 0; i10 < this.prefixes.size(); i10++) {
                    String[] strArr = this.prefixes.get(i10);
                    contentHandler.startPrefixMapping(strArr[0], strArr[1]);
                }
                contentHandler.startElement(str, str2, str3, attributes);
                xMLReader.setContentHandler(contentHandler);
            }

            @Override // org.xml.sax.helpers.DefaultHandler, org.xml.sax.ContentHandler
            public void startPrefixMapping(String str, String str2) {
                this.prefixes.add(new String[]{str, str2});
            }
        });
        xMLReader.setErrorHandler(getController());
        xMLReader.setEntityResolver(getController());
        if (z10) {
            xMLReader.parse((String) obj);
        } else {
            xMLReader.parse((InputSource) obj);
        }
        if (getController().hadError()) {
            return null;
        }
        return grammarReaderArr[0].getResultAsGrammar();
    }

    private boolean hasDTDextension(String str) {
        int length;
        if (str != null && (length = str.length() - 4) >= 0) {
            return str.substring(length).equalsIgnoreCase(".dtd");
        }
        return false;
    }

    public static Grammar loadSchema(String str) throws ParserConfigurationException, SAXException, IOException {
        try {
            return loadSchema(str, new ThrowController(), (SAXParserFactory) null);
        } catch (GrammarLoaderException e10) {
            throw e10.f9373e;
        }
    }

    public static Grammar loadSchema(String str, GrammarReaderController grammarReaderController) throws ParserConfigurationException, SAXException, IOException {
        GrammarLoader grammarLoader = new GrammarLoader();
        grammarLoader.setController(grammarReaderController);
        return grammarLoader.parse(str);
    }

    public static Grammar loadSchema(String str, GrammarReaderController grammarReaderController, SAXParserFactory sAXParserFactory) throws ParserConfigurationException, SAXException, IOException {
        GrammarLoader grammarLoader = new GrammarLoader();
        grammarLoader.setController(grammarReaderController);
        grammarLoader.setSAXParserFactory(sAXParserFactory);
        return grammarLoader.parse(str);
    }

    public static Grammar loadSchema(InputSource inputSource) throws ParserConfigurationException, SAXException, IOException {
        try {
            return loadSchema(inputSource, new ThrowController(), (SAXParserFactory) null);
        } catch (GrammarLoaderException e10) {
            throw e10.f9373e;
        }
    }

    public static Grammar loadSchema(InputSource inputSource, GrammarReaderController grammarReaderController) throws ParserConfigurationException, SAXException, IOException {
        GrammarLoader grammarLoader = new GrammarLoader();
        grammarLoader.setController(grammarReaderController);
        return grammarLoader.parse(inputSource);
    }

    public static Grammar loadSchema(InputSource inputSource, GrammarReaderController grammarReaderController, SAXParserFactory sAXParserFactory) throws ParserConfigurationException, SAXException, IOException {
        GrammarLoader grammarLoader = new GrammarLoader();
        grammarLoader.setController(grammarReaderController);
        grammarLoader.setSAXParserFactory(sAXParserFactory);
        return grammarLoader.parse(inputSource);
    }

    public static REDocumentDeclaration loadVGM(String str) throws ParserConfigurationException, SAXException, IOException {
        try {
            return loadVGM(str, new ThrowController(), (SAXParserFactory) null);
        } catch (GrammarLoaderException e10) {
            throw e10.f9373e;
        }
    }

    public static REDocumentDeclaration loadVGM(String str, GrammarReaderController grammarReaderController, SAXParserFactory sAXParserFactory) throws ParserConfigurationException, SAXException, IOException {
        Grammar grammarLoadSchema = loadSchema(str, grammarReaderController, sAXParserFactory);
        if (grammarLoadSchema != null) {
            return wrapByVGM(grammarLoadSchema);
        }
        return null;
    }

    public static REDocumentDeclaration loadVGM(InputSource inputSource) throws ParserConfigurationException, SAXException, IOException {
        try {
            return loadVGM(inputSource, new ThrowController(), (SAXParserFactory) null);
        } catch (GrammarLoaderException e10) {
            throw e10.f9373e;
        }
    }

    public static REDocumentDeclaration loadVGM(InputSource inputSource, GrammarReaderController grammarReaderController, SAXParserFactory sAXParserFactory) throws ParserConfigurationException, SAXException, IOException {
        Grammar grammarLoadSchema = loadSchema(inputSource, grammarReaderController, sAXParserFactory);
        if (grammarLoadSchema != null) {
            return wrapByVGM(grammarLoadSchema);
        }
        return null;
    }

    private static REDocumentDeclaration wrapByVGM(Grammar grammar) {
        return grammar instanceof XMLSchemaGrammar ? new XSREDocDecl((XMLSchemaGrammar) grammar) : new REDocumentDeclaration(grammar);
    }

    public Controller getController() {
        if (this.controller == null) {
            this.controller = new Controller(new GrammarReaderController() { // from class: com.ctc.wstx.shaded.msv_core.reader.util.GrammarLoader.1
                @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController
                public void error(Locator[] locatorArr, String str, Exception exc) {
                }

                @Override // org.xml.sax.EntityResolver
                public InputSource resolveEntity(String str, String str2) {
                    return null;
                }

                @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController
                public void warning(Locator[] locatorArr, String str) {
                }
            });
        }
        return this.controller;
    }

    public ExpressionPool getPool() {
        ExpressionPool expressionPool = this.pool;
        return expressionPool == null ? new ExpressionPool() : expressionPool;
    }

    public SAXParserFactory getSAXParserFactory() {
        if (this.factory == null) {
            SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
            this.factory = sAXParserFactoryNewInstance;
            sAXParserFactoryNewInstance.setNamespaceAware(true);
        }
        return this.factory;
    }

    public boolean getStrictCheck() {
        return this.strictCheck;
    }

    public Grammar parse(String str) throws ParserConfigurationException, SAXException, IOException {
        return _loadSchema(str);
    }

    public Grammar parse(InputSource inputSource) throws ParserConfigurationException, SAXException, IOException {
        return _loadSchema(inputSource);
    }

    public REDocumentDeclaration parseVGM(String str) throws ParserConfigurationException, SAXException, IOException {
        Grammar grammar_loadSchema = _loadSchema(str);
        if (grammar_loadSchema == null) {
            return null;
        }
        return new REDocumentDeclaration(grammar_loadSchema);
    }

    public REDocumentDeclaration parseVGM(InputSource inputSource) throws ParserConfigurationException, SAXException, IOException {
        Grammar grammar_loadSchema = _loadSchema(inputSource);
        if (grammar_loadSchema == null) {
            return null;
        }
        return new REDocumentDeclaration(grammar_loadSchema);
    }

    public void setController(GrammarReaderController grammarReaderController) {
        this.controller = new Controller(grammarReaderController);
    }

    public void setPool(ExpressionPool expressionPool) {
        this.pool = expressionPool;
    }

    public void setSAXParserFactory(SAXParserFactory sAXParserFactory) {
        this.factory = sAXParserFactory;
    }

    public void setStrictCheck(boolean z10) {
        this.strictCheck = z10;
    }
}
