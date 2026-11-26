package com.ctc.wstx.sax;

import a0.a;
import a9.b;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.p;
import androidx.mediarouter.media.x;
import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.dtd.DTDEventListener;
import com.ctc.wstx.exc.WstxIOException;
import com.ctc.wstx.io.DefaultInputResolver;
import com.ctc.wstx.io.InputBootstrapper;
import com.ctc.wstx.io.ReaderBootstrapper;
import com.ctc.wstx.io.StreamBootstrapper;
import com.ctc.wstx.io.SystemId;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser;
import com.ctc.wstx.sr.AttributeCollector;
import com.ctc.wstx.sr.BasicStreamReader;
import com.ctc.wstx.sr.InputElementStack;
import com.ctc.wstx.stax.WstxInputFactory;
import com.ctc.wstx.util.ExceptionUtil;
import com.ctc.wstx.util.URLUtil;
import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;
import java.net.URL;
import java.util.Locale;
import javax.xml.parsers.SAXParser;
import javax.xml.stream.XMLResolver;
import javax.xml.stream.XMLStreamException;
import org.xml.sax.AttributeList;
import org.xml.sax.Attributes;
import org.xml.sax.ContentHandler;
import org.xml.sax.DTDHandler;
import org.xml.sax.DocumentHandler;
import org.xml.sax.EntityResolver;
import org.xml.sax.ErrorHandler;
import org.xml.sax.HandlerBase;
import org.xml.sax.InputSource;
import org.xml.sax.Locator;
import org.xml.sax.Parser;
import org.xml.sax.SAXException;
import org.xml.sax.SAXNotRecognizedException;
import org.xml.sax.SAXNotSupportedException;
import org.xml.sax.SAXParseException;
import org.xml.sax.XMLReader;
import org.xml.sax.ext.Attributes2;
import org.xml.sax.ext.DeclHandler;
import org.xml.sax.ext.LexicalHandler;
import org.xml.sax.ext.Locator2;
import org.xml.sax.helpers.DefaultHandler;

/* JADX INFO: loaded from: classes.dex */
public class WstxSAXParser extends SAXParser implements Parser, XMLReader, Attributes2, Locator2, DTDEventListener {
    static final boolean FEAT_DEFAULT_NS_PREFIXES = false;
    protected AttributeCollector mAttrCollector;
    protected int mAttrCount;
    protected final ReaderConfig mConfig;
    protected ContentHandler mContentHandler;
    protected DTDHandler mDTDHandler;
    protected DeclHandler mDeclHandler;
    protected InputElementStack mElemStack;
    protected String mEncoding;
    protected EntityResolver mEntityResolver;
    protected ErrorHandler mErrorHandler;
    protected boolean mFeatNsPrefixes;
    protected LexicalHandler mLexicalHandler;
    protected int mNsCount;
    protected BasicStreamReader mScanner;
    protected boolean mStandalone;
    protected final WstxInputFactory mStaxFactory;
    protected String mXmlVersion;

    public static final class AttributesWrapper implements AttributeList {
        Attributes mAttrs;

        @Override // org.xml.sax.AttributeList
        public int getLength() {
            return this.mAttrs.getLength();
        }

        @Override // org.xml.sax.AttributeList
        public String getName(int i10) {
            String qName = this.mAttrs.getQName(i10);
            return qName == null ? this.mAttrs.getLocalName(i10) : qName;
        }

        @Override // org.xml.sax.AttributeList
        public String getType(int i10) {
            return this.mAttrs.getType(i10);
        }

        @Override // org.xml.sax.AttributeList
        public String getType(String str) {
            return this.mAttrs.getType(str);
        }

        @Override // org.xml.sax.AttributeList
        public String getValue(int i10) {
            return this.mAttrs.getValue(i10);
        }

        @Override // org.xml.sax.AttributeList
        public String getValue(String str) {
            return this.mAttrs.getValue(str);
        }

        public void setAttributes(Attributes attributes) {
            this.mAttrs = attributes;
        }
    }

    public static final class DocHandlerWrapper implements ContentHandler {
        final AttributesWrapper mAttrWrapper = new AttributesWrapper();
        final DocumentHandler mDocHandler;

        public DocHandlerWrapper(DocumentHandler documentHandler) {
            this.mDocHandler = documentHandler;
        }

        @Override // org.xml.sax.ContentHandler
        public void characters(char[] cArr, int i10, int i11) throws SAXException {
            this.mDocHandler.characters(cArr, i10, i11);
        }

        @Override // org.xml.sax.ContentHandler
        public void endDocument() throws SAXException {
            this.mDocHandler.endDocument();
        }

        @Override // org.xml.sax.ContentHandler
        public void endElement(String str, String str2, String str3) throws SAXException {
            if (str3 != null) {
                str2 = str3;
            }
            this.mDocHandler.endElement(str2);
        }

        @Override // org.xml.sax.ContentHandler
        public void endPrefixMapping(String str) {
        }

