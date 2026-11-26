package com.ctc.wstx.shaded.msv_core.util.xml;

import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

/* JADX INFO: loaded from: classes.dex */
public abstract class DOMVisitor {
    public void visit(Document document) {
        visit(document.getDocumentElement());
    }

    public void visit(Element element) {
        NodeList childNodes = element.getChildNodes();
        int length = childNodes.getLength();
        for (int i10 = 0; i10 < length; i10++) {
            Node nodeItem = childNodes.item(i10);
            if (nodeItem.getNodeType() == 1) {
                visit((Element) nodeItem);
            } else {
                visitNode(nodeItem);
            }
        }
    }

    public void visitNode(Node node) {
    }
}
