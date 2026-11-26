package com.ctc.wstx.shaded.msv.org_isorelax.verifier.impl;

import com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.DOMVisitorException;
import com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor;
import com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.UDOM;
import com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.UDOMVisitor;
import com.ctc.wstx.shaded.msv.org_jp_gr_xml.sax.DeclHandlerBase;
import com.ctc.wstx.shaded.msv.org_jp_gr_xml.sax.LexicalHandlerBase;
import org.w3c.dom.Attr;
import org.w3c.dom.CDATASection;
import org.w3c.dom.Comment;
import org.w3c.dom.Document;
import org.w3c.dom.DocumentFragment;
import org.w3c.dom.DocumentType;
import org.w3c.dom.Element;
import org.w3c.dom.Entity;
import org.w3c.dom.EntityReference;
import org.w3c.dom.NamedNodeMap;
import org.w3c.dom.Node;
import org.w3c.dom.Notation;
import org.w3c.dom.ProcessingInstruction;
import org.w3c.dom.Text;
import org.xml.sax.ContentHandler;
import org.xml.sax.DTDHandler;
import org.xml.sax.ErrorHandler;
import org.xml.sax.SAXException;
import org.xml.sax.SAXParseException;
import org.xml.sax.ext.DeclHandler;
import org.xml.sax.ext.LexicalHandler;
import org.xml.sax.helpers.AttributesImpl;
import org.xml.sax.helpers.DefaultHandler;
import org.xml.sax.helpers.LocatorImpl;
import org.xml.sax.helpers.NamespaceSupport;

/* JADX INFO: loaded from: classes.dex */
public class SAXEventGenerator implements IDOMVisitor {
    private ContentHandler content_;
    private DeclHandler decl_;
    private DTDHandler dtd_;
    private ErrorHandler error_;
    private LexicalHandler lexical_;
    private final NamespaceSupport namespace_ = new NamespaceSupport();
    private boolean needDocumentEmulation_ = true;
    private String publicID_;
    private Node root_;
    private String systemID_;

    public SAXEventGenerator(Node node) {
        this.root_ = node;
        DefaultHandler defaultHandler = new DefaultHandler();
        this.dtd_ = defaultHandler;
        this.content_ = defaultHandler;
        this.error_ = defaultHandler;
        this.lexical_ = new LexicalHandlerBase();
        this.decl_ = new DeclHandlerBase();
    }

    private void _errorReport(String str) throws DOMVisitorException {
        _errorReport(new SAXParseException(str, this.publicID_, this.systemID_, -1, -1));
    }

    private void _errorReport(SAXException sAXException) throws DOMVisitorException {
        SAXParseException sAXParseException;
        SAXException sAXException2;
        try {
            if (sAXException instanceof SAXParseException) {
                sAXParseException = (SAXParseException) sAXException;
                sAXException2 = sAXException;
            } else {
                sAXException2 = sAXException;
                sAXParseException = new SAXParseException(sAXException.getMessage(), this.publicID_, this.systemID_, -1, -1, sAXException2);
            }
            this.error_.fatalError(sAXParseException);
            throw new DOMVisitorException(sAXException2);
        } catch (SAXException e10) {
            throw new DOMVisitorException(e10);
        }
    }

    private void _handleDoctype(DocumentType documentType) {
        if (documentType == null) {
            return;
        }
        try {
            String systemId = documentType.getSystemId();
            String publicId = documentType.getPublicId();
            String internalSubset = documentType.getInternalSubset();
            if (systemId == null) {
                _handleEntities(documentType);
                return;
            }
            this.lexical_.startDTD(documentType.getName(), publicId, systemId);
            if (internalSubset == null) {
                this.lexical_.endDTD();
                _handleEntities(documentType);
            } else {
                _handleEntities(documentType);
                this.lexical_.endDTD();
            }
        } catch (SAXException e10) {
            _errorReport(e10);
        }
    }

