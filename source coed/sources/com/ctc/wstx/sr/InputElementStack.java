package com.ctc.wstx.sr;

import a0.g;
import a9.b;
import androidx.appcompat.widget.q;
import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.cfg.XmlConsts;
import com.ctc.wstx.dtd.DTDValidatorBase;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser;
import com.ctc.wstx.util.BaseNsContext;
import com.ctc.wstx.util.DataUtil;
import com.ctc.wstx.util.EmptyNamespaceContext;
import com.ctc.wstx.util.StringVector;
import com.ctc.wstx.util.TextBuffer;
import java.util.ArrayList;
import java.util.Iterator;
import javax.xml.namespace.NamespaceContext;
import javax.xml.namespace.QName;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.AttributeInfo;
import org.codehaus.stax2.validation.ValidationContext;
import org.codehaus.stax2.validation.ValidatorPair;
import org.codehaus.stax2.validation.XMLValidationProblem;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public final class InputElementStack implements AttributeInfo, NamespaceContext, ValidationContext {
    static final int ID_ATTR_NONE = -1;
    protected final AttributeCollector mAttrCollector;
    protected final ReaderConfig mConfig;
    protected Element mCurrElement;
    protected final boolean mNsAware;
    protected NsDefaultProvider mNsDefaultProvider;
    protected InputProblemReporter mReporter = null;
    protected int mDepth = 0;
    protected long mTotalElements = 0;
    protected final StringVector mNamespaces = new StringVector(64);
    protected boolean mMayHaveNsDefaults = false;
    protected XMLValidator mValidator = null;
    protected int mIdAttrIndex = -1;
    protected String mLastLocalName = null;
    protected String mLastPrefix = null;
    protected String mLastNsURI = null;
    protected QName mLastName = null;
    protected BaseNsContext mLastNsContext = null;
    protected Element mFreeElement = null;

    public InputElementStack(ReaderConfig readerConfig, boolean z10) {
        this.mConfig = readerConfig;
        this.mNsAware = z10;
        this.mAttrCollector = new AttributeCollector(readerConfig, z10);
    }

    private void throwIllegalIndex(int i10, int i11) {
        StringBuilder sb2 = new StringBuilder("Illegal namespace index ");
        sb2.append(i10 >> 1);
        sb2.append("; current scope only has ");
        throw new IllegalArgumentException(g.c(sb2, i11 >> 1, " namespace declarations."));
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public int addDefaultAttribute(String str, String str2, String str3, String str4) throws XMLStreamException {
        return this.mAttrCollector.addDefaultAttribute(str, str2, str3, str4);
    }

    public void addNsBinding(String str, String str2) {
        if (str2 == null || str2.length() == 0) {
            str2 = null;
        }
        if (str == null || str.length() == 0) {
            this.mCurrElement.mDefaultNsURI = str2;
            str = null;
        }
        this.mNamespaces.addStrings(str, str2);
    }

    public XMLValidator addValidator(XMLValidator xMLValidator) {
        XMLValidator xMLValidator2 = this.mValidator;
        if (xMLValidator2 == null) {
            this.mValidator = xMLValidator;
            return xMLValidator;
        }
        this.mValidator = new ValidatorPair(xMLValidator2, xMLValidator);
        return xMLValidator;
    }

    public void connectReporter(InputProblemReporter inputProblemReporter) {
        this.mReporter = inputProblemReporter;
    }

    public BaseNsContext createNonTransientNsContext(Location location) {
        BaseNsContext baseNsContext = this.mLastNsContext;
        if (baseNsContext != null) {
            return baseNsContext;
        }
        int size = this.mNamespaces.size();
        if (size < 1) {
            EmptyNamespaceContext emptyNamespaceContext = EmptyNamespaceContext.getInstance();
            this.mLastNsContext = emptyNamespaceContext;
            return emptyNamespaceContext;
        }
        int currentNsCount = getCurrentNsCount() << 1;
        CompactNsContext compactNsContext = new CompactNsContext(location, this.mNamespaces.asArray(), size, size - currentNsCount);
        if (currentNsCount == 0) {
            this.mLastNsContext = compactNsContext;
        }
        return compactNsContext;
    }

    @Override // org.codehaus.stax2.AttributeInfo, org.codehaus.stax2.validation.ValidationContext
    public final int findAttributeIndex(String str, String str2) {
        return this.mAttrCollector.findIndex(str, str2);
    }

    public final AttributeCollector getAttrCollector() {
        return this.mAttrCollector;
    }

    @Override // org.codehaus.stax2.AttributeInfo, org.codehaus.stax2.validation.ValidationContext
    public final int getAttributeCount() {
        return this.mAttrCollector.getCount();
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getAttributeLocalName(int i10) {
        return getAttrCollector().getLocalName(i10);
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getAttributeNamespace(int i10) {
        return getAttrCollector().getURI(i10);
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getAttributePrefix(int i10) {
        return getAttrCollector().getPrefix(i10);
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public final String getAttributeType(int i10) {
        if (i10 == this.mIdAttrIndex && i10 >= 0) {
            return DTDParser.TYPE_ID;
        }
        XMLValidator xMLValidator = this.mValidator;
        return xMLValidator == null ? "CDATA" : xMLValidator.getAttributeType(i10);
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getAttributeValue(int i10) {
        return getAttrCollector().getValue(i10);
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getAttributeValue(String str, String str2) {
        int iFindAttributeIndex = findAttributeIndex(str, str2);
        if (iFindAttributeIndex < 0) {
            return null;
        }
        return getAttributeValue(iFindAttributeIndex);
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getBaseUri() {
        return null;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public final QName getCurrentElementName() {
        if (this.mDepth == 0) {
            return null;
        }
        Element element = this.mCurrElement;
        String str = element.mPrefix;
        if (str == null) {
            str = "";
        }
        String str2 = element.mNamespaceURI;
        String str3 = element.mLocalName;
        if (str3 != this.mLastLocalName) {
            this.mLastLocalName = str3;
            this.mLastPrefix = str;
            this.mLastNsURI = str2;
        } else if (str != this.mLastPrefix) {
            this.mLastPrefix = str;
            this.mLastNsURI = str2;
        } else {
            if (str2 == this.mLastNsURI) {
                return this.mLastName;
            }
            this.mLastNsURI = str2;
        }
        QName qName = new QName(str2, str3, str);
        this.mLastName = qName;
        return qName;
    }

    public final int getCurrentNsCount() {
        return (this.mNamespaces.size() - this.mCurrElement.mNsOffset) >> 1;
    }

    public final String getDefaultNsURI() {
        if (this.mDepth != 0) {
            return this.mCurrElement.mDefaultNsURI;
        }
        throw new IllegalStateException("Illegal access, empty stack.");
    }

    public final int getDepth() {
        return this.mDepth;
    }

    @Override // org.codehaus.stax2.AttributeInfo
    public final int getIdAttributeIndex() {
        int i10 = this.mIdAttrIndex;
        if (i10 >= 0) {
            return i10;
        }
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator == null) {
            return -1;
        }
        return xMLValidator.getIdAttrIndex();
    }

    public final String getLocalName() {
        if (this.mDepth != 0) {
            return this.mCurrElement.mLocalName;
        }
        throw new IllegalStateException("Illegal access, empty stack.");
    }

    public final String getLocalNsPrefix(int i10) {
        int i11 = this.mCurrElement.mNsOffset;
        int size = this.mNamespaces.size() - i11;
        int i12 = i10 << 1;
        if (i12 < 0 || i12 >= size) {
            throwIllegalIndex(i12 >> 1, size >> 1);
        }
        return this.mNamespaces.getString(i11 + i12);
    }

    public final String getLocalNsURI(int i10) {
        int i11 = this.mCurrElement.mNsOffset;
        int size = this.mNamespaces.size() - i11;
        int i12 = i10 << 1;
        if (i12 < 0 || i12 >= size) {
            throwIllegalIndex(i12 >> 1, size >> 1);
        }
        return this.mNamespaces.getString(i11 + i12 + 1);
    }

    @Override // javax.xml.namespace.NamespaceContext, org.codehaus.stax2.validation.ValidationContext
    public final String getNamespaceURI(String str) {
        if (str == null) {
            throw new IllegalArgumentException(ErrorConsts.ERR_NULL_ARG);
        }
        if (str.length() == 0) {
            return this.mDepth == 0 ? "" : this.mCurrElement.mDefaultNsURI;
        }
        if (str.equals("xml")) {
            return XMLValidationSchema.SCHEMA_ID_DTD;
        }
        return str.equals("xmlns") ? "http://www.w3.org/2000/xmlns/" : this.mNamespaces.findLastNonInterned(str);
    }

    @Override // org.codehaus.stax2.AttributeInfo
    public final int getNotationAttributeIndex() {
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator == null) {
            return -1;
        }
        return xMLValidator.getNotationAttrIndex();
    }

    public final String getNsURI() {
        if (this.mDepth != 0) {
            return this.mCurrElement.mNamespaceURI;
        }
        throw new IllegalStateException("Illegal access, empty stack.");
    }

    public final String getPrefix() {
        if (this.mDepth != 0) {
            return this.mCurrElement.mPrefix;
        }
        throw new IllegalStateException("Illegal access, empty stack.");
    }

    @Override // javax.xml.namespace.NamespaceContext
    public final String getPrefix(String str) {
        if (str == null || str.length() == 0) {
            throw new IllegalArgumentException("Illegal to pass null/empty prefix as argument.");
        }
        if (str.equals(XMLValidationSchema.SCHEMA_ID_DTD)) {
            return "xml";
        }
        if (str.equals("http://www.w3.org/2000/xmlns/")) {
            return "xmlns";
        }
        String[] internalArray = this.mNamespaces.getInternalArray();
        int size = this.mNamespaces.size();
        for (int i10 = size - 1; i10 > 0; i10 -= 2) {
            if (str.equals(internalArray[i10])) {
                String str2 = internalArray[i10 - 1];
                int i11 = i10 + 1;
                while (true) {
                    if (i11 >= size) {
                        return str2 == null ? "" : str2;
                    }
                    if (internalArray[i11] == str2) {
                        break;
                    }
                    i11 += 2;
                }
            }
        }
        return null;
    }

    @Override // javax.xml.namespace.NamespaceContext
    public final Iterator<String> getPrefixes(String str) {
        if (str == null || str.length() == 0) {
            throw new IllegalArgumentException("Illegal to pass null/empty prefix as argument.");
        }
        if (str.equals(XMLValidationSchema.SCHEMA_ID_DTD)) {
            return DataUtil.singletonIterator("xml");
        }
        if (str.equals("http://www.w3.org/2000/xmlns/")) {
            return DataUtil.singletonIterator("xmlns");
        }
        String[] internalArray = this.mNamespaces.getInternalArray();
        int size = this.mNamespaces.size();
        ArrayList arrayList = null;
        for (int i10 = size - 1; i10 > 0; i10 -= 2) {
            if (str.equals(internalArray[i10])) {
                String str2 = internalArray[i10 - 1];
                int i11 = i10 + 1;
                while (true) {
                    if (i11 >= size) {
                        if (arrayList == null) {
                            arrayList = new ArrayList();
                        }
                        arrayList.add(str2);
                        break;
                    }
                    if (internalArray[i11] == str2) {
                        break;
                    }
                    i11 += 2;
                }
            }
        }
        return arrayList == null ? DataUtil.emptyIterator() : arrayList.iterator();
    }

    public final String getTopElementDesc() {
        if (this.mDepth == 0) {
            throw new IllegalStateException("Illegal access, empty stack.");
        }
        Element element = this.mCurrElement;
        String str = element.mLocalName;
        String str2 = element.mPrefix;
        return str2 == null ? str : b.c(str2, ":", str);
    }

    public final int getTotalNsCount() {
        return this.mNamespaces.size() >> 1;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public Location getValidationLocation() {
        return this.mReporter.getLocation();
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public final String getXmlVersion() {
        return this.mConfig.isXml11() ? XmlConsts.XML_V_11_STR : "1.0";
    }

    public final boolean isEmpty() {
        return this.mDepth == 0;
    }

    public final boolean isNamespaceAware() {
        return this.mNsAware;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public boolean isNotationDeclared(String str) {
        return false;
    }

    public boolean isPrefixLocallyDeclared(String str) {
        if (str != null && str.length() == 0) {
            str = null;
        }
        int size = this.mNamespaces.size();
        for (int i10 = this.mCurrElement.mNsOffset; i10 < size; i10 += 2) {
            if (this.mNamespaces.getString(i10) == str) {
                return true;
            }
        }
        return false;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public boolean isUnparsedEntityDeclared(String str) {
        return false;
    }

    public final boolean matches(String str, String str2) {
        if (this.mDepth == 0) {
            throw new IllegalStateException("Illegal access, empty stack.");
        }
        String str3 = this.mCurrElement.mPrefix;
        if (str == null || str.length() == 0) {
            if (str3 != null && str3.length() > 0) {
                return false;
            }
        } else if (str3 != str && !str.equals(str3)) {
            return false;
        }
        String str4 = this.mCurrElement.mLocalName;
        return str4 == str2 || str4.equals(str2);
    }

    public final boolean pop() throws XMLStreamException {
        Element element = this.mCurrElement;
        if (element == null) {
            throw new IllegalStateException("Popping from empty stack");
        }
        this.mDepth--;
        Element element2 = element.mParent;
        this.mCurrElement = element2;
        element.relink(this.mFreeElement);
        this.mFreeElement = element;
        int size = this.mNamespaces.size() - element.mNsOffset;
        if (size > 0) {
            this.mLastNsContext = null;
            this.mNamespaces.removeLast(size);
        }
        return element2 != null;
    }

    public final void push(String str, String str2) throws XMLStreamException {
        int i10 = this.mDepth + 1;
        this.mDepth = i10;
        if (i10 > this.mConfig.getMaxElementDepth()) {
            throw new XMLStreamException("Maximum Element Depth limit (" + this.mConfig.getMaxElementDepth() + ") Exceeded");
        }
        long j = this.mTotalElements + 1;
        this.mTotalElements = j;
        if (j > this.mConfig.getMaxElementCount()) {
            throw new XMLStreamException("Maximum Element Count limit (" + this.mConfig.getMaxElementCount() + ") Exceeded");
        }
        Element element = this.mCurrElement;
        String str3 = element == null ? "" : element.mDefaultNsURI;
        if (element != null) {
            element.mChildCount++;
            int maxChildrenPerElement = this.mConfig.getMaxChildrenPerElement();
            if (maxChildrenPerElement > 0 && this.mCurrElement.mChildCount > maxChildrenPerElement) {
                throw new XMLStreamException(q.d(maxChildrenPerElement, "Maximum Number of Child Elements limit (", ") Exceeded"));
            }
        }
        Element element2 = this.mFreeElement;
        if (element2 == null) {
            this.mCurrElement = new Element(this.mCurrElement, this.mNamespaces.size(), str, str2);
        } else {
            this.mFreeElement = element2.mParent;
            element2.reset(this.mCurrElement, this.mNamespaces.size(), str, str2);
            this.mCurrElement = element2;
        }
        this.mCurrElement.mDefaultNsURI = str3;
        this.mAttrCollector.reset();
        NsDefaultProvider nsDefaultProvider = this.mNsDefaultProvider;
        if (nsDefaultProvider != null) {
            this.mMayHaveNsDefaults = nsDefaultProvider.mayHaveNsDefaults(str, str2);
        }
    }

    public boolean reallyValidating() {
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator == null) {
            return false;
        }
        if (xMLValidator instanceof DTDValidatorBase) {
            return ((DTDValidatorBase) xMLValidator).reallyValidating();
        }
        return true;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public void reportProblem(XMLValidationProblem xMLValidationProblem) throws XMLStreamException {
        this.mReporter.reportValidationProblem(xMLValidationProblem);
    }

    public int resolveAndValidateElement() throws XMLStreamException {
        if (this.mDepth == 0) {
            throw new IllegalStateException("Calling validate() on empty stack.");
        }
        AttributeCollector attributeCollector = this.mAttrCollector;
        int nsCount = attributeCollector.getNsCount();
        String strFindLastFromMap = XMLValidationSchema.SCHEMA_ID_DTD;
        if (nsCount > 0) {
            this.mLastNsContext = null;
            boolean zWillInternNsURIs = this.mConfig.willInternNsURIs();
            for (int i10 = 0; i10 < nsCount; i10++) {
                Attribute attributeResolveNamespaceDecl = attributeCollector.resolveNamespaceDecl(i10, zWillInternNsURIs);
                String str = attributeResolveNamespaceDecl.mNamespaceURI;
                String str2 = attributeResolveNamespaceDecl.mLocalName;
                if (str2 == "xmlns") {
                    this.mReporter.throwParseError(ErrorConsts.ERR_NS_REDECL_XMLNS);
                } else if (str2 != "xml") {
                    if (str == null || str.length() == 0) {
                        str = "";
                    }
                    if (str2 == null) {
                        this.mCurrElement.mDefaultNsURI = str;
                    }
                    if (zWillInternNsURIs) {
                        if (str == XMLValidationSchema.SCHEMA_ID_DTD) {
                            this.mReporter.throwParseError(ErrorConsts.ERR_NS_REDECL_XML_URI, str2, null);
                        } else if (str == "http://www.w3.org/2000/xmlns/") {
                            this.mReporter.throwParseError(ErrorConsts.ERR_NS_REDECL_XMLNS_URI);
                        }
                    } else if (str.equals(XMLValidationSchema.SCHEMA_ID_DTD)) {
                        this.mReporter.throwParseError(ErrorConsts.ERR_NS_REDECL_XML_URI, str2, null);
                    } else if (str.equals("http://www.w3.org/2000/xmlns/")) {
                        this.mReporter.throwParseError(ErrorConsts.ERR_NS_REDECL_XMLNS_URI);
                    }
                    this.mNamespaces.addStrings(str2, str);
                } else if (!XMLValidationSchema.SCHEMA_ID_DTD.equals(str)) {
                    this.mReporter.throwParseError(ErrorConsts.ERR_NS_REDECL_XML, str, null);
                }
            }
        }
        if (this.mMayHaveNsDefaults) {
            this.mNsDefaultProvider.checkNsDefaults(this);
        }
        Element element = this.mCurrElement;
        String str3 = element.mPrefix;
        if (str3 == null) {
            strFindLastFromMap = element.mDefaultNsURI;
        } else if (str3 != "xml" && ((strFindLastFromMap = this.mNamespaces.findLastFromMap(str3)) == null || strFindLastFromMap.length() == 0)) {
            this.mReporter.throwParseError(ErrorConsts.ERR_NS_UNDECLARED, str3, null);
        }
        this.mCurrElement.mNamespaceURI = strFindLastFromMap;
        int iResolveNamespaces = attributeCollector.resolveNamespaces(this.mReporter, this.mNamespaces);
        this.mIdAttrIndex = iResolveNamespaces;
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator == null) {
            if (iResolveNamespaces < 0) {
                return 4;
            }
            attributeCollector.normalizeSpacesInValue(iResolveNamespaces);
            return 4;
        }
        Element element2 = this.mCurrElement;
        xMLValidator.validateElementStart(element2.mLocalName, element2.mNamespaceURI, element2.mPrefix);
        int count = attributeCollector.getCount();
        if (count > 0) {
            for (int i11 = 0; i11 < count; i11++) {
                attributeCollector.validateAttribute(i11, this.mValidator);
            }
        }
        return this.mValidator.validateElementAndAttributes();
    }

    public void setAutomaticDTDValidator(XMLValidator xMLValidator, NsDefaultProvider nsDefaultProvider) {
        this.mNsDefaultProvider = nsDefaultProvider;
        addValidator(xMLValidator);
    }

    public XMLValidator stopValidatingAgainst(XMLValidationSchema xMLValidationSchema) throws XMLStreamException {
        XMLValidator[] xMLValidatorArr = new XMLValidator[2];
        if (!ValidatorPair.removeValidator(this.mValidator, xMLValidationSchema, xMLValidatorArr)) {
            return null;
        }
        XMLValidator xMLValidator = xMLValidatorArr[0];
        this.mValidator = xMLValidatorArr[1];
        xMLValidator.validationCompleted(false);
        return xMLValidator;
    }

    public XMLValidator stopValidatingAgainst(XMLValidator xMLValidator) throws XMLStreamException {
        XMLValidator[] xMLValidatorArr = new XMLValidator[2];
        if (!ValidatorPair.removeValidator(this.mValidator, xMLValidator, xMLValidatorArr)) {
            return null;
        }
        XMLValidator xMLValidator2 = xMLValidatorArr[0];
        this.mValidator = xMLValidatorArr[1];
        xMLValidator2.validationCompleted(false);
        return xMLValidator2;
    }

    public XMLValidator validateAgainst(XMLValidationSchema xMLValidationSchema) throws XMLStreamException {
        return addValidator(xMLValidationSchema.createValidator(this));
    }

    public int validateEndElement() throws XMLStreamException {
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator == null) {
            return 4;
        }
        Element element = this.mCurrElement;
        int iValidateElementEnd = xMLValidator.validateElementEnd(element.mLocalName, element.mNamespaceURI, element.mPrefix);
        if (this.mDepth == 1) {
            this.mValidator.validationCompleted(true);
        }
        return iValidateElementEnd;
    }

    public final void validateText(TextBuffer textBuffer, boolean z10) throws XMLStreamException {
        textBuffer.validateText(this.mValidator, z10);
    }

    public final void validateText(String str, boolean z10) throws XMLStreamException {
        this.mValidator.validateText(str, z10);
    }
}
