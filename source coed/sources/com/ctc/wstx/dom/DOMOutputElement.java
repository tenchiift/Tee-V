package com.ctc.wstx.dom;

import com.ctc.wstx.sw.OutputElementBase;
import com.ctc.wstx.util.BijectiveNsMap;
import javax.xml.namespace.NamespaceContext;
import org.w3c.dom.Element;
import org.w3c.dom.Node;

/* JADX INFO: loaded from: classes.dex */
public final class DOMOutputElement extends OutputElementBase {
    private boolean mDefaultNsSet;
    private Element mElement;
    private DOMOutputElement mParent;
    private final Node mRootNode;

    private DOMOutputElement(DOMOutputElement dOMOutputElement, Element element, BijectiveNsMap bijectiveNsMap) {
        super(dOMOutputElement, bijectiveNsMap);
        this.mRootNode = null;
        this.mParent = dOMOutputElement;
        this.mElement = element;
        this.mNsMapping = bijectiveNsMap;
        this.mNsMapShared = bijectiveNsMap != null;
        this.mDefaultNsURI = dOMOutputElement.mDefaultNsURI;
        this.mRootNsContext = dOMOutputElement.mRootNsContext;
        this.mDefaultNsSet = false;
    }

    private DOMOutputElement(Node node) {
        this.mRootNode = node;
        this.mParent = null;
        this.mElement = null;
        this.mNsMapping = null;
        this.mNsMapShared = false;
        this.mDefaultNsURI = "";
        this.mRootNsContext = null;
        this.mDefaultNsSet = false;
    }

    public static DOMOutputElement createRoot(Node node) {
        return new DOMOutputElement(node);
    }

    private void relink(DOMOutputElement dOMOutputElement, Element element) {
        super.relink(dOMOutputElement);
        this.mParent = dOMOutputElement;
        this.mElement = element;
        dOMOutputElement.appendNode(element);
        this.mDefaultNsSet = false;
    }

    public void addAttribute(String str, String str2) {
        this.mElement.setAttribute(str, str2);
    }

    public void addAttribute(String str, String str2, String str3) {
        this.mElement.setAttributeNS(str, str2, str3);
    }

    public void addToPool(DOMOutputElement dOMOutputElement) {
        this.mParent = dOMOutputElement;
    }

    public void appendChild(Node node) {
        this.mElement.appendChild(node);
    }

    public void appendNode(Node node) {
        Node node2 = this.mRootNode;
        if (node2 != null) {
            node2.appendChild(node);
        } else {
            this.mElement.appendChild(node);
        }
    }

    public DOMOutputElement createAndAttachChild(Element element) {
        Node node = this.mRootNode;
        if (node != null) {
            node.appendChild(element);
        } else {
            this.mElement.appendChild(element);
        }
        return createChild(element);
    }

    public DOMOutputElement createChild(Element element) {
        return new DOMOutputElement(this, element, this.mNsMapping);
    }

    @Override // com.ctc.wstx.sw.OutputElementBase
    public String getNameDesc() {
        Element element = this.mElement;
        return element != null ? element.getLocalName() : "#error";
    }

    public DOMOutputElement getParent() {
        return this.mParent;
    }

    @Override // com.ctc.wstx.sw.OutputElementBase
    public boolean isRoot() {
        return this.mParent == null;
    }

    public DOMOutputElement reuseAsChild(DOMOutputElement dOMOutputElement, Element element) {
        DOMOutputElement dOMOutputElement2 = this.mParent;
        relink(dOMOutputElement, element);
        return dOMOutputElement2;
    }

    @Override // com.ctc.wstx.sw.OutputElementBase
    public void setDefaultNsUri(String str) {
        this.mDefaultNsURI = str;
        this.mDefaultNsSet = true;
    }

    @Override // com.ctc.wstx.sw.OutputElementBase
    public void setRootNsContext(NamespaceContext namespaceContext) {
        String namespaceURI;
        this.mRootNsContext = namespaceContext;
        if (this.mDefaultNsSet || (namespaceURI = namespaceContext.getNamespaceURI("")) == null || namespaceURI.length() <= 0) {
            return;
        }
        this.mDefaultNsURI = namespaceURI;
    }
}