        @Override // org.xml.sax.ContentHandler
        public void ignorableWhitespace(char[] cArr, int i10, int i11) throws SAXException {
            this.mDocHandler.ignorableWhitespace(cArr, i10, i11);
        }

        @Override // org.xml.sax.ContentHandler
        public void processingInstruction(String str, String str2) throws SAXException {
            this.mDocHandler.processingInstruction(str, str2);
        }

        @Override // org.xml.sax.ContentHandler
        public void setDocumentLocator(Locator locator) {
            this.mDocHandler.setDocumentLocator(locator);
        }

        @Override // org.xml.sax.ContentHandler
        public void skippedEntity(String str) {
        }

        @Override // org.xml.sax.ContentHandler
        public void startDocument() throws SAXException {
            this.mDocHandler.startDocument();
        }

        @Override // org.xml.sax.ContentHandler
        public void startElement(String str, String str2, String str3, Attributes attributes) throws SAXException {
            if (str3 != null) {
                str2 = str3;
            }
            this.mAttrWrapper.setAttributes(attributes);
            this.mDocHandler.startElement(str2, this.mAttrWrapper);
        }

        @Override // org.xml.sax.ContentHandler
        public void startPrefixMapping(String str, String str2) {
        }
    }

    public final class ResolverProxy implements XMLResolver {
        public ResolverProxy() {
        }

        @Override // javax.xml.stream.XMLResolver
        public Object resolveEntity(String str, String str2, String str3, String str4) throws XMLStreamException {
            if (WstxSAXParser.this.mEntityResolver == null) {
                return null;
            }
            try {
                InputSource inputSourceResolveEntity = WstxSAXParser.this.mEntityResolver.resolveEntity(str, new URL(new URL(str3), str2).toExternalForm());
                if (inputSourceResolveEntity != null) {
                    InputStream byteStream = inputSourceResolveEntity.getByteStream();
                    if (byteStream != null) {
                        return byteStream;
                    }
                    Reader characterStream = inputSourceResolveEntity.getCharacterStream();
                    if (characterStream != null) {
                        return characterStream;
                    }
                }
                return null;
            } catch (IOException e10) {
                throw new WstxIOException(e10);
            } catch (Exception e11) {
                throw new XMLStreamException(e11.getMessage(), e11);
            }
        }
    }

    public WstxSAXParser() {
        this(new WstxInputFactory(), false);
    }

    public WstxSAXParser(WstxInputFactory wstxInputFactory, boolean z10) {
        this.mNsCount = 0;
        this.mStaxFactory = wstxInputFactory;
        this.mFeatNsPrefixes = z10;
        ReaderConfig readerConfigCreatePrivateConfig = wstxInputFactory.createPrivateConfig();
        this.mConfig = readerConfigCreatePrivateConfig;
        readerConfigCreatePrivateConfig.doSupportDTDs(true);
        ResolverProxy resolverProxy = new ResolverProxy();
        readerConfigCreatePrivateConfig.setDtdResolver(resolverProxy);
        readerConfigCreatePrivateConfig.setEntityResolver(resolverProxy);
        readerConfigCreatePrivateConfig.setDTDEventListener(this);
    }

    private final void fireAuxEvent(int i10, boolean z10) throws SAXException, XMLStreamException, IOException {
        if (i10 == 3) {
            this.mScanner.fireSaxPIEvent(this.mContentHandler);
            return;
        }
        if (i10 == 9) {
            if (this.mLexicalHandler != null) {
                String text = this.mScanner.getText();
                this.mLexicalHandler.startEntity(this.mScanner.getLocalName());
                this.mContentHandler.characters(text.toCharArray(), 0, text.length());
                this.mLexicalHandler.endEntity(this.mScanner.getLocalName());
                return;
            }
            ContentHandler contentHandler = this.mContentHandler;
            if (contentHandler != null) {
                contentHandler.skippedEntity(this.mScanner.getLocalName());
                return;
            }
            return;
        }
        if (i10 == 5) {
            this.mScanner.fireSaxCommentEvent(this.mLexicalHandler);
            return;
        }
        if (i10 == 6) {
            if (z10) {
                this.mScanner.fireSaxSpaceEvents(this.mContentHandler);
                return;
            }
            return;
        }
        if (i10 == 11) {
            if (this.mLexicalHandler != null) {
                this.mLexicalHandler.startDTD(this.mScanner.getDTDRootName(), this.mScanner.getDTDPublicId(), this.mScanner.getDTDSystemId());
                try {
                    this.mScanner.getDTDInfo();
                    this.mLexicalHandler.endDTD();
                    return;
                } catch (WrappedSaxException e10) {
                    throw e10.getSaxException();
                }
            }
            return;
        }
        if (i10 != 12) {
            if (i10 == 8) {
                throwSaxException("Unexpected end-of-input in ".concat(z10 ? "tree" : "prolog"));
            }
            throw new RuntimeException(r.f(i10, "Internal error: unexpected type, "));
        }
        LexicalHandler lexicalHandler = this.mLexicalHandler;
        if (lexicalHandler == null) {
            this.mScanner.fireSaxCharacterEvents(this.mContentHandler);
            return;
        }
        lexicalHandler.startCDATA();
        this.mScanner.fireSaxCharacterEvents(this.mContentHandler);
        this.mLexicalHandler.endCDATA();
    }

