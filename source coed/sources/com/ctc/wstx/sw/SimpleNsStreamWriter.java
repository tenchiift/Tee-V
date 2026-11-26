package com.ctc.wstx.sw;

import a0.a;
import com.ctc.wstx.api.WriterConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.sr.AttributeCollector;
import com.ctc.wstx.sr.InputElementStack;
import java.io.IOException;
import java.util.Iterator;
import javax.xml.namespace.QName;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.Attribute;
import javax.xml.stream.events.Namespace;
import javax.xml.stream.events.StartElement;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public class SimpleNsStreamWriter extends BaseNsStreamWriter {
    public SimpleNsStreamWriter(XmlWriter xmlWriter, String str, WriterConfig writerConfig) {
        super(xmlWriter, str, writerConfig, false);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public final void copyStartElement(InputElementStack inputElementStack, AttributeCollector attributeCollector) throws XMLStreamException, IOException {
        int currentNsCount = inputElementStack.getCurrentNsCount();
        if (currentNsCount > 0) {
            for (int i10 = 0; i10 < currentNsCount; i10++) {
                String localNsPrefix = inputElementStack.getLocalNsPrefix(i10);
                String localNsURI = inputElementStack.getLocalNsURI(i10);
                if (localNsPrefix == null || localNsPrefix.length() == 0) {
                    setDefaultNamespace(localNsURI);
                } else {
                    setPrefix(localNsPrefix, localNsURI);
                }
            }
        }
        writeStartElement(inputElementStack.getPrefix(), inputElementStack.getLocalName(), inputElementStack.getNsURI());
        if (currentNsCount > 0) {
            for (int i11 = 0; i11 < currentNsCount; i11++) {
                String localNsPrefix2 = inputElementStack.getLocalNsPrefix(i11);
                String localNsURI2 = inputElementStack.getLocalNsURI(i11);
                if (localNsPrefix2 == null || localNsPrefix2.length() == 0) {
                    writeDefaultNamespace(localNsURI2);
                } else {
                    writeNamespace(localNsPrefix2, localNsURI2);
                }
            }
        }
        int count = this.mCfgCopyDefaultAttrs ? attributeCollector.getCount() : attributeCollector.getSpecifiedCount();
        if (count > 0) {
            for (int i12 = 0; i12 < count; i12++) {
                attributeCollector.writeAttribute(i12, this.mWriter, this.mValidator);
            }
        }
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter
    public void doSetPrefix(String str, String str2) throws XMLStreamException {
        this.mCurrElem.addPrefix(str, str2);
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void setDefaultNamespace(String str) throws XMLStreamException {
        this.mCurrElem.setDefaultNsUri(str);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public String validateQNamePrefix(QName qName) {
        return qName.getPrefix();
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeAttribute(String str, String str2, String str3) throws XMLStreamException {
        if (!this.mStartElementOpen) {
            BaseStreamWriter.throwOutputError(ErrorConsts.WERR_ATTR_NO_ELEM);
        }
        String explicitPrefix = this.mCurrElem.getExplicitPrefix(str);
        if (!this.mReturnNullForDefaultNamespace && explicitPrefix == null) {
            BaseStreamWriter.throwOutputError("Unbound namespace URI '" + str + "'");
        }
        doWriteAttr(str2, str, explicitPrefix, str3);
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeAttribute(String str, String str2, String str3, String str4) throws XMLStreamException {
        if (!this.mStartElementOpen) {
            BaseStreamWriter.throwOutputError(ErrorConsts.WERR_ATTR_NO_ELEM);
        }
        doWriteAttr(str3, str2, str, str4);
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeDefaultNamespace(String str) throws XMLStreamException {
        if (!this.mStartElementOpen) {
            BaseStreamWriter.throwOutputError("Trying to write a namespace declaration when there is no open start element.");
        }
        setDefaultNamespace(str);
        doWriteDefaultNs(str);
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeNamespace(String str, String str2) throws XMLStreamException {
        if (str == null || str.length() == 0 || str.equals("xmlns")) {
            writeDefaultNamespace(str2);
            return;
        }
        if (!this.mStartElementOpen) {
            BaseStreamWriter.throwOutputError("Trying to write a namespace declaration when there is no open start element.");
        }
        if (!this.mXml11 && str2.length() == 0) {
            BaseStreamWriter.throwOutputError(ErrorConsts.ERR_NS_EMPTY);
        }
        setPrefix(str, str2);
        doWriteNamespace(str, str2);
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter, com.ctc.wstx.sw.BaseStreamWriter
    public void writeStartElement(StartElement startElement) throws XMLStreamException {
        QName name = startElement.getName();
        Iterator namespaces = startElement.getNamespaces();
        while (namespaces.hasNext()) {
            Namespace namespace = (Namespace) namespaces.next();
            String prefix = namespace.getPrefix();
            if (prefix == null || prefix.length() == 0) {
                setDefaultNamespace(namespace.getNamespaceURI());
            } else {
                setPrefix(prefix, namespace.getNamespaceURI());
            }
        }
        String namespaceURI = name.getNamespaceURI();
        if (namespaceURI == null) {
            writeStartElement(name.getLocalPart());
        } else {
            writeStartElement(name.getPrefix(), name.getLocalPart(), namespaceURI);
        }
        Iterator namespaces2 = startElement.getNamespaces();
        while (namespaces2.hasNext()) {
            Namespace namespace2 = (Namespace) namespaces2.next();
            String prefix2 = namespace2.getPrefix();
            if (prefix2 == null || prefix2.length() == 0) {
                writeDefaultNamespace(namespace2.getNamespaceURI());
            } else {
                writeNamespace(prefix2, namespace2.getNamespaceURI());
            }
        }
        Iterator attributes = startElement.getAttributes();
        while (attributes.hasNext()) {
            Attribute attribute = (Attribute) attributes.next();
            QName name2 = attribute.getName();
            String namespaceURI2 = name2.getNamespaceURI();
            if (namespaceURI2 == null || namespaceURI2.length() <= 0) {
                writeAttribute(name2.getLocalPart(), attribute.getValue());
            } else {
                writeAttribute(name2.getPrefix(), namespaceURI2, name2.getLocalPart(), attribute.getValue());
            }
        }
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter
    public void writeStartOrEmpty(String str, String str2) throws XMLStreamException {
        String prefix = this.mCurrElem.getPrefix(str2);
        if (prefix == null) {
            throw new XMLStreamException(a.b("Unbound namespace URI '", str2, "'"));
        }
        checkStartElement(str, prefix);
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator != null) {
            xMLValidator.validateElementStart(str, str2, prefix);
        }
        SimpleOutputElement simpleOutputElement = this.mOutputElemPool;
        if (simpleOutputElement != null) {
            this.mOutputElemPool = simpleOutputElement.reuseAsChild(this.mCurrElem, prefix, str, str2);
            this.mPoolSize--;
            this.mCurrElem = simpleOutputElement;
        } else {
            this.mCurrElem = this.mCurrElem.createChild(prefix, str, str2);
        }
        doWriteStartTag(prefix, str);
    }

    @Override // com.ctc.wstx.sw.BaseNsStreamWriter
    public void writeStartOrEmpty(String str, String str2, String str3) throws XMLStreamException {
        checkStartElement(str2, str);
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator != null) {
            xMLValidator.validateElementStart(str2, str3, str);
        }
        SimpleOutputElement simpleOutputElement = this.mOutputElemPool;
        if (simpleOutputElement != null) {
            this.mOutputElemPool = simpleOutputElement.reuseAsChild(this.mCurrElem, str, str2, str3);
            this.mPoolSize--;
            this.mCurrElem = simpleOutputElement;
        } else {
            this.mCurrElem = this.mCurrElem.createChild(str, str2, str3);
        }
        doWriteStartTag(str, str2);
    }
}
