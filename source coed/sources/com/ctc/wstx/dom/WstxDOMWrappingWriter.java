package com.ctc.wstx.dom;

import a9.b;
import com.ctc.wstx.api.WriterConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import java.util.HashMap;
import javax.xml.namespace.NamespaceContext;
import javax.xml.stream.XMLStreamException;
import javax.xml.transform.dom.DOMResult;
import org.codehaus.stax2.ri.EmptyNamespaceContext;
import org.codehaus.stax2.ri.dom.DOMWrappingWriter;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.w3c.dom.Element;
import org.w3c.dom.Node;

/* JADX INFO: loaded from: classes.dex */
public class WstxDOMWrappingWriter extends DOMWrappingWriter {
    protected static final String ERR_NSDECL_WRONG_STATE = "Trying to write a namespace declaration when there is no open start element.";
    protected int[] mAutoNsSeq;
    protected String mAutomaticNsPrefix;
    protected final WriterConfig mConfig;
    protected DOMOutputElement mCurrElem;
    protected DOMOutputElement mOpenElement;
    protected String mSuggestedDefNs;
    HashMap<String, String> mSuggestedPrefixes;

    private WstxDOMWrappingWriter(WriterConfig writerConfig, Node node) throws XMLStreamException {
        super(node, writerConfig.willSupportNamespaces(), writerConfig.automaticNamespacesEnabled());
        this.mSuggestedDefNs = null;
        this.mSuggestedPrefixes = null;
        this.mConfig = writerConfig;
        this.mAutoNsSeq = null;
        this.mAutomaticNsPrefix = this.mNsRepairing ? writerConfig.getAutomaticNsPrefix() : null;
        short nodeType = node.getNodeType();
        if (nodeType == 1) {
            DOMOutputElement dOMOutputElementCreateChild = DOMOutputElement.createRoot(node).createChild((Element) node);
            this.mCurrElem = dOMOutputElementCreateChild;
            this.mOpenElement = dOMOutputElementCreateChild;
        } else if (nodeType == 9 || nodeType == 11) {
            this.mCurrElem = DOMOutputElement.createRoot(node);
            this.mOpenElement = null;
        } else {
            throw new XMLStreamException("Can not create an XMLStreamWriter for a DOM node of type " + node.getClass());
        }
    }

    public static WstxDOMWrappingWriter createFrom(WriterConfig writerConfig, DOMResult dOMResult) throws XMLStreamException {
        return new WstxDOMWrappingWriter(writerConfig, dOMResult.getNode());
    }

