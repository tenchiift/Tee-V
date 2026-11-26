package com.ctc.wstx.sw;

import a9.b;
import androidx.appcompat.app.r;
import com.ctc.wstx.api.EmptyElementHandler;
import com.ctc.wstx.api.WriterConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.exc.WstxIOException;
import com.ctc.wstx.util.DefaultXmlSymbolTable;
import java.io.IOException;
import javax.xml.namespace.NamespaceContext;
import javax.xml.namespace.QName;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.StartElement;
import org.codehaus.stax2.ri.typed.AsciiValueEncoder;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public abstract class BaseNsStreamWriter extends TypedStreamWriter {
    protected static final String ERR_NSDECL_WRONG_STATE = "Trying to write a namespace declaration when there is no open start element.";
    static final int MAX_POOL_SIZE = 8;
    protected static final String sPrefixXml = DefaultXmlSymbolTable.getXmlSymbol();
    protected static final String sPrefixXmlns = DefaultXmlSymbolTable.getXmlnsSymbol();
    protected final boolean mAutomaticNS;
    protected SimpleOutputElement mCurrElem;
    protected final EmptyElementHandler mEmptyElementHandler;
    protected SimpleOutputElement mOutputElemPool;
    protected int mPoolSize;
    protected NamespaceContext mRootNsContext;

    public BaseNsStreamWriter(XmlWriter xmlWriter, String str, WriterConfig writerConfig, boolean z10) {
        super(xmlWriter, str, writerConfig);
        this.mCurrElem = SimpleOutputElement.createRoot();
        this.mRootNsContext = null;
        this.mOutputElemPool = null;
        this.mPoolSize = 0;
        this.mAutomaticNS = z10;
        this.mEmptyElementHandler = writerConfig.getEmptyElementHandler();
    }

    public void checkStartElement(String str, String str2) throws XMLStreamException {
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
            return;
        }
        int i10 = this.mState;
        if (i10 == 1) {
            verifyRootElement(str, str2);
            return;
        }
        if (i10 == 3) {
            if (this.mCheckStructure) {
                if (str2 != null && str2.length() != 0) {
                    str = b.c(str2, ":", str);
                }
                BaseStreamWriter.reportNwfStructure(ErrorConsts.WERR_PROLOG_SECOND_ROOT, str);
            }
            this.mState = 2;
        }
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public void closeStartElement(boolean z10) throws XMLStreamException {
        this.mStartElementOpen = false;
        try {
            if (z10) {
                this.mWriter.writeStartTagEmptyEnd();
            } else {
                this.mWriter.writeStartTagEnd();
            }
            XMLValidator xMLValidator = this.mValidator;
            if (xMLValidator != null) {
                this.mVldContent = xMLValidator.validateElementAndAttributes();
            }
            if (z10) {
                SimpleOutputElement simpleOutputElement = this.mCurrElem;
                SimpleOutputElement parent = simpleOutputElement.getParent();
                this.mCurrElem = parent;
                if (parent.isRoot()) {
                    this.mState = 3;
                }
                XMLValidator xMLValidator2 = this.mValidator;
                if (xMLValidator2 != null) {
                    this.mVldContent = xMLValidator2.validateElementEnd(simpleOutputElement.getLocalName(), simpleOutputElement.getNamespaceURI(), simpleOutputElement.getPrefix());
                }
                if (this.mPoolSize < 8) {
                    simpleOutputElement.addToPool(this.mOutputElemPool);
                    this.mOutputElemPool = simpleOutputElement;
                    this.mPoolSize++;
                }
            }
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    public abstract void doSetPrefix(String str, String str2) throws XMLStreamException;

    public final void doWriteAttr(String str, String str2, String str3, String str4) throws XMLStreamException {
        if (this.mCheckAttrs) {
            this.mCurrElem.checkAttrWrite(str2, str);
        }
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator != null) {
            xMLValidator.validateAttribute(str, str2, str3, str4);
        }
        try {
            int length = str4.length();
            if (length >= 12) {
                char[] cArrAllocMediumCBuffer = this.mCopyBuffer;
                if (cArrAllocMediumCBuffer == null) {
                    cArrAllocMediumCBuffer = this.mConfig.allocMediumCBuffer(512);
                    this.mCopyBuffer = cArrAllocMediumCBuffer;
                }
                char[] cArr = cArrAllocMediumCBuffer;
                if (length <= cArr.length) {
                    str4.getChars(0, length, cArr, 0);
                    if (str3 == null || str3.length() <= 0) {
                        this.mWriter.writeAttribute(str, cArr, 0, length);
                        return;
                    } else {
                        this.mWriter.writeAttribute(str3, str, cArr, 0, length);
                        return;
                    }
                }
            }
            if (str3 == null || str3.length() <= 0) {
                this.mWriter.writeAttribute(str, str4);
            } else {
                this.mWriter.writeAttribute(str3, str, str4);
            }
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    public final void doWriteAttr(String str, String str2, String str3, char[] cArr, int i10, int i11) throws XMLStreamException {
        String str4;
        String str5;
        if (this.mCheckAttrs) {
            this.mCurrElem.checkAttrWrite(str2, str);
        }
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator != null) {
            xMLValidator.validateAttribute(str, str2, str3, cArr, i10, i11);
            str5 = str;
            str4 = str3;
        } else {
            str4 = str3;
            str5 = str;
        }
        if (str4 != null) {
            try {
                if (str4.length() > 0) {
                    this.mWriter.writeAttribute(str4, str5, cArr, i10, i11);
                    return;
                }
            } catch (IOException e10) {
                throw new WstxIOException(e10);
            }
        }
        this.mWriter.writeAttribute(str5, cArr, i10, i11);
    }

    public void doWriteDefaultNs(String str) throws XMLStreamException {
        int length;
        if (str == null) {
            length = 0;
        } else {
            try {
                length = str.length();
            } catch (IOException e10) {
                throw new WstxIOException(e10);
            }
        }
        if (length >= 12) {
            char[] cArrAllocMediumCBuffer = this.mCopyBuffer;
            if (cArrAllocMediumCBuffer == null) {
                cArrAllocMediumCBuffer = this.mConfig.allocMediumCBuffer(512);
                this.mCopyBuffer = cArrAllocMediumCBuffer;
            }
            if (length <= cArrAllocMediumCBuffer.length) {
                str.getChars(0, length, cArrAllocMediumCBuffer, 0);
                this.mWriter.writeAttribute("xmlns", cArrAllocMediumCBuffer, 0, length);
                return;
            }
        }
        this.mWriter.writeAttribute("xmlns", str);
    }

    public void doWriteEndTag(QName qName, boolean z10) throws XMLStreamException {
        if (this.mStartElementOpen && this.mEmptyElement) {
            this.mEmptyElement = false;
            closeStartElement(true);
        }
        if (this.mState != 2) {
            BaseStreamWriter.reportNwfStructure("No open start element, when trying to write end element");
        }
        SimpleOutputElement simpleOutputElement = this.mCurrElem;
        String prefix = simpleOutputElement.getPrefix();
        String localName = simpleOutputElement.getLocalName();
        String namespaceURI = simpleOutputElement.getNamespaceURI();
        this.mCurrElem = simpleOutputElement.getParent();
        if (this.mPoolSize < 8) {
            simpleOutputElement.addToPool(this.mOutputElemPool);
            this.mOutputElemPool = simpleOutputElement;
            this.mPoolSize++;
        }
        if (this.mCheckStructure && qName != null && !localName.equals(qName.getLocalPart())) {
            StringBuilder sbB = r.b("Mismatching close element local name, '", localName, "'; expected '");
            sbB.append(qName.getLocalPart());
            sbB.append("'.");
            BaseStreamWriter.reportNwfStructure(sbB.toString());
        }
        if (this.mStartElementOpen) {
            XMLValidator xMLValidator = this.mValidator;
            if (xMLValidator != null) {
                this.mVldContent = xMLValidator.validateElementAndAttributes();
            }
            this.mStartElementOpen = false;
            try {
                EmptyElementHandler emptyElementHandler = this.mEmptyElementHandler;
                if (emptyElementHandler != null) {
                    z10 = emptyElementHandler.allowEmptyElement(prefix, localName, namespaceURI, z10);
                }
                if (z10) {
                    this.mWriter.writeStartTagEmptyEnd();
                    if (this.mCurrElem.isRoot()) {
                        this.mState = 3;
                    }
                    XMLValidator xMLValidator2 = this.mValidator;
                    if (xMLValidator2 != null) {
                        this.mVldContent = xMLValidator2.validateElementEnd(localName, namespaceURI, prefix);
                        return;
                    }
                    return;
                }
                this.mWriter.writeStartTagEnd();
            } catch (IOException e10) {
                throw new WstxIOException(e10);
            }
        }
        try {
            this.mWriter.writeEndTag(prefix, localName);
            if (this.mCurrElem.isRoot()) {
                this.mState = 3;
            }
            XMLValidator xMLValidator3 = this.mValidator;
            if (xMLValidator3 != null) {
                this.mVldContent = xMLValidator3.validateElementEnd(localName, namespaceURI, prefix);
            }
        } catch (IOException e11) {
            throw new WstxIOException(e11);
        }
    }

    public void doWriteNamespace(String str, String str2) throws XMLStreamException {
        try {
            int length = str2.length();
            if (length >= 12) {
                char[] cArrAllocMediumCBuffer = this.mCopyBuffer;
                if (cArrAllocMediumCBuffer == null) {
                    cArrAllocMediumCBuffer = this.mConfig.allocMediumCBuffer(512);
                    this.mCopyBuffer = cArrAllocMediumCBuffer;
                }
                char[] cArr = cArrAllocMediumCBuffer;
                if (length <= cArr.length) {
                    str2.getChars(0, length, cArr, 0);
                    this.mWriter.writeAttribute("xmlns", str, cArr, 0, length);
                    return;
                }
            }
            this.mWriter.writeAttribute("xmlns", str, str2);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    public final void doWriteStartTag(String str) throws XMLStreamException {
        this.mAnyOutput = true;
        this.mStartElementOpen = true;
        try {
            this.mWriter.writeStartTagStart(str);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    public final void doWriteStartTag(String str, String str2) throws XMLStreamException {
        this.mAnyOutput = true;
        this.mStartElementOpen = true;
        if (str != null) {
            try {
                if (str.length() > 0) {
                    this.mWriter.writeStartTagStart(str, str2);
                    return;
                }
            } catch (IOException e10) {
                throw new WstxIOException(e10);
            }
        }
        this.mWriter.writeStartTagStart(str2);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, org.codehaus.stax2.validation.ValidationContext
    public QName getCurrentElementName() {
        return this.mCurrElem.getName();
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public NamespaceContext getNamespaceContext() {
        return this.mCurrElem;
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, org.codehaus.stax2.validation.ValidationContext
    public String getNamespaceURI(String str) {
        return this.mCurrElem.getNamespaceURI(str);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public String getPrefix(String str) {
        return this.mCurrElem.getPrefix(str);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public String getTopElementDesc() {
        return this.mCurrElem.getNameDesc();
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public abstract void setDefaultNamespace(String str) throws XMLStreamException;

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void setNamespaceContext(NamespaceContext namespaceContext) throws XMLStreamException {
        if (this.mState != 1) {
            BaseStreamWriter.throwOutputError("Called setNamespaceContext() after having already output root element.");
        }
        this.mRootNsContext = namespaceContext;
        this.mCurrElem.setRootNsContext(namespaceContext);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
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
        if (str.equals(sPrefixXml)) {
            if (!str2.equals(XMLValidationSchema.SCHEMA_ID_DTD)) {
                BaseStreamWriter.throwOutputError(ErrorConsts.ERR_NS_REDECL_XML, str2);
            }
        } else if (str.equals(sPrefixXmlns)) {
            if (!str2.equals("http://www.w3.org/2000/xmlns/")) {
                BaseStreamWriter.throwOutputError(ErrorConsts.ERR_NS_REDECL_XMLNS, str2);
            }
        } else if (str2.equals(XMLValidationSchema.SCHEMA_ID_DTD)) {
            BaseStreamWriter.throwOutputError(ErrorConsts.ERR_NS_REDECL_XML_URI, str);
        } else if (str2.equals("http://www.w3.org/2000/xmlns/")) {
            BaseStreamWriter.throwOutputError(ErrorConsts.ERR_NS_REDECL_XMLNS_URI, str);
        }
        if (!this.mXml11 && str2.length() == 0) {
            BaseStreamWriter.throwOutputError(ErrorConsts.ERR_NS_EMPTY);
        }
        doSetPrefix(str, str2);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeAttribute(String str, String str2) throws XMLStreamException {
        if (!this.mStartElementOpen && this.mCheckStructure) {
            BaseStreamWriter.reportNwfStructure(ErrorConsts.WERR_ATTR_NO_ELEM);
        }
        doWriteAttr(str, null, null, str2);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public abstract void writeAttribute(String str, String str2, String str3) throws XMLStreamException;

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public abstract void writeAttribute(String str, String str2, String str3, String str4) throws XMLStreamException;

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public abstract void writeDefaultNamespace(String str) throws XMLStreamException;

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeEmptyElement(String str) throws XMLStreamException {
        checkStartElement(str, null);
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator != null) {
            xMLValidator.validateElementStart(str, "", "");
        }
        this.mEmptyElement = true;
        SimpleOutputElement simpleOutputElement = this.mOutputElemPool;
        if (simpleOutputElement != null) {
            this.mOutputElemPool = simpleOutputElement.reuseAsChild(this.mCurrElem, str);
            this.mPoolSize--;
            this.mCurrElem = simpleOutputElement;
        } else {
            this.mCurrElem = this.mCurrElem.createChild(str);
        }
        doWriteStartTag(str);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeEmptyElement(String str, String str2) throws XMLStreamException {
        writeStartOrEmpty(str2, str);
        this.mEmptyElement = true;
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeEmptyElement(String str, String str2, String str3) throws XMLStreamException {
        writeStartOrEmpty(str, str2, str3);
        this.mEmptyElement = true;
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeEndElement() throws XMLStreamException {
        doWriteEndTag(null, this.mCfgAutomaticEmptyElems);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public void writeEndElement(QName qName) throws XMLStreamException {
        if (!this.mCheckStructure) {
            qName = null;
        }
        doWriteEndTag(qName, this.mCfgAutomaticEmptyElems);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public void writeFullEndElement() throws XMLStreamException {
        doWriteEndTag(null, false);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public abstract void writeNamespace(String str, String str2) throws XMLStreamException;

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeStartElement(String str) throws XMLStreamException {
        checkStartElement(str, null);
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator != null) {
            xMLValidator.validateElementStart(str, "", "");
        }
        this.mEmptyElement = false;
        SimpleOutputElement simpleOutputElement = this.mOutputElemPool;
        if (simpleOutputElement != null) {
            this.mOutputElemPool = simpleOutputElement.reuseAsChild(this.mCurrElem, str);
            this.mPoolSize--;
            this.mCurrElem = simpleOutputElement;
        } else {
            this.mCurrElem = this.mCurrElem.createChild(str);
        }
        doWriteStartTag(str);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeStartElement(String str, String str2) throws XMLStreamException {
        writeStartOrEmpty(str2, str);
        this.mEmptyElement = false;
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeStartElement(String str, String str2, String str3) throws XMLStreamException {
        writeStartOrEmpty(str, str2, str3);
        this.mEmptyElement = false;
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public abstract void writeStartElement(StartElement startElement) throws XMLStreamException;

    public abstract void writeStartOrEmpty(String str, String str2) throws XMLStreamException;

    public abstract void writeStartOrEmpty(String str, String str2, String str3) throws XMLStreamException;

    @Override // com.ctc.wstx.sw.TypedStreamWriter
    public void writeTypedAttribute(String str, String str2, String str3, AsciiValueEncoder asciiValueEncoder) throws XMLStreamException {
        if (!this.mStartElementOpen) {
            BaseStreamWriter.throwOutputError(ErrorConsts.WERR_ATTR_NO_ELEM);
        }
        if (this.mCheckAttrs) {
            this.mCurrElem.checkAttrWrite(str2, str3);
        }
        try {
            XMLValidator xMLValidator = this.mValidator;
            if (xMLValidator != null) {
                this.mWriter.writeTypedAttribute(str, str3, str2, asciiValueEncoder, xMLValidator, getCopyBuffer());
                return;
            }
            if (str != null && str.length() != 0) {
                this.mWriter.writeTypedAttribute(str, str3, asciiValueEncoder);
                return;
            }
            this.mWriter.writeTypedAttribute(str3, asciiValueEncoder);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }
}