    private void _handleEntities(DocumentType documentType) {
        try {
            NamedNodeMap entities = documentType.getEntities();
            int length = entities.getLength();
            for (int i10 = 0; i10 < length; i10++) {
                Entity entity = (Entity) entities.item(i10);
                String publicId = entity.getPublicId();
                String systemId = entity.getSystemId();
                String notationName = entity.getNotationName();
                if (publicId == null && systemId == null) {
                    _handleInternalEntity(entity);
                } else {
                    _handleExternalEntity(entity.getNodeName(), publicId, systemId, notationName);
                }
            }
            NamedNodeMap notations = documentType.getNotations();
            int length2 = notations.getLength();
            for (int i11 = 0; i11 < length2; i11++) {
                Notation notation = (Notation) notations.item(i11);
                this.dtd_.notationDecl(notation.getNodeName(), notation.getPublicId(), notation.getSystemId());
            }
        } catch (SAXException e10) {
            _errorReport(e10);
        }
    }

    private void _handleExternalEntity(String str, String str2, String str3, String str4) {
        try {
            if (str4 == null) {
                this.decl_.externalEntityDecl(str, str2, str3);
            } else {
                this.dtd_.unparsedEntityDecl(str, str2, str3, str4);
            }
        } catch (SAXException e10) {
            _errorReport(e10);
        }
    }

    private void _handleInternalEntity(Entity entity) {
        try {
            this.decl_.internalEntityDecl(entity.getNodeName(), UDOM.getXMLText(entity));
        } catch (SAXException e10) {
            _errorReport(e10);
        }
    }

    private void _handleLocator() {
        String str = this.systemID_;
        if (str == null && this.publicID_ == null) {
            return;
        }
        _locatorEvent(str, this.publicID_);
    }

    private void _locatorEvent(String str, String str2) {
        LocatorImpl locatorImpl = new LocatorImpl();
        locatorImpl.setSystemId(this.systemID_);
        locatorImpl.setPublicId(this.publicID_);
        locatorImpl.setLineNumber(-1);
        locatorImpl.setColumnNumber(-1);
        this.content_.setDocumentLocator(locatorImpl);
    }

    public void emulateEndDocument() {
        try {
            this.content_.endDocument();
        } catch (SAXException e10) {
            _errorReport(e10);
        }
    }