    private final void fireEvents() throws XMLStreamException, SAXException, IOException {
        this.mConfig.doParseLazily(false);
        while (true) {
            int next = this.mScanner.next();
            if (next == 1) {
                break;
            } else {
                fireAuxEvent(next, false);
            }
        }
        fireStartTag();
        int i10 = 1;
        while (true) {
            int next2 = this.mScanner.next();
            if (next2 == 1) {
                fireStartTag();
                i10++;
            } else if (next2 == 2) {
                this.mScanner.fireSaxEndElement(this.mContentHandler);
                i10--;
                if (i10 < 1) {
                    break;
                }
            } else if (next2 == 4) {
                this.mScanner.fireSaxCharacterEvents(this.mContentHandler);
            } else {
                fireAuxEvent(next2, true);
            }
        }
        while (true) {
            int next3 = this.mScanner.next();
            if (next3 == 8) {
                return;
            }
            if (next3 != 6) {
                fireAuxEvent(next3, false);
            }
        }
    }

    private final void fireStartTag() throws SAXException {
        this.mAttrCount = this.mAttrCollector.getCount();
        if (this.mFeatNsPrefixes) {
            this.mNsCount = this.mElemStack.getCurrentNsCount();
        }
        this.mScanner.fireSaxStartElement(this.mContentHandler, this);
    }

    private void throwNoSuchAttribute(int i10) {
        StringBuilder sbB = p.b(i10, "No attribute with index ", " (have ");
        sbB.append(this.mAttrCount + this.mNsCount);
        sbB.append(" attributes)");
        throw new IllegalArgumentException(sbB.toString());
    }

    private void throwSaxException(Exception exc) throws SAXException {
        SAXParseException sAXParseException;
        if (exc instanceof SAXParseException) {
            sAXParseException = (SAXParseException) exc;
        } else {
            SAXParseException sAXParseException2 = new SAXParseException(exc.getMessage(), this, exc);
            ExceptionUtil.setInitCause(sAXParseException2, exc);
            sAXParseException = sAXParseException2;
        }
        ErrorHandler errorHandler = this.mErrorHandler;
        if (errorHandler == null) {
            throw sAXParseException;
        }
        errorHandler.fatalError(sAXParseException);
        throw sAXParseException;
    }

    private void throwSaxException(String str) throws SAXException {
        SAXParseException sAXParseException = new SAXParseException(str, this);
        ErrorHandler errorHandler = this.mErrorHandler;
        if (errorHandler == null) {
            throw sAXParseException;
        }
        errorHandler.fatalError(sAXParseException);
        throw sAXParseException;
    }

    @Override // com.ctc.wstx.dtd.DTDEventListener
    public void attributeDecl(String str, String str2, String str3, String str4, String str5) {
        DeclHandler declHandler = this.mDeclHandler;
        if (declHandler != null) {
            try {
                declHandler.attributeDecl(str, str2, str3, str4, str5);
            } catch (SAXException e10) {
                throw new WrappedSaxException(e10);
            }
        }
    }

    @Override // com.ctc.wstx.dtd.DTDEventListener
    public void dtdComment(char[] cArr, int i10, int i11) {
        LexicalHandler lexicalHandler = this.mLexicalHandler;
        if (lexicalHandler != null) {
            try {
                lexicalHandler.comment(cArr, i10, i11);
            } catch (SAXException e10) {
                throw new WrappedSaxException(e10);
            }
        }
    }

    @Override // com.ctc.wstx.dtd.DTDEventListener
    public void dtdElementDecl(String str, String str2) {
        DeclHandler declHandler = this.mDeclHandler;
        if (declHandler != null) {
            try {
                declHandler.elementDecl(str, str2);
            } catch (SAXException e10) {
                throw new WrappedSaxException(e10);
            }
        }
    }

    @Override // com.ctc.wstx.dtd.DTDEventListener
    public void dtdExternalEntityDecl(String str, String str2, String str3) {
        DeclHandler declHandler = this.mDeclHandler;
        if (declHandler != null) {
            try {
                declHandler.externalEntityDecl(str, str2, str3);
            } catch (SAXException e10) {
                throw new WrappedSaxException(e10);
            }
        }
    }

    @Override // com.ctc.wstx.dtd.DTDEventListener
    public void dtdInternalEntityDecl(String str, String str2) {
        DeclHandler declHandler = this.mDeclHandler;
        if (declHandler != null) {
            try {
                declHandler.internalEntityDecl(str, str2);
            } catch (SAXException e10) {
                throw new WrappedSaxException(e10);
            }
        }
    }

