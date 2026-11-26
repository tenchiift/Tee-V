package com.ctc.wstx.shaded.msv_core.util.xml;

import org.w3c.dom.Attr;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.xml.sax.ContentHandler;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.AttributesImpl;
import org.xml.sax.helpers.LocatorImpl;

/* JADX INFO: loaded from: classes.dex */
public class SAXEventGenerator {

    public static class SAXWrapper extends RuntimeException {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        SAXException f9374e;

        public SAXWrapper(SAXException sAXException) {
            this.f9374e = sAXException;
        }
    }

    public static void parse(Document document, final ContentHandler contentHandler) throws SAXException {
        DOMVisitor dOMVisitor = new DOMVisitor() { // from class: com.ctc.wstx.shaded.msv_core.util.xml.SAXEventGenerator.1
            @Override // com.ctc.wstx.shaded.msv_core.util.xml.DOMVisitor
            public void visit(Element element) {
                String str;
                int length = element.getAttributes().getLength();
                AttributesImpl attributesImpl = new AttributesImpl();
                int i10 = 0;
                while (true) {
                    str = "";
                    if (i10 >= length) {
                        try {
                            break;
                        } catch (SAXException e10) {
                            throw new SAXWrapper(e10);
                        }
                    }
                    Attr attr = (Attr) element.getAttributes().item(i10);
                    String namespaceURI = attr.getNamespaceURI();
                    String localName = attr.getLocalName();
                    str = namespaceURI != null ? namespaceURI : "";
                    if (localName == null) {
                        localName = attr.getName();
                    }
                    attributesImpl.addAttribute(str, localName, attr.getName(), null, attr.getValue());
                    i10++;
                }
                String namespaceURI2 = element.getNamespaceURI();
                String localName2 = element.getLocalName();
                if (namespaceURI2 != null) {
                    str = namespaceURI2;
                }
                if (localName2 == null) {
                    localName2 = element.getNodeName();
                }
                contentHandler.startElement(str, localName2, element.getNodeName(), attributesImpl);
                super.visit(element);
                contentHandler.endElement(str, localName2, element.getNodeName());
            }

            @Override // com.ctc.wstx.shaded.msv_core.util.xml.DOMVisitor
            public void visitNode(Node node) {
                if (node.getNodeType() == 3 || node.getNodeType() == 4) {
                    String nodeValue = node.getNodeValue();
                    try {
                        contentHandler.characters(nodeValue.toCharArray(), 0, nodeValue.length());
                    } catch (SAXException e10) {
                        throw new SAXWrapper(e10);
                    }
                }
                super.visitNode(node);
            }
        };
        contentHandler.setDocumentLocator(new LocatorImpl());
        contentHandler.startDocument();
        try {
            dOMVisitor.visit(document);
            contentHandler.endDocument();
        } catch (SAXWrapper e10) {
            throw e10.f9374e;
        }
    }
}
