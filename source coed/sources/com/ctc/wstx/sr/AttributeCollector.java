package com.ctc.wstx.sr;

import a0.g;
import androidx.appcompat.widget.p;
import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.sw.XmlWriter;
import com.ctc.wstx.util.DataUtil;
import com.ctc.wstx.util.InternCache;
import com.ctc.wstx.util.StringUtil;
import com.ctc.wstx.util.StringVector;
import com.ctc.wstx.util.TextBuilder;
import java.io.IOException;
import java.util.Arrays;
import javax.xml.namespace.QName;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.ri.typed.CharArrayBase64Decoder;
import org.codehaus.stax2.ri.typed.ValueDecoderFactory;
import org.codehaus.stax2.typed.Base64Variant;
import org.codehaus.stax2.typed.TypedArrayDecoder;
import org.codehaus.stax2.typed.TypedValueDecoder;
import org.codehaus.stax2.typed.TypedXMLStreamException;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public final class AttributeCollector {
    protected static final int EXP_ATTR_COUNT = 12;
    protected static final int EXP_NS_COUNT = 6;
    protected static final int INT_SPACE = 32;
    protected static final int LONG_ATTR_LIST_LEN = 4;
    protected static final int XMLID_IX_DISABLED = -2;
    protected static final int XMLID_IX_NONE = -1;
    protected static final InternCache sInternCache = InternCache.getInstance();
    protected int mAttrCount;
    protected int mAttrHashSize;
    protected int mAttrSpillEnd;
    protected Attribute[] mAttributes;
    protected int mMaxAttributesPerElement;
    protected Attribute[] mNamespaces;
    protected int mNonDefCount;
    protected int mNsCount;
    protected int mXmlIdAttrIndex;
    protected final String mXmlIdLocalName;
    protected final String mXmlIdPrefix;
    protected boolean mDefaultNsDeclared = false;
    protected TextBuilder mValueBuilder = null;
    private final TextBuilder mNamespaceBuilder = new TextBuilder(6);
    protected int[] mAttrMap = null;

    public AttributeCollector(ReaderConfig readerConfig, boolean z10) {
        this.mXmlIdAttrIndex = readerConfig.willDoXmlIdTyping() ? -1 : -2;
        if (z10) {
            this.mXmlIdPrefix = "xml";
            this.mXmlIdLocalName = "id";
        } else {
            this.mXmlIdPrefix = null;
            this.mXmlIdLocalName = "xml:id";
        }
        this.mMaxAttributesPerElement = readerConfig.getMaxAttributesPerElement();
    }

    private static final boolean checkExpand(TypedArrayDecoder typedArrayDecoder) {
        if (!(typedArrayDecoder instanceof ValueDecoderFactory.BaseArrayDecoder)) {
            return false;
        }
        ((ValueDecoderFactory.BaseArrayDecoder) typedArrayDecoder).expand();
        return true;
    }

    private static final int decodeValues(TypedArrayDecoder typedArrayDecoder, InputProblemReporter inputProblemReporter, char[] cArr, int i10, int i11) throws XMLStreamException {
        int i12 = i10;
        int i13 = 0;
        loop0: while (i10 < i11) {
            while (cArr[i10] <= ' ') {
                try {
                    i10++;
                    if (i10 >= i11) {
                        break loop0;
                    }
                } catch (IllegalArgumentException e10) {
                    e = e10;
                }
            }
            int i14 = i10 + 1;
            while (i14 < i11) {
                try {
                    if (cArr[i14] <= ' ') {
                        break;
                    }
                    i14++;
                } catch (IllegalArgumentException e11) {
                    e = e11;
                    int i15 = i14;
                    i12 = i10;
                    i10 = i15;
                    throw new TypedXMLStreamException(new String(cArr, i12, i10 - i12), e.getMessage(), inputProblemReporter.getLocation(), e);
                }
            }
            int i16 = i14 + 1;
            i13++;
            try {
                if (typedArrayDecoder.decodeValue(cArr, i10, i14) && !checkExpand(typedArrayDecoder)) {
                    return i13;
                }
                i12 = i10;
                i10 = i16;
            } catch (IllegalArgumentException e12) {
                e = e12;
                i12 = i10;
                i10 = i16;
                throw new TypedXMLStreamException(new String(cArr, i12, i10 - i12), e.getMessage(), inputProblemReporter.getLocation(), e);
            }
        }
        return i13;
    }

    private void initHashArea() {
        this.mAttrSpillEnd = 4;
        this.mAttrHashSize = 4;
        int[] iArr = this.mAttrMap;
        if (iArr == null || iArr.length < 4) {
            this.mAttrMap = new int[4 + 1];
        }
        int[] iArr2 = this.mAttrMap;
        iArr2[3] = 0;
        iArr2[2] = 0;
        iArr2[1] = 0;
        iArr2[0] = 0;
        allocBuffers();
    }

    private int[] spillAttr(String str, String str2, int[] iArr, int i10, int i11, int i12, int i13) {
        String str3;
        String str4;
        Attribute attribute = this.mAttributes[i10];
        if (attribute.mLocalName == str2 && ((str4 = attribute.mNamespaceURI) == str || (str4 != null && str4.equals(str)))) {
            return null;
        }
        if (i11 + 1 >= iArr.length) {
            iArr = DataUtil.growArrayBy(iArr, 8);
        }
        while (i13 < i11) {
            if (iArr[i13] == i12) {
                Attribute attribute2 = this.mAttributes[iArr[i13 + 1]];
                if (attribute2.mLocalName == str2 && ((str3 = attribute2.mNamespaceURI) == str || (str3 != null && str3.equals(str)))) {
                    return null;
                }
            }
            i13 += 2;
        }
        iArr[i11] = i12;
        return iArr;
    }

    public int addDefaultAttribute(String str, String str2, String str3, String str4) throws XMLStreamException {
        AttributeCollector attributeCollector;
        String str5;
        String str6;
        int i10 = this.mAttrCount;
        if (i10 < 1) {
            initHashArea();
        }
        int iHashCode = str.hashCode();
        if (str2 != null && str2.length() > 0) {
            iHashCode ^= str2.hashCode();
        }
        int i11 = iHashCode;
        int i12 = this.mAttrHashSize;
        int i13 = (i12 - 1) & i11;
        int[] iArr = this.mAttrMap;
        int i14 = iArr[i13];
        if (i14 == 0) {
            iArr[i13] = i10 + 1;
            attributeCollector = this;
            str5 = str;
            str6 = str2;
        } else {
            int i15 = i14 - 1;
            int i16 = this.mAttrSpillEnd;
            attributeCollector = this;
            str5 = str;
            str6 = str2;
            int[] iArrSpillAttr = attributeCollector.spillAttr(str6, str5, iArr, i15, i16, i11, i12);
            if (iArrSpillAttr == null) {
                return -1;
            }
            iArrSpillAttr[i16 + 1] = i10;
            attributeCollector.mAttrMap = iArrSpillAttr;
            attributeCollector.mAttrSpillEnd = i16 + 2;
        }
        getAttrBuilder(str3, str5);
        Attribute attribute = attributeCollector.mAttributes[attributeCollector.mAttrCount - 1];
        attribute.mNamespaceURI = str6;
        attribute.setValue(str4);
        return attributeCollector.mAttrCount - 1;
    }

    public final void allocBuffers() {
        if (this.mAttributes == null) {
            this.mAttributes = new Attribute[Math.min(8, this.mMaxAttributesPerElement)];
        }
        if (this.mValueBuilder == null) {
            this.mValueBuilder = new TextBuilder(12);
        }
    }

    public ElemAttrs buildAttrOb() {
        int i10 = this.mAttrCount;
        if (i10 == 0) {
            return null;
        }
        String[] strArr = new String[i10 << 2];
        for (int i11 = 0; i11 < i10; i11++) {
            Attribute attribute = this.mAttributes[i11];
            int i12 = i11 << 2;
            strArr[i12] = attribute.mLocalName;
            strArr[i12 + 1] = attribute.mNamespaceURI;
            strArr[i12 + 2] = attribute.mPrefix;
            strArr[i12 + 3] = getValue(i11);
        }
        if (i10 < 4) {
            return new ElemAttrs(strArr, this.mNonDefCount);
        }
        int[] iArr = this.mAttrMap;
        int length = iArr.length;
        int[] iArr2 = new int[length];
        System.arraycopy(iArr, 0, iArr2, 0, length);
        return new ElemAttrs(strArr, this.mNonDefCount, iArr2, this.mAttrHashSize, this.mAttrSpillEnd);
    }

    public final byte[] decodeBinary(int i10, Base64Variant base64Variant, CharArrayBase64Decoder charArrayBase64Decoder, InputProblemReporter inputProblemReporter) throws XMLStreamException {
        if (i10 < 0 || i10 >= this.mAttrCount) {
            throwIndex(i10);
        }
        Attribute attribute = this.mAttributes[i10];
        char[] charBuffer = this.mValueBuilder.getCharBuffer();
        int i11 = attribute.mValueStartOffset;
        int valueStartOffset = getValueStartOffset(i10 + 1) - i11;
        charArrayBase64Decoder.init(base64Variant, true, charBuffer, i11, valueStartOffset, null);
        try {
            return charArrayBase64Decoder.decodeCompletely();
        } catch (IllegalArgumentException e10) {
            throw new TypedXMLStreamException(new String(charBuffer, i11, valueStartOffset), e10.getMessage(), inputProblemReporter.getLocation(), e10);
        }
    }

    public final void decodeValue(int i10, TypedValueDecoder typedValueDecoder) throws IllegalArgumentException {
        if (i10 < 0 || i10 >= this.mAttrCount) {
            throwIndex(i10);
        }
        char[] charBuffer = this.mValueBuilder.getCharBuffer();
        int valueStartOffset = getValueStartOffset(i10 + 1);
        for (int i11 = this.mAttributes[i10].mValueStartOffset; i11 < valueStartOffset; i11++) {
            if (!StringUtil.isSpace(charBuffer[i11])) {
                while (true) {
                    int i12 = valueStartOffset - 1;
                    if (i12 <= i11 || !StringUtil.isSpace(charBuffer[i12])) {
                        break;
                    } else {
                        valueStartOffset = i12;
                    }
                }
                typedValueDecoder.decode(charBuffer, i11, valueStartOffset);
                return;
            }
        }
        typedValueDecoder.handleEmptyValue();
    }

    public final int decodeValues(int i10, TypedArrayDecoder typedArrayDecoder, InputProblemReporter inputProblemReporter) throws XMLStreamException {
        if (i10 < 0 || i10 >= this.mAttrCount) {
            throwIndex(i10);
        }
        return decodeValues(typedArrayDecoder, inputProblemReporter, this.mValueBuilder.getCharBuffer(), this.mAttributes[i10].mValueStartOffset, getValueStartOffset(i10 + 1));
    }

    public int findIndex(String str) {
        return findIndex(null, str);
    }

    public int findIndex(String str, String str2) {
        int i10 = this.mAttrHashSize;
        if (i10 == 0) {
            return -1;
        }
        int iHashCode = str2.hashCode();
        if (str != null) {
            if (str.length() == 0) {
                str = null;
            } else {
                iHashCode ^= str.hashCode();
            }
        }
        int i11 = this.mAttrMap[(i10 - 1) & iHashCode];
        if (i11 == 0) {
            return -1;
        }
        int i12 = i11 - 1;
        if (this.mAttributes[i12].hasQName(str, str2)) {
            return i12;
        }
        int i13 = this.mAttrSpillEnd;
        while (i10 < i13) {
            int[] iArr = this.mAttrMap;
            if (iArr[i10] == iHashCode) {
                int i14 = iArr[i10 + 1];
                if (this.mAttributes[i14].hasQName(str, str2)) {
                    return i14;
                }
            }
            i10 += 2;
        }
        return -1;
    }

    public final TextBuilder getAttrBuilder(String str, String str2) throws XMLStreamException {
        if (this.mAttrCount == 0) {
            if (this.mAttributes == null) {
                allocBuffers();
            }
            this.mAttributes[0] = new Attribute(str, str2, 0);
        } else {
            int charSize = this.mValueBuilder.getCharSize();
            int i10 = this.mAttrCount;
            Attribute[] attributeArr = this.mAttributes;
            if (i10 >= attributeArr.length) {
                int i11 = i10 + this.mNsCount;
                int i12 = this.mMaxAttributesPerElement;
                if (i11 >= i12) {
                    throw new XMLStreamException(g.c(new StringBuilder("Attribute limit ("), this.mMaxAttributesPerElement, ") exceeded"));
                }
                this.mAttributes = (Attribute[]) DataUtil.growArrayToAtMost(attributeArr, i12);
            }
            Attribute[] attributeArr2 = this.mAttributes;
            int i13 = this.mAttrCount;
            Attribute attribute = attributeArr2[i13];
            if (attribute == null) {
                attributeArr2[i13] = new Attribute(str, str2, charSize);
            } else {
                attribute.reset(str, str2, charSize);
            }
        }
        int i14 = this.mAttrCount;
        this.mAttrCount = i14 + 1;
        if (str2 == this.mXmlIdLocalName && str == this.mXmlIdPrefix && this.mXmlIdAttrIndex != -2) {
            this.mXmlIdAttrIndex = i14;
        }
        return this.mValueBuilder;
    }

    public final int getCount() {
        return this.mAttrCount;
    }

    public TextBuilder getDefaultNsBuilder() throws XMLStreamException {
        if (this.mDefaultNsDeclared) {
            return null;
        }
        this.mDefaultNsDeclared = true;
        return getNsBuilder(null);
    }

    public String getLocalName(int i10) {
        if (i10 < 0 || i10 >= this.mAttrCount) {
            throwIndex(i10);
        }
        return this.mAttributes[i10].mLocalName;
    }

    public int getMaxAttributesPerElement() {
        return this.mMaxAttributesPerElement;
    }

    public TextBuilder getNsBuilder(String str) throws XMLStreamException {
        int i10 = this.mNsCount;
        if (i10 == 0) {
            if (this.mNamespaces == null) {
                this.mNamespaces = new Attribute[Math.min(6, this.mMaxAttributesPerElement)];
            }
            this.mNamespaces[0] = new Attribute(null, str, 0);
        } else {
            if (str != null) {
                for (int i11 = 0; i11 < i10; i11++) {
                    if (str == this.mNamespaces[i11].mLocalName) {
                        return null;
                    }
                }
            }
            Attribute[] attributeArr = this.mNamespaces;
            if (i10 >= attributeArr.length) {
                int i12 = this.mAttrCount + this.mNsCount;
                int i13 = this.mMaxAttributesPerElement;
                if (i12 >= i13) {
                    throw new XMLStreamException(g.c(new StringBuilder("Attribute limit ("), this.mMaxAttributesPerElement, ") exceeded"));
                }
                this.mNamespaces = (Attribute[]) DataUtil.growArrayToAtMost(attributeArr, i13);
            }
            int charSize = this.mNamespaceBuilder.getCharSize();
            Attribute[] attributeArr2 = this.mNamespaces;
            Attribute attribute = attributeArr2[i10];
            if (attribute == null) {
                attributeArr2[i10] = new Attribute(null, str, charSize);
            } else {
                attribute.reset(null, str, charSize);
            }
        }
        this.mNsCount++;
        return this.mNamespaceBuilder;
    }

    public int getNsCount() {
        return this.mNsCount;
    }

    public String getNsPrefix(int i10) {
        if (i10 < 0 || i10 >= this.mNsCount) {
            throwIndex(i10);
        }
        return this.mNamespaces[i10].mLocalName;
    }

    public String getNsURI(int i10) {
        if (i10 < 0 || i10 >= this.mNsCount) {
            throwIndex(i10);
        }
        return this.mNamespaces[i10].mNamespaceURI;
    }

    public String getPrefix(int i10) {
        if (i10 < 0 || i10 >= this.mAttrCount) {
            throwIndex(i10);
        }
        return this.mAttributes[i10].mPrefix;
    }

    public QName getQName(int i10) {
        if (i10 < 0 || i10 >= this.mAttrCount) {
            throwIndex(i10);
        }
        return this.mAttributes[i10].getQName();
    }

    public char[] getSharedValueBuffer() {
        return this.mValueBuilder.getCharBuffer();
    }

    public int getSpecifiedCount() {
        return this.mNonDefCount;
    }

    public String getURI(int i10) {
        if (i10 < 0 || i10 >= this.mAttrCount) {
            throwIndex(i10);
        }
        return this.mAttributes[i10].mNamespaceURI;
    }

    public final String getValue(int i10) {
        if (i10 < 0 || i10 >= this.mAttrCount) {
            throwIndex(i10);
        }
        String allValues = this.mValueBuilder.getAllValues();
        Attribute[] attributeArr = this.mAttributes;
        Attribute attribute = attributeArr[i10];
        int i11 = i10 + 1;
        return i11 < this.mAttrCount ? attribute.getValue(allValues, attributeArr[i11].mValueStartOffset) : attribute.getValue(allValues);
    }

    public String getValue(String str, String str2) {
        int i10 = this.mAttrHashSize;
        if (i10 == 0) {
            return null;
        }
        int iHashCode = str2.hashCode();
        if (str != null) {
            if (str.length() == 0) {
                str = null;
            } else {
                iHashCode ^= str.hashCode();
            }
        }
        int i11 = this.mAttrMap[(i10 - 1) & iHashCode];
        if (i11 == 0) {
            return null;
        }
        int i12 = i11 - 1;
        if (this.mAttributes[i12].hasQName(str, str2)) {
            return getValue(i12);
        }
        int i13 = this.mAttrSpillEnd;
        while (i10 < i13) {
            int[] iArr = this.mAttrMap;
            if (iArr[i10] == iHashCode) {
                int i14 = iArr[i10 + 1];
                if (this.mAttributes[i14].hasQName(str, str2)) {
                    return getValue(i14);
                }
            }
            i10 += 2;
        }
        return null;
    }

    public String getValueByLocalName(String str) {
        int i10 = this.mAttrCount;
        if (i10 != 0) {
            if (i10 != 1) {
                if (i10 == 2) {
                    if (this.mAttributes[0].hasLocalName(str)) {
                        return getValue(0);
                    }
                    if (this.mAttributes[1].hasLocalName(str)) {
                        return getValue(1);
                    }
                    return null;
                }
                if (i10 == 3) {
                    if (this.mAttributes[0].hasLocalName(str)) {
                        return getValue(0);
                    }
                    if (this.mAttributes[1].hasLocalName(str)) {
                        return getValue(1);
                    }
                    if (this.mAttributes[2].hasLocalName(str)) {
                        return getValue(2);
                    }
                    return null;
                }
                if (i10 != 4) {
                    for (int i11 = 0; i11 < i10; i11++) {
                        if (this.mAttributes[i11].hasLocalName(str)) {
                            return getValue(i11);
                        }
                    }
                    return null;
                }
                if (this.mAttributes[0].hasLocalName(str)) {
                    return getValue(0);
                }
                if (this.mAttributes[1].hasLocalName(str)) {
                    return getValue(1);
                }
                if (this.mAttributes[2].hasLocalName(str)) {
                    return getValue(2);
                }
                if (this.mAttributes[3].hasLocalName(str)) {
                    return getValue(3);
                }
                return null;
            }
            if (this.mAttributes[0].hasLocalName(str)) {
                return getValue(0);
            }
        }
        return null;
    }

    public int getValueStartOffset(int i10) {
        return i10 < this.mAttrCount ? this.mAttributes[i10].mValueStartOffset : this.mValueBuilder.getCharSize();
    }

    public final int getXmlIdAttrIndex() {
        return this.mXmlIdAttrIndex;
    }

    public boolean hasDefaultNs() {
        return this.mDefaultNsDeclared;
    }

    public final boolean isSpecified(int i10) {
        return i10 < this.mNonDefCount;
    }

    public void normalizeSpacesInValue(int i10) {
        String strNormalizeSpaces = StringUtil.normalizeSpaces(this.mValueBuilder.getCharBuffer(), getValueStartOffset(i10), getValueStartOffset(i10 + 1));
        if (strNormalizeSpaces != null) {
            this.mAttributes[i10].setValue(strNormalizeSpaces);
        }
    }

    public void reset() {
        if (this.mNsCount > 0) {
            this.mNamespaceBuilder.reset();
            this.mDefaultNsDeclared = false;
            this.mNsCount = 0;
        }
        if (this.mAttrCount > 0) {
            this.mValueBuilder.reset();
            this.mAttrCount = 0;
            if (this.mXmlIdAttrIndex >= 0) {
                this.mXmlIdAttrIndex = -1;
            }
        }
    }

    public Attribute resolveNamespaceDecl(int i10, boolean z10) {
        Attribute attribute = this.mNamespaces[i10];
        String allValues = this.mNamespaceBuilder.getAllValues();
        int i11 = this.mNsCount;
        if (i11 != 0) {
            int i12 = i10 + 1;
            allValues = i12 < i11 ? attribute.getValue(allValues, this.mNamespaces[i12].mValueStartOffset) : attribute.getValue(allValues);
        }
        if (z10 && allValues.length() > 0) {
            allValues = sInternCache.intern(allValues);
        }
        attribute.mNamespaceURI = allValues;
        return attribute;
    }

    public int resolveNamespaces(InputProblemReporter inputProblemReporter, StringVector stringVector) throws XMLStreamException {
        int i10 = this.mAttrCount;
        this.mNonDefCount = i10;
        if (i10 < 1) {
            this.mAttrSpillEnd = 0;
            this.mAttrHashSize = 0;
            return this.mXmlIdAttrIndex;
        }
        for (int i11 = 0; i11 < i10; i11++) {
            Attribute attribute = this.mAttributes[i11];
            String str = attribute.mPrefix;
            if (str != null) {
                if (str == "xml") {
                    attribute.mNamespaceURI = XMLValidationSchema.SCHEMA_ID_DTD;
                } else {
                    String strFindLastFromMap = stringVector.findLastFromMap(str);
                    if (strFindLastFromMap == null) {
                        inputProblemReporter.throwParseError(ErrorConsts.ERR_NS_UNDECLARED_FOR_ATTR, str, attribute.mLocalName);
                    }
                    attribute.mNamespaceURI = strFindLastFromMap;
                }
            }
        }
        int[] iArr = this.mAttrMap;
        int i12 = 4;
        while (i12 < (i10 >> 2) + i10) {
            i12 += i12;
        }
        this.mAttrHashSize = i12;
        int i13 = (i12 >> 4) + i12;
        if (iArr == null || iArr.length < i13) {
            iArr = new int[i13];
        } else {
            Arrays.fill(iArr, 0, i12, 0);
        }
        int i14 = i12 - 1;
        int[] iArr2 = iArr;
        int i15 = i12;
        for (int i16 = 0; i16 < i10; i16++) {
            Attribute attribute2 = this.mAttributes[i16];
            String str2 = attribute2.mLocalName;
            int iHashCode = str2.hashCode();
            String str3 = attribute2.mNamespaceURI;
            if (str3 != null) {
                iHashCode ^= str3.hashCode();
            }
            int i17 = iHashCode;
            int i18 = i17 & i14;
            int i19 = iArr2[i18];
            if (i19 == 0) {
                iArr2[i18] = i16 + 1;
            } else {
                int i20 = i19 - 1;
                int[] iArrSpillAttr = spillAttr(str3, str2, iArr2, i20, i15, i17, i12);
                if (iArrSpillAttr == null) {
                    throwDupAttr(inputProblemReporter, i20);
                } else {
                    iArrSpillAttr[i15 + 1] = i16;
                    i15 += 2;
                }
                iArr2 = iArrSpillAttr;
            }
        }
        this.mAttrSpillEnd = i15;
        this.mAttrMap = iArr2;
        return this.mXmlIdAttrIndex;
    }

    public void setMaxAttributesPerElement(int i10) {
        this.mMaxAttributesPerElement = i10;
    }

    public final void setNormalizedValue(int i10, String str) {
        this.mAttributes[i10].setValue(str);
    }

    public void throwDupAttr(InputProblemReporter inputProblemReporter, int i10) throws XMLStreamException {
        inputProblemReporter.throwParseError("Duplicate attribute '" + getQName(i10) + "'.");
    }

    public void throwIndex(int i10) {
        StringBuilder sbB = p.b(i10, "Invalid index ", "; current element has only ");
        sbB.append(getCount());
        sbB.append(" attributes");
        throw new IllegalArgumentException(sbB.toString());
    }

    public void validateAttribute(int i10, XMLValidator xMLValidator) throws XMLStreamException {
        Attribute attribute = this.mAttributes[i10];
        String strValidateAttribute = xMLValidator.validateAttribute(attribute.mLocalName, attribute.mNamespaceURI, attribute.mPrefix, this.mValueBuilder.getCharBuffer(), getValueStartOffset(i10), getValueStartOffset(i10 + 1));
        if (strValidateAttribute != null) {
            attribute.setValue(strValidateAttribute);
        }
    }

    @Deprecated
    public void writeAttribute(int i10, XmlWriter xmlWriter) throws XMLStreamException, IOException {
        writeAttribute(i10, xmlWriter, null);
    }

    public void writeAttribute(int i10, XmlWriter xmlWriter, XMLValidator xMLValidator) throws XMLStreamException, IOException {
        Attribute attribute = this.mAttributes[i10];
        String str = attribute.mLocalName;
        String str2 = attribute.mPrefix;
        String value = getValue(i10);
        if (str2 == null || str2.length() == 0) {
            xmlWriter.writeAttribute(str, value);
        } else {
            xmlWriter.writeAttribute(str2, str, value);
        }
        if (xMLValidator != null) {
            xMLValidator.validateAttribute(str, attribute.mNamespaceURI, str2, value);
        }
    }
}