    @Override // com.ctc.wstx.dtd.DTDEventListener
    public void dtdNotationDecl(String str, String str2, String str3, URL url) throws XMLStreamException {
        if (this.mDTDHandler != null) {
            if (str3 != null && str3.indexOf(58) < 0) {
                try {
                    str3 = URLUtil.urlFromSystemId(str3, url).toExternalForm();
                } catch (IOException e10) {
                    throw new WstxIOException(e10);
                }
            }
            try {
                this.mDTDHandler.notationDecl(str, str2, str3);
            } catch (SAXException e11) {
                throw new WrappedSaxException(e11);
            }
        }
    }

    @Override // com.ctc.wstx.dtd.DTDEventListener
    public void dtdProcessingInstruction(String str, String str2) {
        ContentHandler contentHandler = this.mContentHandler;
        if (contentHandler != null) {
            try {
                contentHandler.processingInstruction(str, str2);
            } catch (SAXException e10) {
                throw new WrappedSaxException(e10);
            }
        }
    }

    @Override // com.ctc.wstx.dtd.DTDEventListener
    public boolean dtdReportComments() {
        return this.mLexicalHandler != null;
    }

    @Override // com.ctc.wstx.dtd.DTDEventListener
    public void dtdSkippedEntity(String str) {
        ContentHandler contentHandler = this.mContentHandler;
        if (contentHandler != null) {
            try {
                contentHandler.skippedEntity(str);
            } catch (SAXException e10) {
                throw new WrappedSaxException(e10);
            }
        }
    }

    @Override // com.ctc.wstx.dtd.DTDEventListener
    public void dtdUnparsedEntityDecl(String str, String str2, String str3, String str4, URL url) throws XMLStreamException {
        if (this.mDTDHandler != null) {
            if (str3.indexOf(58) < 0) {
                try {
                    str3 = URLUtil.urlFromSystemId(str3, url).toExternalForm();
                } catch (IOException e10) {
                    throw new WstxIOException(e10);
                }
            }
            try {
                this.mDTDHandler.unparsedEntityDecl(str, str2, str3, str4);
            } catch (SAXException e11) {
                throw new WrappedSaxException(e11);
            }
        }
    }

    @Override // org.xml.sax.Locator
    public int getColumnNumber() {
        BasicStreamReader basicStreamReader = this.mScanner;
        if (basicStreamReader != null) {
            return basicStreamReader.getLocation().getColumnNumber();
        }
        return -1;
    }

    @Override // org.xml.sax.XMLReader
    public ContentHandler getContentHandler() {
        return this.mContentHandler;
    }

    @Override // org.xml.sax.XMLReader
    public DTDHandler getDTDHandler() {
        return this.mDTDHandler;
    }

    @Override // org.xml.sax.ext.Locator2
    public String getEncoding() {
        return this.mEncoding;
    }

    @Override // org.xml.sax.XMLReader
    public EntityResolver getEntityResolver() {
        return this.mEntityResolver;
    }

    @Override // org.xml.sax.XMLReader
    public ErrorHandler getErrorHandler() {
        return this.mErrorHandler;
    }

    @Override // org.xml.sax.XMLReader
    public boolean getFeature(String str) throws SAXNotRecognizedException {
        SAXFeature sAXFeatureFindByUri = SAXFeature.findByUri(str);
        if (sAXFeatureFindByUri != SAXFeature.EXTERNAL_GENERAL_ENTITIES && sAXFeatureFindByUri != SAXFeature.EXTERNAL_PARAMETER_ENTITIES) {
            if (sAXFeatureFindByUri == SAXFeature.IS_STANDALONE) {
                return this.mStandalone;
            }
            if (sAXFeatureFindByUri == SAXFeature.LEXICAL_HANDLER_PARAMETER_ENTITIES) {
                return false;
            }
            if (sAXFeatureFindByUri == SAXFeature.NAMESPACES) {
                return this.mConfig.willSupportNamespaces();
            }
            if (sAXFeatureFindByUri == SAXFeature.NAMESPACE_PREFIXES) {
                return !this.mConfig.willSupportNamespaces();
            }
            if (sAXFeatureFindByUri == SAXFeature.RESOLVE_DTD_URIS) {
                return false;
            }
            if (sAXFeatureFindByUri == SAXFeature.STRING_INTERNING) {
                return true;
            }
            if (sAXFeatureFindByUri == SAXFeature.UNICODE_NORMALIZATION_CHECKING) {
                return false;
            }
            if (sAXFeatureFindByUri == SAXFeature.USE_ATTRIBUTES2 || sAXFeatureFindByUri == SAXFeature.USE_LOCATOR2 || sAXFeatureFindByUri == SAXFeature.USE_ENTITY_RESOLVER2) {
                return true;
            }
            if (sAXFeatureFindByUri == SAXFeature.VALIDATION) {
                return this.mConfig.willValidateWithDTD();
            }
            if (sAXFeatureFindByUri == SAXFeature.XMLNS_URIS || sAXFeatureFindByUri == SAXFeature.XML_1_1) {
                return true;
            }
            throw new SAXNotRecognizedException(a.b("Feature '", str, "' not recognized"));
        }
        return this.mConfig.willSupportExternalEntities();
    }

