package com.ctc.wstx.shaded.msv.org_isorelax.verifier.impl;

import com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierConfigurationException;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierFilter;
import com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierHandler;
import java.io.File;
import java.io.IOException;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.parsers.SAXParserFactory;
import org.w3c.dom.Node;
import org.xml.sax.EntityResolver;
import org.xml.sax.ErrorHandler;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;
import org.xml.sax.SAXNotRecognizedException;
import org.xml.sax.SAXNotSupportedException;
import org.xml.sax.SAXParseException;
import org.xml.sax.XMLReader;

/* JADX INFO: loaded from: classes.dex */
public abstract class VerifierImpl implements Verifier {
    protected EntityResolver entityResolver;
    protected ErrorHandler errorHandler = new ErrorHandler() { // from class: com.ctc.wstx.shaded.msv.org_isorelax.verifier.impl.VerifierImpl.1
        @Override // org.xml.sax.ErrorHandler
        public void error(SAXParseException sAXParseException) {
        }

        @Override // org.xml.sax.ErrorHandler
        public void fatalError(SAXParseException sAXParseException) {
        }

        @Override // org.xml.sax.ErrorHandler
        public void warning(SAXParseException sAXParseException) {
        }
    };
    private VerifierFilter filter;
    protected XMLReader reader;

    public VerifierImpl() throws VerifierConfigurationException {
        prepareXMLReader();
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public Object getProperty(String str) throws SAXNotRecognizedException, SAXNotSupportedException {
        throw new SAXNotRecognizedException(str);
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public VerifierFilter getVerifierFilter() throws SAXException {
        if (this.filter == null) {
            this.filter = new VerifierFilterImpl(this);
        }
        return this.filter;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public abstract VerifierHandler getVerifierHandler() throws SAXException;

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public boolean isFeature(String str) throws SAXNotRecognizedException, SAXNotSupportedException {
        if (Verifier.FEATURE_HANDLER.equals(str) || Verifier.FEATURE_FILTER.equals(str)) {
            return true;
        }
        throw new SAXNotRecognizedException(str);
    }

    public void prepareXMLReader() throws VerifierConfigurationException {
        try {
            SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
            sAXParserFactoryNewInstance.setNamespaceAware(true);
            this.reader = sAXParserFactoryNewInstance.newSAXParser().getXMLReader();
        } catch (ParserConfigurationException e10) {
            throw new VerifierConfigurationException(e10);
        } catch (SAXException e11) {
            throw new VerifierConfigurationException(e11);
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public void setEntityResolver(EntityResolver entityResolver) {
        this.entityResolver = entityResolver;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public void setErrorHandler(ErrorHandler errorHandler) {
        this.errorHandler = errorHandler;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public void setFeature(String str, boolean z10) throws SAXNotRecognizedException, SAXNotSupportedException {
        throw new SAXNotRecognizedException(str);
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public void setProperty(String str, Object obj) throws SAXNotRecognizedException, SAXNotSupportedException {
        throw new SAXNotRecognizedException(str);
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public boolean verify(File file) throws SAXException, IOException {
        String strReplace = "file:" + file.getAbsolutePath();
        if (File.separatorChar == '\\') {
            strReplace = strReplace.replace('\\', '/');
        }
        return verify(new InputSource(strReplace));
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public boolean verify(String str) throws SAXException, IOException {
        return verify(new InputSource(str));
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public boolean verify(Node node) throws SAXException {
        SAXEventGenerator sAXEventGenerator = new SAXEventGenerator(node);
        sAXEventGenerator.setDocumentEmulation(true);
        sAXEventGenerator.setErrorHandler(this.errorHandler);
        VerifierHandler verifierHandler = getVerifierHandler();
        sAXEventGenerator.makeEvent(verifierHandler);
        return verifierHandler.isValid();
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.verifier.Verifier
    public boolean verify(InputSource inputSource) throws SAXException, IOException {
        VerifierHandler verifierHandler = getVerifierHandler();
        this.reader.setErrorHandler(this.errorHandler);
        EntityResolver entityResolver = this.entityResolver;
        if (entityResolver != null) {
            this.reader.setEntityResolver(entityResolver);
        }
        this.reader.setContentHandler(verifierHandler);
        this.reader.parse(inputSource);
        return verifierHandler.isValid();
    }
}
