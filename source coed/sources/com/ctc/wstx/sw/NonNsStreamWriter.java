package com.ctc.wstx.sw;

import a9.b;
import com.ctc.wstx.api.WriterConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.sr.AttributeCollector;
import com.ctc.wstx.sr.InputElementStack;
import com.ctc.wstx.util.EmptyNamespaceContext;
import com.ctc.wstx.util.StringVector;
import java.io.IOException;
import java.util.Iterator;
import java.util.TreeSet;
import javax.xml.namespace.NamespaceContext;
import javax.xml.namespace.QName;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.Attribute;
import javax.xml.stream.events.StartElement;
import org.codehaus.stax2.ri.typed.AsciiValueEncoder;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public class NonNsStreamWriter extends TypedStreamWriter {
    TreeSet<String> mAttrNames;
    final StringVector mElements;

    public NonNsStreamWriter(XmlWriter xmlWriter, String str, WriterConfig writerConfig) {
        super(xmlWriter, str, writerConfig);
        this.mElements = new StringVector(32);
    }

    private void doWriteEndTag(String str, boolean z10) throws XMLStreamException {
        if (this.mStartElementOpen && this.mEmptyElement) {
            this.mEmptyElement = false;
            closeStartElement(true);
        }
        if (this.mState != 2) {
            BaseStreamWriter.reportNwfStructure("No open start element, when trying to write end element");
        }
        String strRemoveLast = this.mElements.removeLast();
        if (this.mCheckStructure && str != null && !strRemoveLast.equals(str)) {
            BaseStreamWriter.reportNwfStructure("Mismatching close element name, '" + strRemoveLast + "'; expected '" + str + "'.");
        }
        if (this.mStartElementOpen) {
            XMLValidator xMLValidator = this.mValidator;
            if (xMLValidator != null) {
                this.mVldContent = xMLValidator.validateElementAndAttributes();
            }
            this.mStartElementOpen = false;
            TreeSet<String> treeSet = this.mAttrNames;
            if (treeSet != null) {
                treeSet.clear();
            }
            try {
                if (z10) {
                    this.mWriter.writeStartTagEmptyEnd();
                    if (this.mElements.isEmpty()) {
                        this.mState = 3;
                    }
                    XMLValidator xMLValidator2 = this.mValidator;
                    if (xMLValidator2 != null) {
                        this.mVldContent = xMLValidator2.validateElementEnd(strRemoveLast, "", "");
                        return;
                    }
                    return;
                }
                this.mWriter.writeStartTagEnd();
            } catch (IOException e10) {
                BaseStreamWriter.throwFromIOE(e10);
            }
        }
        try {
            this.mWriter.writeEndTag(strRemoveLast);
        } catch (IOException e11) {
            BaseStreamWriter.throwFromIOE(e11);
        }
        if (this.mElements.isEmpty()) {
            this.mState = 3;
        }
        XMLValidator xMLValidator3 = this.mValidator;
        if (xMLValidator3 != null) {
            this.mVldContent = xMLValidator3.validateElementEnd(strRemoveLast, "", "");
        }
    }

    private void doWriteStartElement(String str) throws XMLStreamException {
        this.mAnyOutput = true;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        } else {
            int i10 = this.mState;
            if (i10 == 1) {
                verifyRootElement(str, null);
            } else if (i10 == 3) {
                if (this.mCheckStructure) {
                    BaseStreamWriter.reportNwfStructure(ErrorConsts.WERR_PROLOG_SECOND_ROOT, str);
                }
                this.mState = 2;
            }
        }
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator != null) {
            xMLValidator.validateElementStart(str, "", "");
        }
        this.mStartElementOpen = true;
        this.mElements.addString(str);
        try {
            this.mWriter.writeStartTagStart(str);
        } catch (IOException e10) {
            BaseStreamWriter.throwFromIOE(e10);
        }
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public void closeStartElement(boolean z10) throws XMLStreamException {
        this.mStartElementOpen = false;
        TreeSet<String> treeSet = this.mAttrNames;
        if (treeSet != null) {
            treeSet.clear();
        }
        try {
            if (z10) {
                this.mWriter.writeStartTagEmptyEnd();
            } else {
                this.mWriter.writeStartTagEnd();
            }
        } catch (IOException e10) {
            BaseStreamWriter.throwFromIOE(e10);
        }
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator != null) {
            this.mVldContent = xMLValidator.validateElementAndAttributes();
        }
        if (z10) {
            String strRemoveLast = this.mElements.removeLast();
            if (this.mElements.isEmpty()) {
                this.mState = 3;
            }
            XMLValidator xMLValidator2 = this.mValidator;
            if (xMLValidator2 != null) {
                this.mVldContent = xMLValidator2.validateElementEnd(strRemoveLast, "", "");
            }
        }
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public void copyStartElement(InputElementStack inputElementStack, AttributeCollector attributeCollector) throws XMLStreamException, IOException {
        int currentNsCount;
        String prefix;
        String localName = inputElementStack.getLocalName();
        boolean zIsNamespaceAware = inputElementStack.isNamespaceAware();
        if (zIsNamespaceAware && (prefix = inputElementStack.getPrefix()) != null && prefix.length() > 0) {
            localName = b.c(prefix, ":", localName);
        }
        writeStartElement(localName);
        if (zIsNamespaceAware && (currentNsCount = inputElementStack.getCurrentNsCount()) > 0) {
            for (int i10 = 0; i10 < currentNsCount; i10++) {
                String localNsPrefix = inputElementStack.getLocalNsPrefix(i10);
                writeAttribute((localNsPrefix == null || localNsPrefix.length() == 0) ? "xml" : "xmlns:".concat(localNsPrefix), inputElementStack.getLocalNsURI(i10));
            }
        }
        int count = this.mCfgCopyDefaultAttrs ? attributeCollector.getCount() : attributeCollector.getSpecifiedCount();
        if (count > 0) {
            for (int i11 = 0; i11 < count; i11++) {
                attributeCollector.writeAttribute(i11, this.mWriter, this.mValidator);
            }
        }
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, org.codehaus.stax2.validation.ValidationContext
    public QName getCurrentElementName() {
        if (this.mElements.isEmpty()) {
            return null;
        }
        return new QName(this.mElements.getLastString());
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public NamespaceContext getNamespaceContext() {
        return EmptyNamespaceContext.getInstance();
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, org.codehaus.stax2.validation.ValidationContext
    public String getNamespaceURI(String str) {
        return null;
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public String getPrefix(String str) {
        return null;
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public String getTopElementDesc() {
        return this.mElements.isEmpty() ? "#root" : this.mElements.getLastString();
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void setDefaultNamespace(String str) throws XMLStreamException {
        BaseStreamWriter.reportIllegalArg("Can not set default namespace for non-namespace writer.");
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void setNamespaceContext(NamespaceContext namespaceContext) {
        BaseStreamWriter.reportIllegalArg("Can not set NamespaceContext for non-namespace writer.");
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void setPrefix(String str, String str2) throws XMLStreamException {
        BaseStreamWriter.reportIllegalArg("Can not set namespace prefix for non-namespace writer.");
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public String validateQNamePrefix(QName qName) {
        return qName.getPrefix();
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeAttribute(String str, String str2) throws XMLStreamException {
        if (!this.mStartElementOpen && this.mCheckStructure) {
            BaseStreamWriter.reportNwfStructure(ErrorConsts.WERR_ATTR_NO_ELEM);
        }
        if (this.mCheckAttrs) {
            if (this.mAttrNames == null) {
                this.mAttrNames = new TreeSet<>();
            }
            if (!this.mAttrNames.add(str)) {
                BaseStreamWriter.reportNwfAttr("Trying to write attribute '" + str + "' twice");
            }
        }
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator != null) {
            xMLValidator.validateAttribute(str, "", "", str2);
        }
        try {
            this.mWriter.writeAttribute(str, str2);
        } catch (IOException e10) {
            BaseStreamWriter.throwFromIOE(e10);
        }
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeAttribute(String str, String str2, String str3) throws XMLStreamException {
        writeAttribute(str2, str3);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeAttribute(String str, String str2, String str3, String str4) throws XMLStreamException {
        writeAttribute(str3, str4);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeDefaultNamespace(String str) throws XMLStreamException {
        BaseStreamWriter.reportIllegalMethod("Can not call writeDefaultNamespace namespaces with non-namespace writer.");
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeEmptyElement(String str) throws XMLStreamException {
        doWriteStartElement(str);
        this.mEmptyElement = true;
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeEmptyElement(String str, String str2) throws XMLStreamException {
        writeEmptyElement(str2);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeEmptyElement(String str, String str2, String str3) throws XMLStreamException {
        writeEmptyElement(str2);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeEndElement() throws XMLStreamException {
        doWriteEndTag(null, this.mCfgAutomaticEmptyElems);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public void writeEndElement(QName qName) throws XMLStreamException {
        doWriteEndTag(this.mCheckStructure ? qName.getLocalPart() : null, this.mCfgAutomaticEmptyElems);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public void writeFullEndElement() throws XMLStreamException {
        doWriteEndTag(null, false);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeNamespace(String str, String str2) throws XMLStreamException {
        BaseStreamWriter.reportIllegalMethod("Can not set write namespaces with non-namespace writer.");
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeStartElement(String str) throws XMLStreamException {
        doWriteStartElement(str);
        this.mEmptyElement = false;
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeStartElement(String str, String str2) throws XMLStreamException {
        writeStartElement(str2);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter, javax.xml.stream.XMLStreamWriter
    public void writeStartElement(String str, String str2, String str3) throws XMLStreamException {
        writeStartElement(str2);
    }

    @Override // com.ctc.wstx.sw.BaseStreamWriter
    public void writeStartElement(StartElement startElement) throws XMLStreamException {
        writeStartElement(startElement.getName().getLocalPart());
        Iterator attributes = startElement.getAttributes();
        while (attributes.hasNext()) {
            Attribute attribute = (Attribute) attributes.next();
            writeAttribute(attribute.getName().getLocalPart(), attribute.getValue());
        }
    }

    @Override // com.ctc.wstx.sw.TypedStreamWriter
    public void writeTypedAttribute(String str, String str2, String str3, AsciiValueEncoder asciiValueEncoder) throws XMLStreamException {
        if (!this.mStartElementOpen && this.mCheckStructure) {
            BaseStreamWriter.reportNwfStructure(ErrorConsts.WERR_ATTR_NO_ELEM);
        }
        if (this.mCheckAttrs) {
            if (this.mAttrNames == null) {
                this.mAttrNames = new TreeSet<>();
            }
            if (!this.mAttrNames.add(str3)) {
                BaseStreamWriter.reportNwfAttr("Trying to write attribute '" + str3 + "' twice");
            }
        }
        try {
            XMLValidator xMLValidator = this.mValidator;
            if (xMLValidator == null) {
                this.mWriter.writeTypedAttribute(str3, asciiValueEncoder);
            } else {
                this.mWriter.writeTypedAttribute(null, str3, null, asciiValueEncoder, xMLValidator, getCopyBuffer());
            }
        } catch (IOException e10) {
            BaseStreamWriter.throwFromIOE(e10);
        }
    }
}