    @Override // org.xml.sax.Attributes
    public int getIndex(String str) {
        InputElementStack inputElementStack = this.mElemStack;
        if (inputElementStack == null) {
            return -1;
        }
        return inputElementStack.findAttributeIndex(null, str);
    }

    @Override // org.xml.sax.Attributes
    public int getIndex(String str, String str2) {
        InputElementStack inputElementStack = this.mElemStack;
        if (inputElementStack == null) {
            return -1;
        }
        return inputElementStack.findAttributeIndex(str, str2);
    }

    @Override // org.xml.sax.Attributes
    public int getLength() {
        return this.mAttrCount + this.mNsCount;
    }

    @Override // org.xml.sax.Locator
    public int getLineNumber() {
        BasicStreamReader basicStreamReader = this.mScanner;
        if (basicStreamReader != null) {
            return basicStreamReader.getLocation().getLineNumber();
        }
        return -1;
    }

    @Override // org.xml.sax.Attributes
    public String getLocalName(int i10) {
        int i11 = this.mAttrCount;
        if (i10 < i11) {
            if (i10 < 0) {
                return null;
            }
            return this.mAttrCollector.getLocalName(i10);
        }
        int i12 = i10 - i11;
        if (i12 >= this.mNsCount) {
            return null;
        }
        String localNsPrefix = this.mElemStack.getLocalNsPrefix(i12);
        return (localNsPrefix == null || localNsPrefix.length() == 0) ? "xmlns" : localNsPrefix;
    }

    @Override // javax.xml.parsers.SAXParser
    public final Parser getParser() {
        return this;
    }

    @Override // javax.xml.parsers.SAXParser, org.xml.sax.XMLReader
    public Object getProperty(String str) throws SAXNotRecognizedException, SAXNotSupportedException {
        SAXProperty sAXPropertyFindByUri = SAXProperty.findByUri(str);
        if (sAXPropertyFindByUri == SAXProperty.DECLARATION_HANDLER) {
            return this.mDeclHandler;
        }
        if (sAXPropertyFindByUri == SAXProperty.DOCUMENT_XML_VERSION) {
            return this.mXmlVersion;
        }
        if (sAXPropertyFindByUri == SAXProperty.DOM_NODE) {
            return null;
        }
        if (sAXPropertyFindByUri == SAXProperty.LEXICAL_HANDLER) {
            return this.mLexicalHandler;
        }
        if (sAXPropertyFindByUri == SAXProperty.XML_STRING) {
            return null;
        }
        throw new SAXNotRecognizedException(a.b("Property '", str, "' not recognized"));
    }

    @Override // org.xml.sax.Locator
    public String getPublicId() {
        BasicStreamReader basicStreamReader = this.mScanner;
        if (basicStreamReader != null) {
            return basicStreamReader.getLocation().getPublicId();
        }
        return null;
    }

    @Override // org.xml.sax.Attributes
    public String getQName(int i10) {
        int i11 = this.mAttrCount;
        if (i10 < i11) {
            if (i10 < 0) {
                return null;
            }
            String prefix = this.mAttrCollector.getPrefix(i10);
            String localName = this.mAttrCollector.getLocalName(i10);
            return (prefix == null || prefix.length() == 0) ? localName : b.c(prefix, ":", localName);
        }
        int i12 = i10 - i11;
        if (i12 >= this.mNsCount) {
            return null;
        }
        String localNsPrefix = this.mElemStack.getLocalNsPrefix(i12);
        return (localNsPrefix == null || localNsPrefix.length() == 0) ? "xmlns" : "xmlns:".concat(localNsPrefix);
    }

    public final ReaderConfig getStaxConfig() {
        return this.mConfig;
    }

    @Override // org.xml.sax.Locator
    public String getSystemId() {
        BasicStreamReader basicStreamReader = this.mScanner;
        if (basicStreamReader != null) {
            return basicStreamReader.getLocation().getSystemId();
        }
        return null;
    }

    @Override // org.xml.sax.Attributes
    public String getType(int i10) {
        int i11 = this.mAttrCount;
        if (i10 >= i11) {
            if (i10 - i11 < this.mNsCount) {
                return "CDATA";
            }
            return null;
        }
        if (i10 < 0) {
            return null;
        }
        String attributeType = this.mElemStack.getAttributeType(i10);
        return attributeType == "ENUMERATED" ? DTDParser.TYPE_NMTOKEN : attributeType;
    }

    @Override // org.xml.sax.Attributes
    public String getType(String str) {
        return getType(getIndex(str));
    }

    @Override // org.xml.sax.Attributes
    public String getType(String str, String str2) {
        return getType(getIndex(str, str2));
    }

    @Override // org.xml.sax.Attributes
    public String getURI(int i10) {
        int i11 = this.mAttrCount;
        if (i10 >= i11) {
            if (i10 - i11 < this.mNsCount) {
                return "http://www.w3.org/2000/xmlns/";
            }
            return null;
        }
        if (i10 < 0) {
            return null;
        }
        String uri = this.mAttrCollector.getURI(i10);
        return uri == null ? "" : uri;
    }

