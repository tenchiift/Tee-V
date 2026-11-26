package com.ctc.wstx.shaded.msv.org_jp_gr_xml.sax;

import com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.DOMVisitorException;
import com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.UDOMVisitor;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.xml.sax.ContentHandler;
import org.xml.sax.DTDHandler;
import org.xml.sax.ErrorHandler;
import org.xml.sax.SAXException;
import org.xml.sax.ext.DeclHandler;
import org.xml.sax.ext.LexicalHandler;

/* JADX INFO: loaded from: classes.dex */
public class DOMSAXProducer {
    private ContentHandler content_;
    private DeclHandler decl_;
    private DTDHandler dtd_;
    private ErrorHandler error_;
    private LexicalHandler lexical_;
    private boolean needDocumentEmulation_ = true;
    private String publicID_;
    private Node root_;
    private String systemID_;

    public DOMSAXProducer(Node node) {
        this.root_ = node;
    }

    public void makeEvent() throws SAXException {
        try {
            DOMSAXProducerVisitor dOMSAXProducerVisitor = new DOMSAXProducerVisitor();
            dOMSAXProducerVisitor.setSystemID(this.systemID_);
            dOMSAXProducerVisitor.setPublicID(this.publicID_);
            dOMSAXProducerVisitor.setDTDHandler(this.dtd_);
            dOMSAXProducerVisitor.setContentHandler(this.content_);
            dOMSAXProducerVisitor.setLexicalHandler(this.lexical_);
            dOMSAXProducerVisitor.setDeclHandler(this.decl_);
            dOMSAXProducerVisitor.setErrorHandler(this.error_);
            Node node = this.root_;
            if ((node instanceof Document) || !this.needDocumentEmulation_) {
                UDOMVisitor.traverse(node, dOMSAXProducerVisitor);
                return;
            }
            dOMSAXProducerVisitor.emulateStartDocument();
            UDOMVisitor.traverse(this.root_, dOMSAXProducerVisitor);
            dOMSAXProducerVisitor.emulateEndDocument();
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
