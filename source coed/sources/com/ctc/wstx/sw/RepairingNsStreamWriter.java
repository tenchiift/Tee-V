package com.ctc.wstx.sw;

import com.ctc.wstx.api.WriterConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.sr.AttributeCollector;
import com.ctc.wstx.sr.InputElementStack;
import java.io.IOException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import javax.xml.namespace.QName;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.Attribute;
import javax.xml.stream.events.StartElement;
import org.codehaus.stax2.ri.typed.AsciiValueEncoder;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public final class RepairingNsStreamWriter extends BaseNsStreamWriter {
    protected int[] mAutoNsSeq;
    protected final String mAutomaticNsPrefix;
    protected String mSuggestedDefNs;
    protected HashMap<String, String> mSuggestedPrefixes;

    public RepairingNsStreamWriter(XmlWriter xmlWriter, String str, WriterConfig writerConfig) {
        super(xmlWriter, str, writerConfig, true);
        this.mAutoNsSeq = null;
        this.mSuggestedDefNs = null;
        this.mSuggestedPrefixes = null;
        this.mAutomaticNsPrefix = writerConfig.getAutomaticNsPrefix();
    }

    private final String validateElemPrefix(String str, String str2, SimpleOutputElement simpleOutputElement) throws XMLStreamException {
        if (str2 != null && str2.length() != 0) {
            if (simpleOutputElement.isPrefixValid(str, str2, true) == 1) {
                return str;
            }
            return null;
        }
        String defaultNsUri = simpleOutputElement.getDefaultNsUri();
        if (defaultNsUri == null || defaultNsUri.length() == 0) {
            return "";
        }
        return null;
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public final void copyStartElement(InputElementStack inputElementStack, AttributeCollector attributeCollector) throws XMLStreamException, IOException {
        writeStartElement(inputElementStack.getPrefix(), inputElementStack.getLocalName(), inputElementStack.getNsURI());
        int currentNsCount = inputElementStack.getCurrentNsCount();
        if (currentNsCount > 0) {
            for (int i10 = 0; i10 < currentNsCount; i10++) {
                writeNamespace(inputElementStack.getLocalNsPrefix(i10), inputElementStack.getLocalNsURI(i10));
            }
        }
        int count = this.mCfgCopyDefaultAttrs ? attributeCollector.getCount() : attributeCollector.getSpecifiedCount();
        if (count > 0) {
            for (int i11 = 0; i11 < count; i11++) {
                String uri = attributeCollector.getURI(i11);
                String prefix = attributeCollector.getPrefix(i11);
                if (prefix != null && prefix.length() != 0) {
                    prefix = findOrCreateAttrPrefix(prefix, uri, this.mCurrElem);
                }
                if (prefix == null || prefix.length() == 0) {
                    this.mWriter.writeAttribute(attributeCollector.getLocalName(i11), attributeCollector.getValue(i11));
                } else {
                    this.mWriter.writeAttribute(prefix, attributeCollector.getLocalName(i11), attributeCollector.getValue(i11));
                }
            }
        }
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter
    public void doSetPrefix(String str, String str2) throws XMLStreamException {
        if (str2 != null && str2.length() != 0) {
            if (this.mSuggestedPrefixes == null) {
                this.mSuggestedPrefixes = new HashMap<>(16);
            }
            this.mSuggestedPrefixes.put(str2, str);
            return;
        }
        HashMap<String, String> map = this.mSuggestedPrefixes;
        if (map != null) {
            Iterator<Map.Entry<String, String>> it = map.entrySet().iterator();
            while (it.hasNext()) {
                if (it.next().getValue().equals(str)) {
                    it.remove();
                }
            }
        }
    }

    public final String findElemPrefix(String str, SimpleOutputElement simpleOutputElement) throws XMLStreamException {
        if (str != null && str.length() != 0) {
            return this.mCurrElem.getPrefix(str);
        }
        String defaultNsUri = simpleOutputElement.getDefaultNsUri();
        if (defaultNsUri == null || defaultNsUri.length() <= 0) {
            return "";
        }
        return null;
    }

    public final String findOrCreateAttrPrefix(String str, String str2, SimpleOutputElement simpleOutputElement) throws XMLStreamException {
        String strGenerateMapping = null;
        if (str2 != null && str2.length() != 0) {
            if (str != null) {
                int iIsPrefixValid = simpleOutputElement.isPrefixValid(str, str2, false);
                if (iIsPrefixValid == 1) {
                    return str;
                }
                if (iIsPrefixValid == 0) {
                    simpleOutputElement.addPrefix(str, str2);
                    doWriteNamespace(str, str2);
                    return str;
                }
            }
            String explicitPrefix = simpleOutputElement.getExplicitPrefix(str2);
            if (explicitPrefix != null) {
                return explicitPrefix;
            }
            if (str == null) {
                HashMap<String, String> map = this.mSuggestedPrefixes;
                str = map != null ? map.get(str2) : explicitPrefix;
            }
            if (str == null || (str.length() != 0 && simpleOutputElement.getNamespaceURI(str) == null)) {
                strGenerateMapping = str;
            }
            if (strGenerateMapping == null) {
                if (this.mAutoNsSeq == null) {
                    this.mAutoNsSeq = new int[]{1};
                }
                strGenerateMapping = this.mCurrElem.generateMapping(this.mAutomaticNsPrefix, str2, this.mAutoNsSeq);
            }
            simpleOutputElement.addPrefix(strGenerateMapping, str2);
            doWriteNamespace(strGenerateMapping, str2);
        }
        return strGenerateMapping;
    }

    public final String generateElemPrefix(String str, String str2, SimpleOutputElement simpleOutputElement) throws XMLStreamException {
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
        return simpleOutputElement.generateMapping(this.mAutomaticNsPrefix, str2, this.mAutoNsSeq);
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void setDefaultNamespace(String str) throws XMLStreamException {
        if (str == null || str.length() == 0) {
            str = null;
        }
        this.mSuggestedDefNs = str;
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public String validateQNamePrefix(QName qName) throws XMLStreamException {
        String namespaceURI = qName.getNamespaceURI();
        String prefix = qName.getPrefix();
        String strValidateElemPrefix = validateElemPrefix(prefix, namespaceURI, this.mCurrElem);
        if (strValidateElemPrefix != null) {
            return strValidateElemPrefix;
        }
        if (prefix == null) {
            prefix = "";
        }
        String strGenerateElemPrefix = generateElemPrefix(prefix, namespaceURI, this.mCurrElem);
        if (strGenerateElemPrefix == null || strGenerateElemPrefix.length() == 0) {
            writeDefaultNamespace(namespaceURI);
            return strGenerateElemPrefix;
        }
        writeNamespace(strGenerateElemPrefix, namespaceURI);
        return strGenerateElemPrefix;
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeAttribute(String str, String str2, String str3) throws XMLStreamException {
        if (!this.mStartElementOpen) {
            BaseStreamWriter.throwOutputError(ErrorConsts.WERR_ATTR_NO_ELEM);
        }
        doWriteAttr(str2, str, findOrCreateAttrPrefix(null, str, this.mCurrElem), str3);
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeAttribute(String str, String str2, String str3, String str4) throws XMLStreamException {
        if (!this.mStartElementOpen) {
            BaseStreamWriter.throwOutputError(ErrorConsts.WERR_ATTR_NO_ELEM);
        }
        doWriteAttr(str3, str2, findOrCreateAttrPrefix(str, str2, this.mCurrElem), str4);
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeDefaultNamespace(String str) throws XMLStreamException {
        if (!this.mStartElementOpen) {
            BaseStreamWriter.throwOutputError("Trying to write a namespace declaration when there is no open start element.");
        }
        String prefix = this.mCurrElem.getPrefix();
        if (prefix == null || prefix.length() <= 0) {
            return;
        }
        this.mCurrElem.setDefaultNsUri(str);
        doWriteDefaultNs(str);
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeNamespace(String str, String str2) throws XMLStreamException {
        if (str == null || str.length() == 0) {
            writeDefaultNamespace(str2);
            return;
        }
        if (!this.mStartElementOpen) {
            BaseStreamWriter.throwOutputError("Trying to write a namespace declaration when there is no open start element.");
        }
        if (this.mCurrElem.isPrefixValid(str, str2, true) == 0) {
            this.mCurrElem.addPrefix(str, str2);
            doWriteNamespace(str, str2);
        }
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter
    public void writeStartElement(StartElement startElement) throws XMLStreamException {
        QName name = startElement.getName();
        writeStartElement(name.getPrefix(), name.getLocalPart(), name.getNamespaceURI());
        Iterator attributes = startElement.getAttributes();
        while (attributes.hasNext()) {
            Attribute attribute = (Attribute) attributes.next();
            QName name2 = attribute.getName();
            writeAttribute(name2.getPrefix(), name2.getNamespaceURI(), name2.getLocalPart(), attribute.getValue());
        }
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter
    public void writeStartOrEmpty(String str, String str2) throws XMLStreamException {
        checkStartElement(str, "");
        String strFindElemPrefix = findElemPrefix(str2, this.mCurrElem);
        SimpleOutputElement simpleOutputElement = this.mOutputElemPool;
        if (simpleOutputElement != null) {
            this.mOutputElemPool = simpleOutputElement.reuseAsChild(this.mCurrElem, strFindElemPrefix, str, str2);
            this.mPoolSize--;
            this.mCurrElem = simpleOutputElement;
        } else {
            this.mCurrElem = this.mCurrElem.createChild(strFindElemPrefix, str, str2);
        }
        if (strFindElemPrefix != null) {
            XMLValidator xMLValidator = this.mValidator;
            if (xMLValidator != null) {
                xMLValidator.validateElementStart(str, str2, strFindElemPrefix);
            }
            doWriteStartTag(strFindElemPrefix, str);
            return;
        }
        String strGenerateElemPrefix = generateElemPrefix(null, str2, this.mCurrElem);
        XMLValidator xMLValidator2 = this.mValidator;
        if (xMLValidator2 != null) {
            xMLValidator2.validateElementStart(str, str2, strGenerateElemPrefix);
        }
        this.mCurrElem.setPrefix(strGenerateElemPrefix);
        doWriteStartTag(strGenerateElemPrefix, str);
        if (strGenerateElemPrefix == null || strGenerateElemPrefix.length() == 0) {
            this.mCurrElem.setDefaultNsUri(str2);
            doWriteDefaultNs(str2);
        } else {
            this.mCurrElem.addPrefix(strGenerateElemPrefix, str2);
            doWriteNamespace(strGenerateElemPrefix, str2);
        }
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter
    public void writeStartOrEmpty(String str, String str2, String str3) throws XMLStreamException {
        checkStartElement(str2, str);
        String strValidateElemPrefix = validateElemPrefix(str, str3, this.mCurrElem);
        if (strValidateElemPrefix != null) {
            XMLValidator xMLValidator = this.mValidator;
            if (xMLValidator != null) {
                xMLValidator.validateElementStart(str2, str3, strValidateElemPrefix);
            }
            SimpleOutputElement simpleOutputElement = this.mOutputElemPool;
            if (simpleOutputElement != null) {
                this.mOutputElemPool = simpleOutputElement.reuseAsChild(this.mCurrElem, strValidateElemPrefix, str2, str3);
                this.mPoolSize--;
                this.mCurrElem = simpleOutputElement;
            } else {
                this.mCurrElem = this.mCurrElem.createChild(strValidateElemPrefix, str2, str3);
            }
            doWriteStartTag(strValidateElemPrefix, str2);
            return;
        }
        if (str == null) {
            str = "";
        }
        String strGenerateElemPrefix = generateElemPrefix(str, str3, this.mCurrElem);
        XMLValidator xMLValidator2 = this.mValidator;
        if (xMLValidator2 != null) {
            xMLValidator2.validateElementStart(str2, str3, strGenerateElemPrefix);
        }
        SimpleOutputElement simpleOutputElement2 = this.mOutputElemPool;
        if (simpleOutputElement2 != null) {
            this.mOutputElemPool = simpleOutputElement2.reuseAsChild(this.mCurrElem, strGenerateElemPrefix, str2, str3);
            this.mPoolSize--;
            this.mCurrElem = simpleOutputElement2;
        } else {
            this.mCurrElem = this.mCurrElem.createChild(strGenerateElemPrefix, str2, str3);
        }
        this.mCurrElem.setPrefix(strGenerateElemPrefix);
        doWriteStartTag(strGenerateElemPrefix, str2);
        if (strGenerateElemPrefix == null || strGenerateElemPrefix.length() == 0) {
            this.mCurrElem.setDefaultNsUri(str3);
            doWriteDefaultNs(str3);
        } else {
            this.mCurrElem.addPrefix(strGenerateElemPrefix, str3);
            doWriteNamespace(strGenerateElemPrefix, str3);
        }
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.TypedStreamWriter
    public void writeTypedAttribute(String str, String str2, String str3, AsciiValueEncoder asciiValueEncoder) throws XMLStreamException {
        super.writeTypedAttribute(findOrCreateAttrPrefix(str, str2, this.mCurrElem), str2, str3, asciiValueEncoder);
    }
}