    @Override // org.xml.sax.Attributes
    public String getValue(int i10) {
        int i11 = this.mAttrCount;
        if (i10 < i11) {
            if (i10 < 0) {
                return null;
            }
            return this.mAttrCollector.getValue(i10);
        }
        int i12 = i10 - i11;
        if (i12 >= this.mNsCount) {
            return null;
        }
        String localNsURI = this.mElemStack.getLocalNsURI(i12);
        return localNsURI == null ? "" : localNsURI;
    }

    @Override // org.xml.sax.Attributes
    public String getValue(String str) {
        return getValue(getIndex(str));
    }

    @Override // org.xml.sax.Attributes
    public String getValue(String str, String str2) {
        return getValue(getIndex(str, str2));
    }

    @Override // javax.xml.parsers.SAXParser
    public final XMLReader getXMLReader() {
        return this;
    }

    @Override // org.xml.sax.ext.Locator2
    public String getXMLVersion() {
        return this.mXmlVersion;
    }

    @Override // org.xml.sax.ext.Attributes2
    public boolean isDeclared(int i10) {
        int i11 = this.mAttrCount;
        if (i10 >= i11) {
            i10 -= i11;
            if (i10 < this.mNsCount) {
                return true;
            }
        } else if (i10 >= 0) {
            return true;
        }
        throwNoSuchAttribute(i10);
        return false;
    }

    @Override // org.xml.sax.ext.Attributes2
    public boolean isDeclared(String str) {
        return false;
    }

    @Override // org.xml.sax.ext.Attributes2
    public boolean isDeclared(String str, String str2) {
        return false;
    }

    @Override // javax.xml.parsers.SAXParser
    public boolean isNamespaceAware() {
        return this.mConfig.willSupportNamespaces();
    }

    @Override // org.xml.sax.ext.Attributes2
    public boolean isSpecified(int i10) {
        int i11 = this.mAttrCount;
        if (i10 >= i11) {
            i10 -= i11;
            if (i10 < this.mNsCount) {
                return true;
            }
        } else if (i10 >= 0) {
            return this.mAttrCollector.isSpecified(i10);
        }
        throwNoSuchAttribute(i10);
        return false;
    }

    @Override // org.xml.sax.ext.Attributes2
    public boolean isSpecified(String str) {
        int index = getIndex(str);
        if (index >= 0) {
            return isSpecified(index);
        }
        throw new IllegalArgumentException(a.b("No attribute with qName '", str, "'"));
    }

    @Override // org.xml.sax.ext.Attributes2
    public boolean isSpecified(String str, String str2) {
        int index = getIndex(str, str2);
        if (index >= 0) {
            return isSpecified(index);
        }
        throw new IllegalArgumentException(x.d("No attribute with uri ", str, ", local name '", str2, "'"));
    }

    @Override // javax.xml.parsers.SAXParser
    public boolean isValidating() {
        return this.mConfig.willValidateWithDTD();
    }

    @Override // org.xml.sax.Parser, org.xml.sax.XMLReader
    public void parse(String str) throws Throwable {
        parse(new InputSource(str));
    }