    private final String validateElemPrefix(String str, String str2, DOMOutputElement dOMOutputElement) throws XMLStreamException {
        if (str2 != null && str2.length() != 0) {
            if (dOMOutputElement.isPrefixValid(str, str2, true) == 1) {
                return str;
            }
            return null;
        }
        String defaultNsUri = dOMOutputElement.getDefaultNsUri();
        if (defaultNsUri == null || defaultNsUri.length() == 0) {
            return "";
        }
        return null;
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter
    public void appendLeaf(Node node) throws IllegalStateException {
        this.mCurrElem.appendNode(node);
        this.mOpenElement = null;
    }

    public void createStartElem(String str, String str2, String str3, boolean z10) throws XMLStreamException {
        DOMOutputElement dOMOutputElementCreateAndAttachChild;
        if (!this.mNsAware) {
            if (str != null && str.length() > 0) {
                DOMWrappingWriter.throwOutputError("Can not specify non-empty uri/prefix in non-namespace mode");
            }
            dOMOutputElementCreateAndAttachChild = this.mCurrElem.createAndAttachChild(this.mDocument.createElement(str3));
        } else if (this.mNsRepairing) {
            String strValidateElemPrefix = validateElemPrefix(str2, str, this.mCurrElem);
            if (strValidateElemPrefix == null) {
                if (str2 == null) {
                    str2 = "";
                }
                String strGenerateElemPrefix = generateElemPrefix(str2, str, this.mCurrElem);
                boolean z11 = strGenerateElemPrefix.length() != 0;
                if (z11) {
                    str3 = b.c(strGenerateElemPrefix, ":", str3);
                }
                DOMOutputElement dOMOutputElementCreateAndAttachChild2 = this.mCurrElem.createAndAttachChild(this.mDocument.createElementNS(str, str3));
                this.mOpenElement = dOMOutputElementCreateAndAttachChild2;
                if (z11) {
                    writeNamespace(strGenerateElemPrefix, str);
                    dOMOutputElementCreateAndAttachChild2.addPrefix(strGenerateElemPrefix, str);
                } else {
                    writeDefaultNamespace(str);
                    dOMOutputElementCreateAndAttachChild2.setDefaultNsUri(str);
                }
                dOMOutputElementCreateAndAttachChild = dOMOutputElementCreateAndAttachChild2;
            } else if (strValidateElemPrefix.length() != 0) {
                dOMOutputElementCreateAndAttachChild = this.mCurrElem.createAndAttachChild(this.mDocument.createElementNS(str, strValidateElemPrefix + ":" + str3));
            } else {
                dOMOutputElementCreateAndAttachChild = this.mCurrElem.createAndAttachChild(this.mDocument.createElementNS(str, str3));
            }
        } else {
            if (str2 == null && str != null && str.length() > 0) {
                HashMap<String, String> map = this.mSuggestedPrefixes;
                str2 = map == null ? null : map.get(str);
                if (str2 == null) {
                    DOMWrappingWriter.throwOutputError("Can not find prefix for namespace \"" + str + "\"");
                }
            }
            if (str2 != null && str2.length() != 0) {
                str3 = b.c(str2, ":", str3);
            }
            dOMOutputElementCreateAndAttachChild = this.mCurrElem.createAndAttachChild(this.mDocument.createElementNS(str, str3));
        }
        this.mOpenElement = dOMOutputElementCreateAndAttachChild;
        if (z10) {
            return;
        }
        this.mCurrElem = dOMOutputElementCreateAndAttachChild;
    }

    public final String findElemPrefix(String str, DOMOutputElement dOMOutputElement) throws XMLStreamException {
        if (str != null && str.length() != 0) {
            return this.mCurrElem.getPrefix(str);
        }
        String defaultNsUri = dOMOutputElement.getDefaultNsUri();
        if (defaultNsUri == null || defaultNsUri.length() <= 0) {
            return "";
        }
        return null;
    }

    public final String findOrCreateAttrPrefix(String str, String str2, DOMOutputElement dOMOutputElement) throws XMLStreamException {
        String strGenerateMapping = null;
        if (str2 != null && str2.length() != 0) {
            if (str != null) {
                int iIsPrefixValid = dOMOutputElement.isPrefixValid(str, str2, false);
                if (iIsPrefixValid == 1) {
                    return str;
                }
                if (iIsPrefixValid == 0) {
                    dOMOutputElement.addPrefix(str, str2);
                    writeNamespace(str, str2);
                    return str;
                }
            }
            String explicitPrefix = dOMOutputElement.getExplicitPrefix(str2);
            if (explicitPrefix != null) {
                return explicitPrefix;
            }
            if (str == null) {
                HashMap<String, String> map = this.mSuggestedPrefixes;
                str = map != null ? map.get(str2) : explicitPrefix;
            }
            if (str == null || (str.length() != 0 && dOMOutputElement.getNamespaceURI(str) == null)) {
                strGenerateMapping = str;
            }
            if (strGenerateMapping == null) {
                if (this.mAutoNsSeq == null) {
                    this.mAutoNsSeq = new int[]{1};
                }
                strGenerateMapping = this.mCurrElem.generateMapping(this.mAutomaticNsPrefix, str2, this.mAutoNsSeq);
            }
            dOMOutputElement.addPrefix(strGenerateMapping, str2);
            writeNamespace(strGenerateMapping, str2);
        }
        return strGenerateMapping;
    }

    public final String generateElemPrefix(String str, String str2, DOMOutputElement dOMOutputElement) throws XMLStreamException {
        if (str2 == null || str2.length() == 0) {
            return "";
        }
        if (str != null) {
            return str;
        }
        String str3 = this.mSuggestedDefNs;
        if (str3 != null && str3.equals(str2)) {
            return "";
        }
        HashMap<String, String> map = this.mSuggestedPrefixes;
        String str4 = map == null ? null : map.get(str2);
        if (str4 != null) {
            return str4;
        }
        if (this.mAutoNsSeq == null) {
            this.mAutoNsSeq = new int[]{1};
        }
        return dOMOutputElement.generateMapping(this.mAutomaticNsPrefix, str2, this.mAutoNsSeq);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public NamespaceContext getNamespaceContext() {
        return !this.mNsAware ? EmptyNamespaceContext.getInstance() : this.mCurrElem;
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public String getPrefix(String str) {
        String prefix;
        if (!this.mNsAware) {
            return null;
        }
        NamespaceContext namespaceContext = this.mNsContext;
        return (namespaceContext == null || (prefix = namespaceContext.getPrefix(str)) == null) ? this.mCurrElem.getPrefix(str) : prefix;
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public Object getProperty(String str) {
        return this.mConfig.getProperty(str);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, org.codehaus.stax2.XMLStreamWriter2
    public boolean isPropertySupported(String str) {
        return this.mConfig.isPropertySupported(str);
    }

    public void outputAttribute(String str, String str2, String str3, String str4) throws XMLStreamException {
        DOMOutputElement dOMOutputElement = this.mOpenElement;
        if (dOMOutputElement == null) {
            throw new IllegalStateException("No currently open START_ELEMENT, cannot write attribute");
        }
        if (!this.mNsAware) {
            if (str2 != null && str2.length() > 0) {
                str3 = b.c(str2, ":", str3);
            }
            this.mOpenElement.addAttribute(str3, str4);
            return;
        }
        if (this.mNsRepairing) {
            str2 = findOrCreateAttrPrefix(str2, str, dOMOutputElement);
        }
        if (str2 != null && str2.length() > 0) {
            str3 = b.c(str2, ":", str3);
        }
        this.mOpenElement.addAttribute(str, str3, str4);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public void setDefaultNamespace(String str) {
        if (str == null || str.length() == 0) {
            str = null;
        }
        this.mSuggestedDefNs = str;
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public void setPrefix(String str, String str2) throws XMLStreamException {
        if (str == null) {
            throw new NullPointerException("Can not pass null 'prefix' value");
        }
        if (str.length() == 0) {
            setDefaultNamespace(str2);
            return;
        }
        if (str2 == null) {
            throw new NullPointerException("Can not pass null 'uri' value");
        }
        if (str.equals("xml")) {
            if (!str2.equals(XMLValidationSchema.SCHEMA_ID_DTD)) {
                DOMWrappingWriter.throwOutputError(ErrorConsts.ERR_NS_REDECL_XML, str2);
            }
        } else if (str.equals("xmlns")) {
            if (str2.equals("http://www.w3.org/2000/xmlns/")) {
                return;
            }
            DOMWrappingWriter.throwOutputError(ErrorConsts.ERR_NS_REDECL_XMLNS, str2);
            return;
        } else if (str2.equals(XMLValidationSchema.SCHEMA_ID_DTD)) {
            DOMWrappingWriter.throwOutputError(ErrorConsts.ERR_NS_REDECL_XML_URI, str);
        } else if (str2.equals("http://www.w3.org/2000/xmlns/")) {
            DOMWrappingWriter.throwOutputError(ErrorConsts.ERR_NS_REDECL_XMLNS_URI, str);
        }
        if (this.mSuggestedPrefixes == null) {
            this.mSuggestedPrefixes = new HashMap<>(16);
        }
        this.mSuggestedPrefixes.put(str2, str);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, org.codehaus.stax2.XMLStreamWriter2
    public boolean setProperty(String str, Object obj) {
        return this.mConfig.setProperty(str, obj);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public void writeAttribute(String str, String str2) throws XMLStreamException {
        outputAttribute(null, null, str, str2);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public void writeAttribute(String str, String str2, String str3) throws XMLStreamException {
        outputAttribute(str, null, str2, str3);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public void writeAttribute(String str, String str2, String str3, String str4) throws XMLStreamException {
        outputAttribute(str2, str, str3, str4);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, org.codehaus.stax2.XMLStreamWriter2
    public void writeDTD(String str, String str2, String str3, String str4) throws XMLStreamException {
        if (this.mCurrElem != null) {
            throw new IllegalStateException("Operation only allowed to the document before adding root element");
        }
        reportUnsupported("writeDTD()");
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public void writeDefaultNamespace(String str) {
        if (this.mOpenElement == null) {
            throw new IllegalStateException("No currently open START_ELEMENT, cannot write attribute");
        }
        setDefaultNamespace(str);
        this.mOpenElement.addAttribute("http://www.w3.org/2000/xmlns/", "xmlns", str);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public void writeEmptyElement(String str) throws XMLStreamException {
        writeEmptyElement(null, str);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public void writeEmptyElement(String str, String str2) throws XMLStreamException {
        createStartElem(str, null, str2, true);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public void writeEmptyElement(String str, String str2, String str3) throws XMLStreamException {
        if (str == null) {
            str = "";
        }
        createStartElem(str3, str, str2, true);
    }

    @Override // org.codehaus.stax2.ri.dom.DOMWrappingWriter, javax.xml.stream.XMLStreamWriter
    public void writeEndDocument() {
        this.mOpenElement = null;
        this.mCurrElem = null;
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeEndElement() {
        DOMOutputElement dOMOutputElement = this.mCurrElem;
        if (dOMOutputElement == null || dOMOutputElement.isRoot()) {
            throw new IllegalStateException("No open start element to close");
        }
        this.mOpenElement = null;
        this.mCurrElem = this.mCurrElem.getParent();
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeNamespace(String str, String str2) throws XMLStreamException {
        if (str == null || str.length() == 0) {
            writeDefaultNamespace(str2);
            return;
        }
        if (!this.mNsAware) {
            DOMWrappingWriter.throwOutputError("Can not write namespaces with non-namespace writer.");
        }
        outputAttribute("http://www.w3.org/2000/xmlns/", "xmlns", str, str2);
        this.mCurrElem.addPrefix(str, str2);
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeStartElement(String str) throws XMLStreamException {
        writeStartElement(null, str);
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeStartElement(String str, String str2) throws XMLStreamException {
        createStartElem(str, null, str2, false);
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeStartElement(String str, String str2, String str3) throws XMLStreamException {
        createStartElem(str3, str, str2, false);
    }
}