    public void emulateStartDocument() {
        try {
            _handleLocator();
            this.content_.startDocument();
        } catch (SAXException e10) {
            _errorReport(e10);
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(Attr attr) {
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(CDATASection cDATASection) {
        try {
            this.lexical_.startCDATA();
            String data = cDATASection.getData();
            this.content_.characters(data.toCharArray(), 0, data.length());
            this.lexical_.endCDATA();
        } catch (SAXException e10) {
            _errorReport(e10);
        }
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(Comment comment) {
        try {
            String data = comment.getData();
            this.lexical_.comment(data.toCharArray(), 0, data.length());
        } catch (SAXException e10) {
            _errorReport(e10);
        }
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(Document document) {
        try {
            _handleLocator();
            this.content_.startDocument();
            _handleDoctype(document.getDoctype());
            return true;
        } catch (SAXException e10) {
            _errorReport(e10);
            return true;
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(DocumentFragment documentFragment) {
        return true;
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(DocumentType documentType) {
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(Element element) {
        try {
            this.namespace_.pushContext();
            String namespaceURI = element.getNamespaceURI();
            if (namespaceURI == null) {
                namespaceURI = "";
            }
            String localName = element.getLocalName();
            String tagName = element.getTagName();
            if (localName == null) {
                localName = tagName;
            }
            NamedNodeMap attributes = element.getAttributes();
            AttributesImpl attributesImpl = new AttributesImpl();
            int length = attributes.getLength();
            for (int i10 = 0; i10 < length; i10++) {
                Attr attr = (Attr) attributes.item(i10);
                String namespaceURI2 = attr.getNamespaceURI();
                if (namespaceURI2 == null) {
                    namespaceURI2 = "";
                }
                String localName2 = attr.getLocalName();
                String name = attr.getName();
                if (localName2 == null) {
                    localName2 = name;
                }
                String value = attr.getValue();
                if (name.startsWith("xmlns:")) {
                    int iIndexOf = name.indexOf(58);
                    String strSubstring = iIndexOf == -1 ? "" : name.substring(iIndexOf + 1);
                    if (this.namespace_.declarePrefix(strSubstring, value)) {
                        this.content_.startPrefixMapping(strSubstring, value);
                    } else {
                        _errorReport("bad prefix = " + strSubstring);
                    }
                } else {
                    attributesImpl.addAttribute(namespaceURI2, localName2, name, "CDATA", value);
                }
            }
            this.content_.startElement(namespaceURI, localName, tagName, attributesImpl);
            return true;
        } catch (SAXException e10) {
            _errorReport(e10);
            return true;
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(Entity entity) {
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(EntityReference entityReference) {
        try {
            this.lexical_.startEntity(entityReference.getNodeName());
            return true;
        } catch (SAXException e10) {
            _errorReport(e10);
            return true;
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(Node node) {
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(Notation notation) {
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(ProcessingInstruction processingInstruction) {
        try {
            this.content_.processingInstruction(processingInstruction.getTarget(), processingInstruction.getData());
            return false;
        } catch (SAXException e10) {
            _errorReport(e10);
            return false;
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public boolean enter(Text text) {
        try {
            String data = text.getData();
            this.content_.characters(data.toCharArray(), 0, data.length());
        } catch (SAXException e10) {
            _errorReport(e10);
        }
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(Attr attr) {
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(CDATASection cDATASection) {
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(Comment comment) {
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(Document document) {
        try {
            this.content_.endDocument();
        } catch (SAXException e10) {
            _errorReport(e10);
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(DocumentFragment documentFragment) {
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(DocumentType documentType) {
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(Element element) {
        try {
            String namespaceURI = element.getNamespaceURI();
            if (namespaceURI == null) {
                namespaceURI = "";
            }
            String localName = element.getLocalName();
            String tagName = element.getTagName();
            if (localName == null) {
                localName = tagName;
            }
            this.content_.endElement(namespaceURI, localName, tagName);
            this.namespace_.popContext();
        } catch (SAXException e10) {
            _errorReport(e10);
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(Entity entity) {
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(EntityReference entityReference) {
        try {
            this.lexical_.endEntity(entityReference.getNodeName());
        } catch (SAXException e10) {
            _errorReport(e10);
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(Node node) {
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(Notation notation) {
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(ProcessingInstruction processingInstruction) {
    }

    @Override // com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.IDOMVisitor
    public void leave(Text text) {
    }

    public void makeEvent() throws SAXException {
        try {
            Node node = this.root_;
            if ((node instanceof Document) || !this.needDocumentEmulation_) {
                UDOMVisitor.traverse(node, this);
                return;
            }
            emulateStartDocument();
            UDOMVisitor.traverse(this.root_, this);
            emulateEndDocument();
        } catch (DOMVisitorException e10) {
            Exception causeException = e10.getCauseException();
            if (causeException == null) {
                throw new SAXException(e10.getMessage());
            }
            if (!(causeException instanceof SAXException)) {
                throw new SAXException(e10.getMessage());
            }
            throw ((SAXException) causeException);
        }
    }

    public void makeEvent(ContentHandler contentHandler) throws SAXException {
        setContentHandler(contentHandler);
        makeEvent();
    }

    public void setContentHandler(ContentHandler contentHandler) {
        this.content_ = contentHandler;
    }

    public void setDTDHandler(DTDHandler dTDHandler) {
        this.dtd_ = dTDHandler;
    }

    public void setDeclHandler(DeclHandler declHandler) {
        this.decl_ = declHandler;
    }

    public void setDocumentEmulation(boolean z10) {
        this.needDocumentEmulation_ = z10;
    }

    public void setErrorHandler(ErrorHandler errorHandler) {
        this.error_ = errorHandler;
    }

    public void setLexicalHandler(LexicalHandler lexicalHandler) {
        this.lexical_ = lexicalHandler;
    }
}