    /* JADX WARN: Code duplicated, block: B:95:0x00e0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // org.xml.sax.Parser, org.xml.sax.XMLReader
    public void parse(InputSource inputSource) throws Throwable {
        URL urlUrlFromSystemId;
        InputStream inputStreamInputStreamFromURL;
        Exception exc;
        Throwable th2;
        this.mScanner = null;
        String systemId = inputSource.getSystemId();
        ReaderConfig readerConfig = this.mConfig;
        Reader characterStream = inputSource.getCharacterStream();
        if (characterStream == null) {
            InputStream byteStream = inputSource.getByteStream();
            if (byteStream != null) {
                inputStreamInputStreamFromURL = byteStream;
                urlUrlFromSystemId = null;
            } else {
                if (systemId == null) {
                    throw new SAXException("Invalid InputSource passed: neither character or byte stream passed, nor system id specified");
                }
                try {
                    urlUrlFromSystemId = URLUtil.urlFromSystemId(systemId);
                    inputStreamInputStreamFromURL = URLUtil.inputStreamFromURL(urlUrlFromSystemId);
                } catch (IOException e10) {
                    SAXException sAXException = new SAXException(e10);
                    ExceptionUtil.setInitCause(sAXException, e10);
                    throw sAXException;
                }
            }
        } else {
            urlUrlFromSystemId = null;
            inputStreamInputStreamFromURL = null;
        }
        readerConfig.resetState();
        try {
            try {
                String encoding = inputSource.getEncoding();
                String publicId = inputSource.getPublicId();
                if (characterStream == null && encoding != null && encoding.length() > 0) {
                    characterStream = DefaultInputResolver.constructOptimizedReader(readerConfig, inputStreamInputStreamFromURL, false, encoding);
                }
                Reader reader = characterStream;
                try {
                    SystemId systemIdConstruct = SystemId.construct(systemId, urlUrlFromSystemId);
                    if (reader != null) {
                        this.mScanner = (BasicStreamReader) this.mStaxFactory.createSR(readerConfig, systemIdConstruct, (InputBootstrapper) ReaderBootstrapper.getInstance(publicId, systemIdConstruct, reader, encoding), false, false);
                    } else {
                        this.mScanner = (BasicStreamReader) this.mStaxFactory.createSR(readerConfig, systemIdConstruct, (InputBootstrapper) StreamBootstrapper.getInstance(publicId, systemIdConstruct, inputStreamInputStreamFromURL), false, false);
                    }
                    String encoding2 = this.mScanner.getEncoding();
                    if (encoding2 == null) {
                        encoding2 = this.mScanner.getCharacterEncodingScheme();
                    }
                    this.mEncoding = encoding2;
                    this.mXmlVersion = this.mScanner.getVersion();
                    this.mStandalone = this.mScanner.standaloneSet();
                    this.mAttrCollector = this.mScanner.getAttributeCollector();
                    this.mElemStack = this.mScanner.getInputElementStack();
                    ContentHandler contentHandler = this.mContentHandler;
                    if (contentHandler != null) {
                        contentHandler.setDocumentLocator(this);
                        this.mContentHandler.startDocument();
                    }
                    fireEvents();
                    BasicStreamReader basicStreamReader = this.mScanner;
                    if (basicStreamReader != null) {
                        this.mScanner = null;
                        try {
                            basicStreamReader.close();
                        } catch (XMLStreamException unused) {
                        }
                    }
                    if (reader != null) {
                        try {
                            reader.close();
                        } catch (IOException unused2) {
                        }
                    }
                    if (inputStreamInputStreamFromURL != null) {
                        try {
                            inputStreamInputStreamFromURL.close();
                        } catch (IOException unused3) {
                        }
                    }
                } catch (Exception e11) {
                    exc = e11;
                    characterStream = reader;
                    throwSaxException(exc);
                    BasicStreamReader basicStreamReader2 = this.mScanner;
                    if (basicStreamReader2 != null) {
                        this.mScanner = null;
                        try {
                            basicStreamReader2.close();
                        } catch (XMLStreamException unused4) {
                        }
                    }
                    if (characterStream != null) {
                        try {
                            characterStream.close();
                        } catch (IOException unused5) {
                        }
                    }
                    if (inputStreamInputStreamFromURL != null) {
                        inputStreamInputStreamFromURL.close();
                    }
                } catch (Throwable th3) {
                    th2 = th3;
                    characterStream = reader;
                    BasicStreamReader basicStreamReader3 = this.mScanner;
                    if (basicStreamReader3 != null) {
                        this.mScanner = null;
                        try {
                            basicStreamReader3.close();
                        } catch (XMLStreamException unused6) {
                        }
                    }
                    if (characterStream != null) {
                        try {
                            characterStream.close();
                        } catch (IOException unused7) {
                        }
                    }
                    if (inputStreamInputStreamFromURL == null) {
                        throw th2;
                    }
                    try {
                        inputStreamInputStreamFromURL.close();
                        throw th2;
                    } catch (IOException unused8) {
                        throw th2;
                    }
                }
            } catch (Throwable th4) {
                th2 = th4;
            }
        } catch (Exception e12) {
            exc = e12;
        }
        ContentHandler contentHandler2 = this.mContentHandler;
        if (contentHandler2 != null) {
            contentHandler2.endDocument();
        }
    }

    @Override // javax.xml.parsers.SAXParser
    public void parse(InputSource inputSource, HandlerBase handlerBase) throws Throwable {
        if (handlerBase != null) {
            if (this.mContentHandler == null) {
                setDocumentHandler(handlerBase);
            }
            if (this.mEntityResolver == null) {
                setEntityResolver(handlerBase);
            }
            if (this.mErrorHandler == null) {
                setErrorHandler(handlerBase);
            }
            if (this.mDTDHandler == null) {
                setDTDHandler(handlerBase);
            }
        }
        parse(inputSource);
    }

    @Override // javax.xml.parsers.SAXParser
    public void parse(InputSource inputSource, DefaultHandler defaultHandler) throws Throwable {
        if (defaultHandler != null) {
            if (this.mContentHandler == null) {
                setContentHandler(defaultHandler);
            }
            if (this.mEntityResolver == null) {
                setEntityResolver(defaultHandler);
            }
            if (this.mErrorHandler == null) {
                setErrorHandler(defaultHandler);
            }
            if (this.mDTDHandler == null) {
                setDTDHandler(defaultHandler);
            }
        }
        parse(inputSource);
    }

    @Override // org.xml.sax.XMLReader
    public void setContentHandler(ContentHandler contentHandler) {
        this.mContentHandler = contentHandler;
    }

    @Override // org.xml.sax.Parser, org.xml.sax.XMLReader
    public void setDTDHandler(DTDHandler dTDHandler) {
        this.mDTDHandler = dTDHandler;
    }

    @Override // org.xml.sax.Parser
    public void setDocumentHandler(DocumentHandler documentHandler) {
        setContentHandler(new DocHandlerWrapper(documentHandler));
    }

    @Override // org.xml.sax.Parser, org.xml.sax.XMLReader
    public void setEntityResolver(EntityResolver entityResolver) {
        this.mEntityResolver = entityResolver;
    }

    @Override // org.xml.sax.Parser, org.xml.sax.XMLReader
    public void setErrorHandler(ErrorHandler errorHandler) {
        this.mErrorHandler = errorHandler;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x003d  */
    /* JADX WARN: Code duplicated, block: B:49:0x006c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:50:0x006e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:51:0x006f  */
    /* JADX WARN: Code duplicated, block: B:53:0x0090  */
    /* JADX WARN: Instruction removed from duplicated block: B:51:0x006f, please report this as an issue */
    @Override // org.xml.sax.XMLReader
    public void setFeature(String str, boolean z10) throws SAXNotRecognizedException, SAXNotSupportedException {
        boolean z11;
        SAXFeature sAXFeatureFindByUri = SAXFeature.findByUri(str);
        boolean z12 = false;
        if (sAXFeatureFindByUri != SAXFeature.EXTERNAL_GENERAL_ENTITIES) {
            if (sAXFeatureFindByUri != SAXFeature.EXTERNAL_PARAMETER_ENTITIES) {
                if (sAXFeatureFindByUri == SAXFeature.IS_STANDALONE) {
                    z11 = false;
                    z12 = true;
                } else if (sAXFeatureFindByUri != SAXFeature.LEXICAL_HANDLER_PARAMETER_ENTITIES) {
                    if (sAXFeatureFindByUri == SAXFeature.NAMESPACES) {
                        this.mConfig.doSupportNamespaces(z10);
                    } else if (sAXFeatureFindByUri == SAXFeature.NAMESPACE_PREFIXES) {
                        this.mFeatNsPrefixes = z10;
                    } else if (sAXFeatureFindByUri != SAXFeature.RESOLVE_DTD_URIS) {
                        if (sAXFeatureFindByUri == SAXFeature.STRING_INTERNING) {
                            z11 = !z10;
                        } else if (sAXFeatureFindByUri == SAXFeature.UNICODE_NORMALIZATION_CHECKING) {
                            z11 = z10;
                        } else {
                            if (sAXFeatureFindByUri != SAXFeature.USE_ATTRIBUTES2 && sAXFeatureFindByUri != SAXFeature.USE_LOCATOR2 && sAXFeatureFindByUri != SAXFeature.USE_ENTITY_RESOLVER2) {
                                if (sAXFeatureFindByUri == SAXFeature.VALIDATION) {
                                    this.mConfig.doValidateWithDTD(z10);
                                } else if (sAXFeatureFindByUri == SAXFeature.XMLNS_URIS) {
                                    z11 = !z10;
                                } else if (sAXFeatureFindByUri != SAXFeature.XML_1_1) {
                                    throw new SAXNotRecognizedException(a.b("Feature '", str, "' not recognized"));
                                }
                            }
                            z11 = false;
                            z12 = true;
                        }
                    }
                }
            }
            if (!z12) {
                throw new SAXNotSupportedException(a.b("Feature '", str, "' is read-only, can not be modified"));
            }
            if (z11) {
                throw new SAXNotSupportedException("Trying to set invalid value for feature '" + str + "', '" + z10 + "'");
            }
            return;
        }
        this.mConfig.doSupportExternalEntities(z10);
        z11 = false;
        if (!z12) {
            throw new SAXNotSupportedException(a.b("Feature '", str, "' is read-only, can not be modified"));
        }
        if (z11) {
            return;
        }
        throw new SAXNotSupportedException("Trying to set invalid value for feature '" + str + "', '" + z10 + "'");
    }

    @Override // org.xml.sax.Parser
    public void setLocale(Locale locale) {
    }

    @Override // javax.xml.parsers.SAXParser, org.xml.sax.XMLReader
    public void setProperty(String str, Object obj) throws SAXNotRecognizedException, SAXNotSupportedException {
        SAXProperty sAXPropertyFindByUri = SAXProperty.findByUri(str);
        if (sAXPropertyFindByUri == SAXProperty.DECLARATION_HANDLER) {
            this.mDeclHandler = (DeclHandler) obj;
            return;
        }
        if (sAXPropertyFindByUri != SAXProperty.DOCUMENT_XML_VERSION && sAXPropertyFindByUri != SAXProperty.DOM_NODE) {
            if (sAXPropertyFindByUri == SAXProperty.LEXICAL_HANDLER) {
                this.mLexicalHandler = (LexicalHandler) obj;
                return;
            } else if (sAXPropertyFindByUri != SAXProperty.XML_STRING) {
                throw new SAXNotRecognizedException(a.b("Property '", str, "' not recognized"));
            }
        }
        throw new SAXNotSupportedException(a.b("Property '", str, "' is read-only, can not be modified"));
    }
}
